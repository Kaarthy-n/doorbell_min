// Zero-delay behavioural stand-ins for the SCL cells that doorbell_chip.v instantiates, so the RTL runs in Verilator
// and Icarus without the PDK Verilog (cp8d.v has specify blocks and UDPs). Gate-level runs use the real cp8d.v.
module SPAD00 (output OUT1, input PADIN); assign OUT1 = PADIN; endmodule
module OTPD01 (output PAD, input IN1);    assign PAD = IN1;    endmodule
module INVR02 (output OUT1, input IN1);   assign OUT1 = ~IN1;  endmodule
module INVR05 (output OUT1, input IN1);   assign OUT1 = ~IN1;  endmodule
module PVDD01 (); endmodule
module PVSS01 (); endmodule
