// File Smooth_block.vhd translated with vhd2vl 3.0 VHDL to Verilog RTL translator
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

module smooth_block(
input wire [191:0] smooth_block_data_input,
output reg [11:0] smooth_block_data_output,
input wire [2:0] smooth_block_sel
);




wire [11:0] s0;
wire [11:0] s1;
wire [11:0] s2;
wire [11:0] s3;
wire [11:0] s4;
wire [11:0] s5;
wire [11:0] s6;
wire [11:0] s7;
wire [11:0] s8;
wire [11:0] s9;
wire [11:0] s10;
wire [11:0] s11;
wire [11:0] s12;
wire [11:0] s13;
wire [11:0] s14;
wire [11:0] s15;
wire [12:0] s0_s1;
wire [12:0] s2_s3;
wire [12:0] s4_s5;
wire [12:0] s6_s7;
wire [12:0] s8_s9;
wire [12:0] s10_s11;
wire [12:0] s12_s13;
wire [12:0] s14_s15;
reg en_12_1;
reg en_12_2;
reg en_12_3;
reg en_12_4;
reg en_12_5;
reg en_12_6;
reg en_12_7;
reg en_12_8;
wire [13:0] s0_s1_s2_s3;
wire [13:0] s4_s5_s6_s7;
wire [13:0] s8_s9_s10_s11;
wire [13:0] s12_s13_s14_s15;
reg en_13_1;
reg en_13_2;
reg en_13_3;
reg en_13_4;
wire [14:0] s0_s1_s2_s3_s4_s5_s6_s7;
wire [14:0] s8_s9_s10_s11_s12_s13_s14_s15;
reg en_14_1;
reg en_14_2;
wire [15:0] sall;
reg en_15;

  assign s0 = smooth_block_data_input[11:0];
  assign s1 = smooth_block_data_input[23:12];
  assign s2 = smooth_block_data_input[35:24];
  assign s3 = smooth_block_data_input[47:36];
  assign s4 = smooth_block_data_input[59:48];
  assign s5 = smooth_block_data_input[71:60];
  assign s6 = smooth_block_data_input[83:72];
  assign s7 = smooth_block_data_input[95:84];
  assign s8 = smooth_block_data_input[107:96];
  assign s9 = smooth_block_data_input[119:108];
  assign s10 = smooth_block_data_input[131:120];
  assign s11 = smooth_block_data_input[143:132];
  assign s12 = smooth_block_data_input[155:144];
  assign s13 = smooth_block_data_input[167:156];
  assign s14 = smooth_block_data_input[179:168];
  assign s15 = smooth_block_data_input[191:180];
  plus_12_block plus_12_block_1_component(
    .plus_12_input_1(s0),
    .plus_12_input_2(s1),
    .plus_12_output(s0_s1),
    .plus_12_enable(en_12_1));

  plus_12_block plus_12_block_2_component(
    .plus_12_input_1(s2),
    .plus_12_input_2(s3),
    .plus_12_output(s2_s3),
    .plus_12_enable(en_12_2));

  plus_12_block plus_12_block_3_component(
    .plus_12_input_1(s4),
    .plus_12_input_2(s5),
    .plus_12_output(s4_s5),
    .plus_12_enable(en_12_3));

  plus_12_block plus_12_block_4_component(
    .plus_12_input_1(s6),
    .plus_12_input_2(s7),
    .plus_12_output(s6_s7),
    .plus_12_enable(en_12_4));

  plus_12_block plus_12_block_5_component(
    .plus_12_input_1(s8),
    .plus_12_input_2(s9),
    .plus_12_output(s8_s9),
    .plus_12_enable(en_12_5));

  plus_12_block plus_12_block_6_component(
    .plus_12_input_1(s10),
    .plus_12_input_2(s11),
    .plus_12_output(s10_s11),
    .plus_12_enable(en_12_6));

  plus_12_block plus_12_block_7_component(
    .plus_12_input_1(s12),
    .plus_12_input_2(s13),
    .plus_12_output(s12_s13),
    .plus_12_enable(en_12_7));

  plus_12_block plus_12_block_8_component(
    .plus_12_input_1(s14),
    .plus_12_input_2(s15),
    .plus_12_output(s14_s15),
    .plus_12_enable(en_12_8));

  plus_13_block plus_13_block_1_component(
    .plus_13_input_1(s0_s1),
    .plus_13_input_2(s2_s3),
    .plus_13_output(s0_s1_s2_s3),
    .plus_13_enable(en_13_1));

  plus_13_block plus_13_block_2_component(
    .plus_13_input_1(s4_s5),
    .plus_13_input_2(s6_s7),
    .plus_13_output(s4_s5_s6_s7),
    .plus_13_enable(1'b1));

  plus_13_block plus_13_block_3_component(
    .plus_13_input_1(s8_s9),
    .plus_13_input_2(s10_s11),
    .plus_13_output(s8_s9_s10_s11),
    .plus_13_enable(1'b1));

  plus_13_block plus_13_block_4_component(
    .plus_13_input_1(s12_s13),
    .plus_13_input_2(s14_s15),
    .plus_13_output(s12_s13_s14_s15),
    .plus_13_enable(1'b1));

  plus_14_block plus_14_block_1_component(
    .plus_14_input_1(s0_s1_s2_s3),
    .plus_14_input_2(s4_s5_s6_s7),
    .plus_14_output(s0_s1_s2_s3_s4_s5_s6_s7),
    .plus_14_enable(en_14_1));

  plus_14_block plus_14_block_2_component(
    .plus_14_input_1(s8_s9_s10_s11),
    .plus_14_input_2(s12_s13_s14_s15),
    .plus_14_output(s8_s9_s10_s11_s12_s13_s14_s15),
    .plus_14_enable(1'b1));

  plus_15_block plus_15_block_component(
    .plus_15_input_1(s0_s1_s2_s3_s4_s5_s6_s7),
    .plus_15_input_2(s8_s9_s10_s11_s12_s13_s14_s15),
    .plus_15_output(sall),
    .plus_15_enable(en_15));

  always @(smooth_block_sel, sall, s0_s1, s0_s1_s2_s3, s0_s1_s2_s3_s4_s5_s6_s7) begin
    smooth_block_data_output <= {12{1'bx}};
    case(smooth_block_sel)
    3'b001 : begin
      smooth_block_data_output[11:1] <= s0_s1[12:2];
      smooth_block_data_output[0] <= s0_s1[1] | s0_s1[0];
    end
    3'b010 : begin
      smooth_block_data_output[11:1] <= s0_s1_s2_s3[13:3];
      smooth_block_data_output[0] <= s0_s1_s2_s3[2] | s0_s1_s2_s3[1];
    end
    3'b011 : begin
      smooth_block_data_output[11:1] <= s0_s1_s2_s3_s4_s5_s6_s7[14:4];
      smooth_block_data_output[0] <= s0_s1_s2_s3_s4_s5_s6_s7[3] | s0_s1_s2_s3_s4_s5_s6_s7[2];
    end
    3'b100 : begin
      smooth_block_data_output[11:1] <= sall[15:5];
      smooth_block_data_output[0] <= sall[4] | sall[3];
    end
    default : begin
      smooth_block_data_output <= {12{1'bx}};
    end
    endcase
  end

  always @(smooth_block_sel) begin
    case(smooth_block_sel)
    3'b001 : begin
      en_12_1 <= 1'b1;
      en_12_2 <= 1'b0;
      en_12_3 <= 1'b0;
      en_12_4 <= 1'b0;
      en_12_5 <= 1'b0;
      en_12_6 <= 1'b0;
      en_12_7 <= 1'b0;
      en_12_8 <= 1'b0;
      en_13_1 <= 1'b0;
      en_13_2 <= 1'b0;
      en_13_3 <= 1'b0;
      en_13_4 <= 1'b0;
      en_14_1 <= 1'b0;
      en_14_2 <= 1'b0;
      en_15 <= 1'b0;
    end
    3'b010 : begin
      en_12_1 <= 1'b1;
      en_12_2 <= 1'b1;
      en_12_3 <= 1'b0;
      en_12_4 <= 1'b0;
      en_12_5 <= 1'b0;
      en_12_6 <= 1'b0;
      en_12_7 <= 1'b0;
      en_12_8 <= 1'b0;
      en_13_1 <= 1'b1;
      en_13_2 <= 1'b0;
      en_13_3 <= 1'b0;
      en_13_4 <= 1'b0;
      en_14_1 <= 1'b0;
      en_14_2 <= 1'b0;
      en_15 <= 1'b0;
    end
    3'b011 : begin
      en_12_1 <= 1'b1;
      en_12_2 <= 1'b1;
      en_12_3 <= 1'b1;
      en_12_4 <= 1'b1;
      en_12_5 <= 1'b0;
      en_12_6 <= 1'b0;
      en_12_7 <= 1'b0;
      en_12_8 <= 1'b0;
      en_13_1 <= 1'b1;
      en_13_2 <= 1'b1;
      en_13_3 <= 1'b0;
      en_13_4 <= 1'b0;
      en_14_1 <= 1'b1;
      en_14_2 <= 1'b0;
      en_15 <= 1'b0;
    end
    3'b100 : begin
      en_12_1 <= 1'b1;
      en_12_2 <= 1'b1;
      en_12_3 <= 1'b1;
      en_12_4 <= 1'b1;
      en_12_5 <= 1'b1;
      en_12_6 <= 1'b1;
      en_12_7 <= 1'b1;
      en_12_8 <= 1'b1;
      en_13_1 <= 1'b1;
      en_13_2 <= 1'b1;
      en_13_3 <= 1'b1;
      en_13_4 <= 1'b1;
      en_14_1 <= 1'b1;
      en_14_2 <= 1'b1;
      en_15 <= 1'b1;
    end
    default : begin
      en_12_1 <= 1'b0;
      en_12_2 <= 1'b0;
      en_12_3 <= 1'b0;
      en_12_4 <= 1'b0;
      en_12_5 <= 1'b0;
      en_12_6 <= 1'b0;
      en_12_7 <= 1'b0;
      en_12_8 <= 1'b0;
      en_13_1 <= 1'b0;
      en_13_2 <= 1'b0;
      en_13_3 <= 1'b0;
      en_13_4 <= 1'b0;
      en_14_1 <= 1'b0;
      en_14_2 <= 1'b0;
      en_15 <= 1'b0;
    end
    endcase
  end


endmodule
