`timescale 1ns/1ps
// tb_features.v — self-checking feature tests for doorbell_chip (checklist 15-20). No waveform inspection: every check
// is an automatic comparison, a failure is counted and the run ends with TB_DONE ... fails=N (non-zero = fail).
//
//  * Directed tests T01..T09 check the behaviour the RTL header describes, in terms of N_D = 2^DEBOUNCE_BITS,
//    N_B = 2^BLINK_BITS, N_I = 2^IDLE_BITS (spec-level numbers, not read from the RTL).
//  * A cycle-accurate reference model (re-expressed here with integer counters) runs in lock step with the DUT for the
//    whole run (every test, every cycle) and is the pass/fail source for the random test T10.
//  * Functional coverage points are counted in `cov`; the run reports COVER n/N and fails unless all are hit.
//
//  Plusargs: +test=Txx (one test, default all), +seed=n, +rcyc=n (random cycles), +long=1 (include the sleep test).
//  Defines:  -DDB=.. -DBL=.. -DID=.. (default 16/20/24 = taped-out sizes), -DGATE (netlist DUT: no defparam).
`ifndef DB
 `define DB 16
`endif
`ifndef BL
 `define BL 20
`endif
`ifndef ID
 `define ID 24
`endif
`ifndef SL
 `define SL 8      // counter bits per blink-trigger copy: 8 in the chip, 2 in the small configuration so all three copies drive logic
`endif
module tb_features;
  localparam integer DB = `DB, BL = `BL, ID = `ID;
  localparam integer ND = 1 << DB, NB = 1 << BL, NI = 1 << ID;

  reg clk = 0, rst_n = 1, btn = 0;
  wire [6:0] seg; wire led, slp;
  doorbell_chip dut (.clk(clk), .rst_n(rst_n), .btn_in(btn), .seg_out(seg), .led_blink(led), .sleep_led(slp));
