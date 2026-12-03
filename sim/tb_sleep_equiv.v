`timescale 1ns/1ps
// Equivalence of the restructured sleep_fsm with the original state machine (sleep_fsm_old, kept in sim/).
// Small IDLE_BITS so the saturate/sleep/wake paths are exercised thousands of times; random activity bursts.
module tb_sleep_equiv;
  reg clk = 0, rst_n = 0, act = 0; wire a, b; integer i, errs = 0, sleeps = 0, seed = 7;
  sleep_fsm     #(.IDLE_BITS(6)) n (.clk(clk), .rst_n(rst_n), .activity({3{act}}), .sleep_out(a));
  sleep_fsm_old #(.IDLE_BITS(6)) o (.clk(clk), .rst_n(rst_n), .activity(act),      .sleep_out(b));
  always #5 clk = ~clk;
  always @(negedge clk) begin if (a !== b) begin errs = errs + 1; if (errs < 5) $display("MISMATCH t=%0t new=%b old=%b", $time, a, b); end if (a) sleeps = sleeps + 1; end
  initial begin
    #12 rst_n = 1;
    for (i = 0; i < 200000; i = i + 1) begin
      @(posedge clk); #1 act = ($random(seed) % 97) == 0 || (($random(seed) % 400) == 0 && ($random(seed) % 3 == 0));
      if (i == 100000) begin rst_n = 0; #3 rst_n = 1; end   // reset in the middle of operation
    end
    $display("SLEEP_EQUIV errors=%0d cycles_in_sleep=%0d", errs, sleeps);
    $finish;
  end
endmodule
