#!/usr/bin/env python3
"""rtl_mutation.py <outdir> : mutation check of tb/tb_features.v (checklist 19: every testbench fails if an injected bug is present).
Each mutant is one exact text replacement in a copy of rtl/doorbell.v or rtl/doorbell_chip.v. The unmutated RTL must pass, every
mutant must make tb_features report fails > 0 (small-size configuration: DB=3 BL=7 ID=9 SL=2, all tests incl. sleep, random 150k cycles; SL=2 makes all three blink-trigger copies drive logic).
A mutant that is not detected, or a replacement that does not apply exactly once, fails the run.
Note: `rst_sync_0 <= 1'b1` (instead of `<= rst_n_c`) was tried and is an equivalent mutant (the else branch only runs when rst_n_c is 1), so it is not in the list."""
import os, re, subprocess, sys, shutil
from concurrent.futures import ThreadPoolExecutor
out = sys.argv[1]; os.makedirs(out, exist_ok=True)
core = open('rtl/doorbell.v').read(); chip = open('rtl/doorbell_chip.v').read()
M = [  # id, file, old, new, what
 ('M01', 'core', "if (count == 4'd9)", "if (count == 4'd8)", 'counter wraps at 8, not 9'),
 ('M02', 'core', "if (count == 4'd9)", "if (count == 4'd15)", 'counter wraps at 15, not 9'),
 ('M03', 'core', "count <= count + 4'd1;", "count <= count + 4'd2;", 'counter steps by 2'),
 ('M04', 'core', "if (stable_cnt == {CNT_WIDTH{1'b1}}) begin\n                btn_out", "if (stable_cnt == {CNT_WIDTH{1'b1}} - 1'b1) begin\n                btn_out", 'debounce accepts one cycle early'),
 ('M05', 'core', "end else if (btn_sync_1 != btn_out) begin", "end else if (btn_sync_0 != btn_out) begin", 'debounce skips the second sync flop'),
 ('M06', 'core', "assign rise_pulse = sig_in & ~sig_prev;", "assign rise_pulse = sig_in;", 'edge detector passes the level'),
 ('M07', 'core', "4'd4: seg_out = 7'b1100110;", "4'd4: seg_out = 7'b1100111;", 'digit 4 decodes wrong'),
 ('M08', 'core', "4'd9: seg_out = 7'b1101111;", "4'd9: seg_out = 7'b1101110;", 'digit 9 decodes wrong'),
 ('M09', 'core', "wire last = &cnt;", "wire last = (cnt == {CNT_WIDTH{1'b1}} - 1'b1);", 'blink one cycle short'),
 ('M10', 'core', "if (trigger[(k / SLICE) % 3])     cnt[k] <= 1'b0;", "if (trigger[(k / SLICE) % 3] && !running) cnt[k] <= 1'b0;", 'blink counter does not restart on a new press'),
 ('M11', 'core', "else if (sat)     sleep_out <= 1'b1;", "else if (1'b0)     sleep_out <= 1'b1;", 'never sleeps'),
 ('M12', 'core', "if (activity[0])  sleep_out <= 1'b0;", "if (1'b0)  sleep_out <= 1'b0;", 'press does not wake'),
 ('M13', 'core', "if (activity[(k / 8) % 3])  idle_cnt[k] <= 1'b0;", "if (1'b0)  idle_cnt[k] <= 1'b0;", 'press does not restart the idle timer'),
 ('M14', 'core', "wire sat = &idle_cnt;", "wire sat = &idle_cnt[IDLE_BITS-2:0];", 'sleeps after half the idle time'),
 ('M15', 'core', "(* keep *) always @(posedge clk or negedge rst_n) if (!rst_n) press_cnt   <= 1'b0; else press_cnt   <= press_pulse;", "(* keep *) always @(posedge clk or negedge rst_n) if (!rst_n) press_cnt   <= 1'b0; else press_cnt   <= press_pulse | press_cnt;", 'counter press flop sticks'),
 ('M16', 'core', "module bcd_counter (\n    input  wire       clk,\n    input  wire       rst_n,\n    input  wire       inc,\n    output reg  [3:0] count\n);\n\n    always @(posedge clk or negedge rst_n) begin", "module bcd_counter (\n    input  wire       clk,\n    input  wire       rst_n,\n    input  wire       inc,\n    output reg  [3:0] count\n);\n\n    always @(posedge clk) begin", 'counter reset made synchronous'),
 ('M17', 'core', "stable_cnt <= {CNT_WIDTH{1'b0}};\n            btn_out    <= 1'b0;", "stable_cnt <= {CNT_WIDTH{1'b0}};\n            btn_out    <= btn_out;", 'debouncer output not reset'),
 ('M18', 'chip', "rst_sync_1 <= rst_sync_0;", "rst_sync_1 <= rst_n_c;", 'reset synchroniser one stage short'),
 ('M19', 'chip', "always @(posedge clk_c or negedge rst_n_c) begin", "always @(posedge clk_c) begin", 'reset synchroniser asserts synchronously'),
 ('M20', 'chip', "    INVR05 u_drv_led_4 (.IN1(drv_led[3]), .OUT1(drv_led[4]));", "    assign drv_led[4] = drv_led[3];", 'led inverter chain odd (polarity)'),
 ('M21', 'core', "if (!rst_n) press_blink2 <= 1'b0; else press_blink2 <= press_pulse;", "if (!rst_n) press_blink2 <= 1'b0; else press_blink2 <= 1'b0;", 'top slice of the blink counter never restarted'),
]
SIM = ['-g2012', '-DDB=3', '-DBL=7', '-DID=9', '-DSL=2']
def run(m):
    mid, which, old, new, what = m
    d = os.path.join(out, mid); os.makedirs(d, exist_ok=True)
    src = {'core': core, 'chip': chip}
    if mid != 'BASE':
        if src[which].count(old) != 1: return (mid, what, 'NOT APPLIED (%d matches)' % src[which].count(old), False)
        src[which] = src[which].replace(old, new)
    open(d + '/doorbell.v', 'w').write(src['core']); open(d + '/doorbell_chip.v', 'w').write(src['chip'])
    b = subprocess.run(['iverilog'] + SIM + ['-o', d + '/sim.vvp', 'tb/models/pad_stubs.v', d + '/doorbell.v', d + '/doorbell_chip.v', 'tb/tb_features.v'], capture_output=True, text=True)
    if b.returncode: return (mid, what, 'COMPILE ERROR ' + b.stderr[:120], False)
    r = subprocess.run(['vvp', d + '/sim.vvp', '+long=1', '+rcyc=150000'], capture_output=True, text=True, timeout=900).stdout
    open(d + '/sim.log', 'w').write(r)
    m2 = re.search(r'TB_DONE tests=(\d+) checks=(\d+) fails=(\d+)', r)
    fails = int(m2.group(3)) if m2 else 999
    failed_tests = re.findall(r'TEST (\S+) FAIL', r)
    lock = re.search(r'mismatches=(\d+)', r)
    return (mid, what, 'fails=%d lockstep_mismatches=%s failing tests: %s' % (fails, lock.group(1) if lock else '?', ','.join(failed_tests) or '-'), fails > 0)
if __name__ == '__main__':
    with ThreadPoolExecutor(max_workers=os.cpu_count()) as ex:
        base = run(('BASE', 'core', '', '', 'unmutated RTL'))
        res = list(ex.map(run, M))
    ok = base[3] is False and 'fails=0' in base[2]
    print('%-5s %-40s %s' % ('BASE', 'unmutated RTL (must pass)', base[2]))
    killed = 0
    for mid, what, info, det in res:
        print('%-5s %-40s %s  -> %s' % (mid, what, info, 'KILLED' if det else 'SURVIVED'))
        killed += det
    print('mutants killed %d/%d' % (killed, len(M)))
    print('MUTATION', 'PASS' if ok and killed == len(M) else 'FAIL')
    sys.exit(0 if ok and killed == len(M) else 1)
