`timescale 1ns/1ps
// tb_cmp.v — RTL vs gate-level netlist, cycle by cycle (checklist 20, 23). The same stimulus drives rtl (rtl/*.v, module
// doorbell_chip renamed doorbell_chip_rtl) and gate (the netlist, renamed doorbell_chip_gate). Every falling clock edge compares
// the 7+1+1 outputs and every flop (cmp_flops.vh, generated from the netlist, matched by RTL hierarchical name). Zero delay.
// Plusargs: +rcyc=n random cycles, +seed=n, +long=1 (adds the sleep phase: N_I idle cycles, then wake).
module tb_cmp;
  reg clk = 0, rst_n = 1, btn = 0;
  wire [6:0] s_r, s_g; wire l_r, l_g, p_r, p_g;
  doorbell_chip_rtl  rtl  (.clk(clk), .rst_n(rst_n), .btn_in(btn), .seg_out(s_r), .led_blink(l_r), .sleep_led(p_r));
  doorbell_chip_gate gate (.clk(clk), .rst_n(rst_n), .btn_in(btn), .seg_out(s_g), .led_blink(l_g), .sleep_led(p_g));
  `include "cmp_flops.vh"
  localparam integer ND = 1 << 16, NB = 1 << 20, NI = 1 << 24;
  always #5 clk = ~clk;
  integer cycle = 0, compares = 0, mism = 0, mism_out = 0, on = 0, rcyc = 1500000, seed = 1, do_long = 0, npress = 11, do_blink = 1, i, j, k, n, first = 1;
  integer sleeps = 0, resets = 0, presses = 0;
  reg [NF-1:0] d;
  reg [NF-1:0] seen0 = 0, seen1 = 0;          // gate-level toggle coverage of every flop output: seen as 0 and as 1
  always @(posedge clk) cycle = cycle + 1;
  always @(posedge p_r) sleeps = sleeps + 1;
  always @(negedge clk) if (on) begin
    compares = compares + 1; seen0 = seen0 | ~st_g; seen1 = seen1 | st_g;
    if ({s_r, l_r, p_r} !== {s_g, l_g, p_g}) begin mism_out = mism_out + 1; mism = mism + 1;
      if (mism <= 5) $display("  OUTPUT MISMATCH cycle %0d rtl seg=%b led=%b slp=%b gate seg=%b led=%b slp=%b", cycle, s_r, l_r, p_r, s_g, l_g, p_g); end
    else if (st_r !== st_g) begin mism = mism + 1; d = st_r ^ st_g;
      if (mism <= 5) for (k = 0; k < NF; k = k + 1) if (d[k] !== 1'b0) $display("  STATE MISMATCH cycle %0d flop %0s rtl=%b gate=%b", cycle, fname(k), st_r[k], st_g[k]); end
  end
  task hold(input v, input integer c); begin btn = v; repeat (c) @(negedge clk); end endtask
  initial begin
    if ($value$plusargs("rcyc=%d", rcyc)) ;
    if ($value$plusargs("seed=%d", seed)) ;
    if ($value$plusargs("long=%d", do_long)) ;
    if ($value$plusargs("presses=%d", npress)) ;
    if ($value$plusargs("blink=%d", do_blink)) ;
    i = $urandom(seed);
    #1 rst_n = 0; #20 rst_n = 1; @(negedge clk); rst_n = 0; repeat (3) @(negedge clk); rst_n = 1; repeat (4) @(negedge clk);
    on = 1;
    for (n = 1; n <= 3; n = n + 1) begin hold(1, n); hold(0, 20); end                                          // bounce while the output is 0: 1-3 cycle pulses must reset the stability counter
    for (i = 0; i < npress; i = i + 1) begin
      hold(1, ND + 6);
      if (i == 0) for (n = 1; n <= 3; n = n + 1) begin hold(0, n); hold(1, 20); end                              // bounce while the output is 1
      hold(0, ND + 24); presses = presses + 1;
    end                                                                                                          // clean presses: 11 by default, so the counter wraps 9 -> 0
    if (do_blink) repeat (NB + 100) @(negedge clk);                     // let one blink run to its end: every blink-counter bit toggles
    if (do_long) begin repeat (NI + 200) @(negedge clk); hold(1, ND + 6); hold(0, ND + 24); end   // sleep entry and wake
    j = 0;
    while (j < rcyc) begin
      k = $urandom % 100;
      if      (k < 35) n = 1 + $urandom % 6;
      else if (k < 65) n = ND - 3 + $urandom % 8;
      else if (k < 85) n = $urandom % (3 * ND);
      else             n = $urandom % (6 * ND);
      hold($urandom % 2, n); j = j + n; presses = presses + 1;
      if ($urandom % 40 == 0) begin #($urandom % 10); rst_n = 0; #(1 + $urandom % 30); rst_n = 1; resets = resets + 1; end
    end
    $display("CMP flops=%0d cycles=%0d compares=%0d output_mismatches=%0d total_mismatches=%0d sleeps=%0d resets=%0d", NF, cycle, compares, mism_out, mism, sleeps, resets);
    d = ~(seen0 & seen1);
    $display("TOGGLE flops_toggled=%0d of %0d", NF - $countones(d), NF);
    for (k = 0; k < NF; k = k + 1) if (d[k]) $display("  NOTOGGLE %0s", fname(k));
    $display("CMP_DONE mismatches=%0d", mism);
    $finish;
  end
endmodule