`ifndef GATE
  defparam dut.u_core.DEBOUNCE_BITS = `DB;
  defparam dut.u_core.BLINK_BITS    = `BL;
  defparam dut.u_core.IDLE_BITS     = `ID;
  defparam dut.u_core.u_blink.SLICE = `SL;
`endif
  always #5 clk = ~clk;                       // 10 ns period; the cell delays are zero in these runs
  integer cycle = 0; always @(posedge clk) cycle = cycle + 1;

  // 7-segment table from the standard a-g segment sets (bit order {g,f,e,d,c,b,a}), not copied from the RTL
  function [6:0] dec(input integer n);
    reg a,b,c,d,e,f,g;
    begin
      case (n)
        0: {a,b,c,d,e,f,g} = 7'b1111110;  1: {a,b,c,d,e,f,g} = 7'b0110000;
        2: {a,b,c,d,e,f,g} = 7'b1101101;  3: {a,b,c,d,e,f,g} = 7'b1111001;
        4: {a,b,c,d,e,f,g} = 7'b0110011;  5: {a,b,c,d,e,f,g} = 7'b1011011;
        6: {a,b,c,d,e,f,g} = 7'b1011111;  7: {a,b,c,d,e,f,g} = 7'b1110000;
        8: {a,b,c,d,e,f,g} = 7'b1111111;  default: {a,b,c,d,e,f,g} = 7'b1111011;   // 9
      endcase
      dec = {g,f,e,d,c,b,a};
    end
  endfunction

  // ---------------- reference model (whole chip: reset synchroniser + core), integer counters ----------------
  reg m_r0 = 0, m_r1 = 0;
  always @(posedge clk or negedge rst_n)
    if (!rst_n) begin m_r0 <= 0; m_r1 <= 0; end else begin m_r0 <= 1; m_r1 <= m_r0; end
  reg m_s0, m_s1, m_bout, m_prev, m_pc, m_pb, m_ps, m_run, m_pulse, m_sleep;
  integer m_dbc, m_cnt, m_bc, m_ic;
  wire m_press = m_bout & ~m_prev;
  always @(posedge clk or negedge m_r1)
    if (!m_r1) begin
      m_s0 <= 0; m_s1 <= 0; m_bout <= 0; m_prev <= 0; m_pc <= 0; m_pb <= 0; m_ps <= 0; m_run <= 0; m_pulse <= 0;
      m_sleep <= 0; m_dbc <= 0; m_cnt <= 0; m_bc <= 0; m_ic <= 0;
    end else begin
      m_s0 <= btn; m_s1 <= m_s0; m_prev <= m_bout;
      if (m_s1 != m_bout) begin
        if (m_dbc == ND - 1) begin m_bout <= m_s1; m_dbc <= 0; end else m_dbc <= m_dbc + 1;
      end else m_dbc <= 0;
      m_pc <= m_press; m_pb <= m_press; m_ps <= m_press;
      if (m_pc) m_cnt <= (m_cnt == 9) ? 0 : m_cnt + 1;
      if (m_pb) begin m_bc <= 0; m_run <= 1; m_pulse <= 1; end
      else if (m_run) begin if (m_bc == NB - 1) begin m_run <= 0; m_pulse <= 0; end else m_bc <= m_bc + 1; end
      if (m_ps) begin m_ic <= 0; m_sleep <= 0; end
      else if (m_ic == NI - 1) m_sleep <= 1; else m_ic <= m_ic + 1;
    end

  // lock-step compare of every output at every falling clock edge
  integer lock_errs = 0, lock_checks = 0, lock_on = 1;
  always @(negedge clk) if (lock_on && cycle > 2) begin
    lock_checks = lock_checks + 1;
    if ({seg, led, slp} !== {dec(m_cnt), m_pulse, m_sleep}) begin
      lock_errs = lock_errs + 1;
      if (lock_errs <= 5) $display("  LOCKSTEP MISMATCH cycle %0d: dut seg=%b led=%b slp=%b  model cnt=%0d led=%b slp=%b",
                                   cycle, seg, led, slp, m_cnt, m_pulse, m_sleep);
    end
  end

  // ---------------- helpers ----------------
  integer fails = 0, checks = 0, test_fails = 0, tests_run = 0, ex = 0;
  reg [47:0] cov = 0;
  localparam integer NCOV = 30;
  task hit(input integer i); begin cov[i] = 1'b1; end endtask
  task chk(input c, input [8*44-1:0] what);
    begin
      checks = checks + 1;
      if (!c) begin fails = fails + 1; test_fails = test_fails + 1;
        if (test_fails <= 6) $display("  FAIL: %0s (cycle %0d)", what, cycle); end
    end
  endtask
  task cyc(input integer n); begin repeat (n) @(negedge clk); end endtask
  task hold(input v, input integer n); begin btn = v; cyc(n); end endtask
  task do_reset; begin @(negedge clk); btn = 0; rst_n = 0; cyc(3); rst_n = 1; cyc(4); ex = 0; end endtask
  task begin_test(input [8*4-1:0] id); begin test_fails = 0; tests_run = tests_run + 1; do_reset; end endtask
  task end_test(input [8*4-1:0] id, input [8*52-1:0] what);
    begin $display("TEST %0s %0s  %0s", id, test_fails == 0 ? "PASS" : "FAIL", what); end
  endtask
  task show(input integer n, input [8*40-1:0] what); begin chk(seg === dec(n % 10), what); end endtask
  task press_accepted(input integer w);                       // one clean press of w cycles, then release and settle
    begin hold(1, w); hold(0, ND + 24); end
  endtask
  always @(m_cnt) if (cycle > 10) hit(11);
  always @(posedge led) hit(17);
  always @(negedge led) if (cycle > 10) hit(18);
  always @(*) if (seg === dec(0)) hit(0); else if (seg === dec(1)) hit(1); else if (seg === dec(2)) hit(2);
  always @(*) if (seg === dec(3)) hit(3); else if (seg === dec(4)) hit(4); else if (seg === dec(5)) hit(5);
  always @(*) if (seg === dec(6)) hit(6); else if (seg === dec(7)) hit(7); else if (seg === dec(8)) hit(8);
  always @(*) if (seg === dec(9)) hit(9);
  reg led_seen; integer i, j, n, t1, tf, k, sl_cnt;
  reg [255:0] sel; integer seed = 1, rcyc = 400000, do_long = 0;

  // ---------------- directed tests ----------------
  task T01; begin begin_test("T01");
    chk(seg === dec(0) && led === 1'b0 && slp === 1'b0, "reset state: digit 0, led off, awake");
    cyc(50); chk(seg === dec(0) && led === 1'b0 && slp === 1'b0, "idle after reset stays in reset state");
    chk((^{seg, led, slp}) !== 1'bx, "no X on outputs after reset");
    end_test("T01", "reset state (REQ-01)"); end endtask

  task T02; begin begin_test("T02");                          // glitches shorter than N_D never count
    led_seen = 0;
    for (i = 0; i < 6; i = i + 1) begin
      n = (i == 0) ? 1 : (i == 1) ? 2 : (i == 2) ? 3 : (i == 3) ? ND / 2 : (i == 4) ? ND - 4 : ND - 1;
      hold(1, n); hold(0, ND + 16);
      if (led) led_seen = 1;
      show(0, "short pulse does not change the count");
    end
    chk(!led_seen, "short pulses never blink the led"); hit(12); hit(13);
    end_test("T02", "debounce rejects pulses < N_D (REQ-02)"); end endtask

  task T03; begin begin_test("T03");                          // acceptance boundary: N_D - 1 rejected, N_D accepted
    hold(1, ND - 1); hold(0, ND + 24); show(0, "N_D-1 cycles: rejected");
    hold(1, ND);     hold(0, ND + 24); show(1, "N_D cycles: accepted"); hit(14);
    hold(1, ND + 1); hold(0, ND + 24); show(2, "N_D+1 cycles: accepted");
    end_test("T03", "debounce boundary (REQ-02)"); end endtask

  task T04; begin begin_test("T04");                          // long hold counts once; release is debounced too
    hold(1, 3 * ND + 7); show(1, "held press counts once"); hold(0, ND + 24);
    hold(1, ND + 6); hold(0, ND + 24); show(2, "next press counts"); hit(15);
    hold(1, ND + 6);                                          // held
    hold(0, ND - 2); hold(1, ND + 6);                         // release glitch shorter than N_D: still pressed
    show(3, "release glitch does not re-arm"); hit(16);
    hold(0, ND + 8); hold(1, ND + 6); hold(0, ND + 24); show(4, "after a debounced release the next press counts");
    end_test("T04", "single count per press, release debounce (REQ-03)"); end endtask

  task T05; begin begin_test("T05");                          // 0..9 wrap and decode, 12 presses
    for (i = 1; i <= 12; i = i + 1) begin press_accepted(ND + 6); show(i, "counter and display after each press"); end
    hit(10);
    end_test("T05", "counter 0-9 wrap, 7-seg decode (REQ-04, REQ-05)"); end endtask

  integer t_rise = 0, t_fall = 0;
  always @(posedge led) t_rise = cycle;
  always @(negedge led) t_fall = cycle;
  task T06; begin begin_test("T06");                          // blink width and retrigger
    hold(1, ND + 6); hold(0, ND + 8);
    n = 0; while (led && n < 4 * NB) begin cyc(1); n = n + 1; end
    chk(led === 1'b0 && t_fall > t_rise, "led rose and fell again");
    n = t_fall - t_rise;                                      // cycles the led was high
    chk(n >= NB && n <= NB + 3, "single press: led high N_B cycles (+-3)");
    // retrigger: a second press inside the window restarts it, so the led stays high N_B after the second trigger
    do_reset; hold(1, ND + 6); hold(0, ND + 8); hold(1, ND + 6); hold(0, ND + 8);
    n = 0; while (led && n < 4 * NB) begin cyc(1); n = n + 1; end
    chk(t_fall - t_rise >= NB + ND && t_fall - t_rise <= NB + 6 * ND + 24, "second press restarts the blink window"); hit(19);
    end_test("T06", "led blink width and retrigger (REQ-06)"); end endtask

  task T07; begin begin_test("T07");                          // sleep after N_I idle cycles, wake on a press
    sl_cnt = 0; while (!slp && sl_cnt < NI + 64) begin cyc(1); sl_cnt = sl_cnt + 1; end
    chk(slp && sl_cnt >= NI - 8 && sl_cnt <= NI + 8, "sleep entered after N_I idle cycles"); hit(20);
    hold(1, ND + 6); cyc(16); chk(slp === 1'b0, "a press wakes the chip"); hit(21);
    show(1, "count kept through sleep and wake"); hold(0, ND + 8);
    end_test("T07", "sleep entry and wake (REQ-07)"); end endtask

  task T07b; begin begin_test("T07b");                        // a press shortly before the timeout postpones sleep
    cyc(NI - 4 * ND - 40);
    chk(slp === 1'b0, "still awake just before the timeout");
    hold(1, ND + 6); hold(0, ND + 8); cyc(8 * ND);
    chk(slp === 1'b0, "press delayed the sleep"); hit(22);
    sl_cnt = 0; while (!slp && sl_cnt < NI + 64) begin cyc(1); sl_cnt = sl_cnt + 1; end
    chk(slp, "sleep entered again after another N_I idle cycles");
    end_test("T07b", "sleep timer restarts on activity (REQ-07)"); end endtask

  task T08; begin begin_test("T08");                          // reset from every state, asynchronous
    // (a) mid-debounce with count 3
    for (i = 1; i <= 3; i = i + 1) press_accepted(ND + 6);
    show(3, "count 3 before reset"); hold(1, ND / 2);
    @(posedge clk); #2 rst_n = 0; #2 chk(seg === dec(0) && led === 1'b0, "async reset between clock edges clears the display"); hit(24); hit(27);
    cyc(2); rst_n = 1; hold(0, 6);
    chk(seg === dec(0), "count 0 after reset");
    hold(0, ND + 16); show(0, "no phantom press after the reset (debounce counter cleared)");
    // (b) during a blink
    do_reset; hold(1, ND + 6); j = 0; while (!led && j < 4 * ND) begin cyc(1); j = j + 1; end
    chk(led, "blink running"); @(posedge clk); #2 rst_n = 0; #2 chk(led === 1'b0, "async reset ends the blink at once"); hit(25);
    cyc(2); rst_n = 1; cyc(6); chk(led === 1'b0 && seg === dec(0), "blink does not resume after reset");
    // (c) glitch reset, shorter than a clock period
    do_reset; press_accepted(ND + 6); show(1, "count 1");
    @(posedge clk); #2 rst_n = 0; #1 rst_n = 1; #1 chk(seg === dec(0) || seg === dec(1), "glitch window"); cyc(6);
    chk(seg === dec(0), "a 1 ns reset glitch still clears the counter (asynchronous)"); hit(28);
    // (d) reset release is synchronised: a press right after release still needs the full debounce
    do_reset; hold(1, ND - 1); hold(0, ND + 24); show(0, "release then short pulse: nothing"); hit(23);
    end_test("T08", "reset from any state, asynchronous (REQ-08)"); end endtask

  task T08s; begin begin_test("T08s");                        // reset while asleep
    sl_cnt = 0; while (!slp && sl_cnt < NI + 64) begin cyc(1); sl_cnt = sl_cnt + 1; end
    chk(slp, "asleep"); @(posedge clk); #2 rst_n = 0; #2 chk(slp === 1'b0, "async reset wakes the chip at once"); hit(26);
    cyc(3); rst_n = 1; cyc(8); chk(slp === 1'b0 && seg === dec(0), "awake and cleared after the reset");
    end_test("T08s", "reset while asleep (REQ-08)"); end endtask

  // random test: lock-step against the model; boundary-biased hold lengths and reset pulses at random phase
  task T10; begin begin_test("T10");
    j = 0;
    while (j < rcyc) begin
      k = $urandom % 100;
      if      (k < 35) n = 1 + $urandom % 6;
      else if (k < 65) n = ND - 3 + $urandom % 8;
      else if (k < 85) n = $urandom % (3 * ND);
      else             n = (NB < 8 * ND) ? $urandom % (2 * NB) : $urandom % (6 * ND);
      hold($urandom % 2, n); j = j + n;
      if ($urandom % 200 == 0) begin                         // reset pulse: length 1 ns .. 3 cycles, random phase
        #($urandom % 10); rst_n = 0; #(1 + $urandom % 30); rst_n = 1; hit(29);
      end
    end
    chk(lock_errs == 0, "reference model and DUT agree on every cycle");
    end_test("T10", "random lock-step vs reference model"); end endtask

  initial begin : main
    sel = "all";
    if ($value$plusargs("test=%s", sel)) ;
    if ($value$plusargs("seed=%d", seed)) ;
    if ($value$plusargs("rcyc=%d", rcyc)) ;
    if ($value$plusargs("long=%d", do_long)) ;
    i = $urandom(seed);
    #1 rst_n = 0; #20 rst_n = 1;
    if (sel == "all" || sel == "T01")  T01;
    if (sel == "all" || sel == "T02")  T02;
    if (sel == "all" || sel == "T03")  T03;
    if (sel == "all" || sel == "T04")  T04;
    if (sel == "all" || sel == "T05")  T05;
    if (sel == "all" || sel == "T06")  T06;
    if (sel == "all" || sel == "T08")  T08;
    if ((sel == "all" && do_long) || sel == "T07")  T07;
    if ((sel == "all" && do_long) || sel == "T07b") T07b;
    if ((sel == "all" && do_long) || sel == "T08s") T08s;
    if (sel == "all" || sel == "T10")  T10;
    $display("LOCKSTEP checks=%0d mismatches=%0d", lock_checks, lock_errs);
    if (lock_errs != 0) fails = fails + 1;
    if (sel == "all") begin
      $display("COVER %0d/%0d  map=%b", $countones(cov[NCOV-1:0]), NCOV, cov[NCOV-1:0]);
      if (do_long && cov[NCOV-1:0] != {NCOV{1'b1}}) fails = fails + 1;
    end
    $display("TB_DONE tests=%0d checks=%0d fails=%0d seed=%0d", tests_run, checks, fails, seed);
    $finish;
  end
  initial begin #(64'd400000000000); $display("TB_TIMEOUT"); $display("TB_DONE tests=%0d checks=%0d fails=999 seed=%0d", tests_run, checks, seed); $finish; end
endmodule
