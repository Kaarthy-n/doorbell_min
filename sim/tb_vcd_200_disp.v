`timescale 1ns/1ps
// 200 ns clock, display version used for RTL and zero-delay gate logs.
module tb_vcd_200_disp;
  reg clk=0, rst_n=0, btn_in=0; wire [6:0] seg; wire led, slp;
  integer i;
  doorbell_chip dut (.clk(clk),.rst_n(rst_n),.btn_in(btn_in),
                     .seg_out(seg),.led_blink(led),.sleep_led(slp));

  always #100 clk=~clk;   // 200 ns period

  task press; begin btn_in=1; repeat(70000) @(posedge clk);
                   btn_in=0; repeat(70000) @(posedge clk); end endtask

  initial begin
    #12 rst_n=1; repeat(10) @(posedge clk);
    $display("RESET seg=%b led=%b sleep=%b",seg,led,slp);
    for(i=0;i<3;i=i+1) begin
      press;
      $display("PRESS%0d seg=%b led=%b sleep=%b",i+1,seg,led,slp);
    end
    $finish;
  end
endmodule
