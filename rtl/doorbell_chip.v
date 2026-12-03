module doorbell_chip (
    input  wire       clk,
    input  wire       rst_n,
    input  wire       btn_in,
    output wire [6:0] seg_out,
    output wire       led_blink,
    output wire       sleep_led
);
    wire clk_c, rst_n_c, btn_c, led_c, sleep_c;
    wire [6:0] seg_c;

    // Reset synchronizer: asynchronous assertion, synchronous deassertion.
    // The two flops break the reset fanout and prevent metastable release
    // from resetting different flops on different cycles.
    reg rst_sync_0, rst_sync_1;

    // Two-flop async-assert / sync-deassert synchronizer.  The first flop
    // samples rst_n_c directly, so no constant source is needed and Yosys
    // cannot reintroduce VSSCON/VDDCON tie cells (which have no layout).
    always @(posedge clk_c or negedge rst_n_c) begin
        if (!rst_n_c) begin
            rst_sync_0 <= 1'b0;
            rst_sync_1 <= 1'b0;
        end else begin
            rst_sync_0 <= rst_n_c;
            rst_sync_1 <= rst_sync_0;
        end
    end

    SPAD00 u_pad_clk (.PADIN(clk),   .OUT1(clk_c));
    SPAD00 u_pad_rst (.PADIN(rst_n), .OUT1(rst_n_c));
    SPAD00 u_pad_btn (.PADIN(btn_in),   .OUT1(btn_c));



    // ---- Output-pad drivers -------------------------------------------------------
    // Each core output reaches its OTPD01 pad through an even chain of inverters (polarity unchanged):
    // stage 1 INVR02 next to the core driver (an INVR05 input would overload ORND00 / DFCL11),
    // then INVR05 stages spaced <= ~650 um along the path, the last one at the core edge facing the pad.
    // Without them the core gates drive 1.1-2.4 mm of wire: 4-12x their cap limit, 10-39 ns edges at the pads.
    // Placement: scripts/pnr/place_pad_drivers.tcl (step 03). Instance names u_drv_<pad>_<k>, k = 1 at the core.
    wire [4:1] drv_seg0;
    INVR02 u_drv_seg0_1 (.IN1(seg_c[0]), .OUT1(drv_seg0[1]));
    INVR05 u_drv_seg0_2 (.IN1(drv_seg0[1]), .OUT1(drv_seg0[2]));
    INVR05 u_drv_seg0_3 (.IN1(drv_seg0[2]), .OUT1(drv_seg0[3]));
    INVR05 u_drv_seg0_4 (.IN1(drv_seg0[3]), .OUT1(drv_seg0[4]));
    wire [4:1] drv_seg1;
    INVR02 u_drv_seg1_1 (.IN1(seg_c[1]), .OUT1(drv_seg1[1]));
    INVR05 u_drv_seg1_2 (.IN1(drv_seg1[1]), .OUT1(drv_seg1[2]));
    INVR05 u_drv_seg1_3 (.IN1(drv_seg1[2]), .OUT1(drv_seg1[3]));
    INVR05 u_drv_seg1_4 (.IN1(drv_seg1[3]), .OUT1(drv_seg1[4]));
    wire [4:1] drv_seg2;
    INVR02 u_drv_seg2_1 (.IN1(seg_c[2]), .OUT1(drv_seg2[1]));
    INVR05 u_drv_seg2_2 (.IN1(drv_seg2[1]), .OUT1(drv_seg2[2]));
    INVR05 u_drv_seg2_3 (.IN1(drv_seg2[2]), .OUT1(drv_seg2[3]));
    INVR05 u_drv_seg2_4 (.IN1(drv_seg2[3]), .OUT1(drv_seg2[4]));
    wire [6:1] drv_seg3;
    INVR02 u_drv_seg3_1 (.IN1(seg_c[3]), .OUT1(drv_seg3[1]));
    INVR05 u_drv_seg3_2 (.IN1(drv_seg3[1]), .OUT1(drv_seg3[2]));
    INVR05 u_drv_seg3_3 (.IN1(drv_seg3[2]), .OUT1(drv_seg3[3]));
    INVR05 u_drv_seg3_4 (.IN1(drv_seg3[3]), .OUT1(drv_seg3[4]));
    INVR05 u_drv_seg3_5 (.IN1(drv_seg3[4]), .OUT1(drv_seg3[5]));
    INVR05 u_drv_seg3_6 (.IN1(drv_seg3[5]), .OUT1(drv_seg3[6]));
    wire [4:1] drv_seg4;
    INVR02 u_drv_seg4_1 (.IN1(seg_c[4]), .OUT1(drv_seg4[1]));
    INVR05 u_drv_seg4_2 (.IN1(drv_seg4[1]), .OUT1(drv_seg4[2]));
    INVR05 u_drv_seg4_3 (.IN1(drv_seg4[2]), .OUT1(drv_seg4[3]));
    INVR05 u_drv_seg4_4 (.IN1(drv_seg4[3]), .OUT1(drv_seg4[4]));
    wire [4:1] drv_seg5;
    INVR02 u_drv_seg5_1 (.IN1(seg_c[5]), .OUT1(drv_seg5[1]));
    INVR05 u_drv_seg5_2 (.IN1(drv_seg5[1]), .OUT1(drv_seg5[2]));
    INVR05 u_drv_seg5_3 (.IN1(drv_seg5[2]), .OUT1(drv_seg5[3]));
    INVR05 u_drv_seg5_4 (.IN1(drv_seg5[3]), .OUT1(drv_seg5[4]));
    wire [4:1] drv_seg6;
    INVR02 u_drv_seg6_1 (.IN1(seg_c[6]), .OUT1(drv_seg6[1]));
    INVR05 u_drv_seg6_2 (.IN1(drv_seg6[1]), .OUT1(drv_seg6[2]));
    INVR05 u_drv_seg6_3 (.IN1(drv_seg6[2]), .OUT1(drv_seg6[3]));
    INVR05 u_drv_seg6_4 (.IN1(drv_seg6[3]), .OUT1(drv_seg6[4]));
    wire [4:1] drv_led;
    INVR02 u_drv_led_1 (.IN1(led_c), .OUT1(drv_led[1]));
    INVR05 u_drv_led_2 (.IN1(drv_led[1]), .OUT1(drv_led[2]));
    INVR05 u_drv_led_3 (.IN1(drv_led[2]), .OUT1(drv_led[3]));
    INVR05 u_drv_led_4 (.IN1(drv_led[3]), .OUT1(drv_led[4]));
    wire [4:1] drv_slp;
    INVR02 u_drv_slp_1 (.IN1(sleep_c), .OUT1(drv_slp[1]));
    INVR05 u_drv_slp_2 (.IN1(drv_slp[1]), .OUT1(drv_slp[2]));
    INVR05 u_drv_slp_3 (.IN1(drv_slp[2]), .OUT1(drv_slp[3]));
    INVR05 u_drv_slp_4 (.IN1(drv_slp[3]), .OUT1(drv_slp[4]));

    // Pads, after the chain wires they use (declaration before use: Icarus rejects the other order).
    OTPD01 u_pad_seg0 (.IN1(drv_seg0[4]), .PAD(seg_out[0]));
    OTPD01 u_pad_seg1 (.IN1(drv_seg1[4]), .PAD(seg_out[1]));
    OTPD01 u_pad_seg2 (.IN1(drv_seg2[4]), .PAD(seg_out[2]));
    OTPD01 u_pad_seg3 (.IN1(drv_seg3[6]), .PAD(seg_out[3]));
    OTPD01 u_pad_seg4 (.IN1(drv_seg4[4]), .PAD(seg_out[4]));
    OTPD01 u_pad_seg5 (.IN1(drv_seg5[4]), .PAD(seg_out[5]));
    OTPD01 u_pad_seg6 (.IN1(drv_seg6[4]), .PAD(seg_out[6]));
    OTPD01 u_pad_led  (.IN1(drv_led[4]),    .PAD(led_blink));
    OTPD01 u_pad_slp  (.IN1(drv_slp[4]),  .PAD(sleep_led));

    PVDD01 u_pad_vdd0 ();
    PVDD01 u_pad_vdd1 ();
    PVSS01 u_pad_vss0 ();
    PVSS01 u_pad_vss1 ();

    doorbell_top u_core (
        .clk(clk_c), .rst_n(rst_sync_1), .btn_in(btn_c),
        .seg_out(seg_c), .led_blink(led_c), .sleep_led(sleep_c)
    );
endmodule
