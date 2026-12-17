// File Add_13_12b_block.vhd translated with vhd2vl 3.0 VHDL to Verilog RTL translator
// vhd2vl settings:
//  * Verilog Module Declaration Style: 2001

// vhd2vl is Free (libre) Software:
//   Copyright (C) 2001-2023 Vincenzo Liguori - Ocean Logic Pty Ltd
//     http://www.ocean-logic.com
//   Modifications Copyright (C) 2006 Mark Gonzales - PMC Sierra Inc
//   Modifications (C) 2010 Shankar Giri
//   Modifications Copyright (C) 2002-2023 Larry Doolittle
//     http://doolittle.icarus.com/~larry/vhd2vl/
//   Modifications (C) 2017 Rodrigo A. Melo
//
//   vhd2vl comes with ABSOLUTELY NO WARRANTY.  Always check the resulting
//   Verilog for correctness, ideally with a formal verification tool.
//
//   You are welcome to redistribute vhd2vl under certain conditions.
//   See the license (GPLv2) file included with the source for details.

// The result of translation follows.  Its copyright status should be
// considered unchanged from the original VHDL.

// no timescale needed

module plus_13_12b_block(
input wire [11:0] plus_13_input_1,
input wire [11:0] plus_13_input_2,
input wire [11:0] plus_13_input_3,
input wire [11:0] plus_13_input_4,
input wire [11:0] plus_13_input_5,
input wire [11:0] plus_13_input_6,
input wire [11:0] plus_13_input_7,
input wire [11:0] plus_13_input_8,
input wire [11:0] plus_13_input_9,
input wire [11:0] plus_13_input_10,
input wire [11:0] plus_13_input_11,
input wire [11:0] plus_13_input_12,
input wire [11:0] plus_13_input_13,
output reg [11:0] plus_13_output,
input wire plus_13_satur
);




wire [15:0] input_1;
wire [15:0] input_2;
wire [15:0] input_3;
wire [15:0] input_4;
wire [15:0] input_5;
wire [15:0] input_6;
wire [15:0] input_7;
wire [15:0] input_8;
wire [15:0] input_9;
wire [15:0] input_10;
wire [15:0] input_11;
wire [15:0] input_12;
wire [15:0] input_13;
  wire [15:0] output_1;
parameter max_val = 2047;
parameter min_val = -16'd2048;

  assign input_1 = plus_13_input_1;
  assign input_2 = plus_13_input_2;
  assign input_3 = plus_13_input_3;
  assign input_4 = plus_13_input_4;
  assign input_5 = plus_13_input_5;
  assign input_6 = plus_13_input_6;
  assign input_7 = plus_13_input_7;
  assign input_8 = plus_13_input_8;
  assign input_9 = plus_13_input_9;
  assign input_10 = plus_13_input_10;
  assign input_11 = plus_13_input_11;
  assign input_12 = plus_13_input_12;
  assign input_13 = plus_13_input_13;
  assign output_1 = input_1 + input_2 + input_3 + input_4 + input_5 + input_6 + input_7 + input_8 + input_9 + input_10 + input_11 + input_12 + input_13;
  always @(plus_13_satur, output_1) begin
    if(plus_13_satur == 1'b1) begin
      if(output_1 > max_val) begin
        plus_13_output <= 2047;
      end
      else if(output_1 < min_val) begin
        plus_13_output <= -12'd2048;
      end
      else begin
        plus_13_output <= output_1[11:0];
      end
    end
    else begin
      plus_13_output <= output_1[11:0];
    end
  end


endmodule
