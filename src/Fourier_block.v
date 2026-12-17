// File Fourier_block.vhd translated with vhd2vl 3.0 VHDL to Verilog RTL translator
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

module fourier_block(
input wire [191:0] fourier_block_data_input,
input wire fourier_block_en,
output wire [161:0] fourier_block_data_output
);




wire [11:0] s0; wire [11:0] s1; wire [11:0] s2; wire [11:0] s3; wire [11:0] s4; wire [11:0] s5; wire [11:0] s6; wire [11:0] s7;
wire [11:0] s8; wire [11:0] s9; wire [11:0] s10; wire [11:0] s11; wire [11:0] s12; wire [11:0] s13; wire [11:0] s14; wire [11:0] s15;
wire [12:0] s1_0; wire [12:0] s1_1; wire [12:0] s1_2; wire [12:0] s1_3; wire [12:0] s1_4; wire [12:0] s1_5; wire [12:0] s1_6; wire [12:0] s1_7;
wire [12:0] s1_8; wire [12:0] s1_9; wire [12:0] s1_10; wire [12:0] s1_11; wire [12:0] s1_12; wire [12:0] s1_13; wire [12:0] s1_14; wire [12:0] s1_15;
wire [13:0] s2_0_re; wire [13:0] s2_1_re; wire [13:0] s2_2_re; wire [13:0] s2_3_re; wire [13:0] s2_4_re; wire [13:0] s2_5_re; wire [13:0] s2_6_re; wire [13:0] s2_7_re;
wire [13:0] s2_8_re; wire [13:0] s2_9_re; wire [13:0] s2_10_re; wire [13:0] s2_11_re; wire [13:0] s2_13_re; wire [13:0] s2_14_re; wire [13:0] s2_15_re;
wire [13:0] s2_9_im; wire [13:0] s2_10_im; wire [13:0] s2_11_im; wire [13:0] s2_12_im; wire [13:0] s2_13_im; wire [13:0] s2_14_im; wire [13:0] s2_15_im;
wire [13:0] s2_9_im_tmp; wire [13:0] s2_11_im_tmp; wire [13:0] s2_13_im_tmp; wire [13:0] s2_15_im_tmp;
wire [13:0] s2_13_re_tmp; wire [13:0] s2_14_tmp; wire [13:0] s2_15_re_tmp;
wire [14:0] s3_0_re; wire [14:0] s3_1_re; wire [14:0] s3_2_re; wire [14:0] s3_3_re; wire [14:0] s3_4_re; wire [14:0] s3_5_re; wire [14:0] s3_7_re;
wire [14:0] s3_8_re; wire [14:0] s3_9_re; wire [14:0] s3_10_re; wire [14:0] s3_11_re; wire [14:0] s3_12_re; wire [14:0] s3_13_re; wire [14:0] s3_14_re; wire [14:0] s3_15_re;
wire [14:0] s3_5_im; wire [14:0] s3_6_im; wire [14:0] s3_7_im; wire [14:0] s3_8_im; wire [14:0] s3_9_im; wire [14:0] s3_10_im; wire [14:0] s3_11_im;
wire [14:0] s3_12_im; wire [14:0] s3_13_im; wire [14:0] s3_14_im; wire [14:0] s3_15_im;
wire [14:0] s3_5_re_tmp; wire [14:0] s3_6_im_tmp; wire [14:0] s3_7_re_tmp; wire [14:0] s3_7_shift_tmp;
wire [14:0] s3_13_re_tmp; wire [14:0] s3_13_im_tmp; wire [14:0] s3_13_minus_tmp; wire [14:0] s3_13_plus_tmp;
wire [14:0] s3_14_im_tmp; wire [14:0] s3_15_re_tmp; wire [14:0] s3_15_im_tmp; wire [14:0] s3_15_minus_tmp; wire [14:0] s3_15_plus_tmp; wire [14:0] s3_15_1_im;
wire [15:0] s4_0_re; wire [15:0] s4_1_re; wire [15:0] s4_2_re; wire [15:0] s4_3_re; wire [15:0] s4_4_re; wire [15:0] s4_5_re; wire [15:0] s4_7_re;
wire [15:0] s4_8_re; wire [15:0] s4_9_re; wire [15:0] s4_10_re; wire [15:0] s4_11_re; wire [15:0] s4_12_re; wire [15:0] s4_13_re; wire [15:0] s4_14_re; wire [15:0] s4_15_re;
wire [15:0] s4_1_im; wire [15:0] s4_3_im; wire [15:0] s4_5_im; wire [15:0] s4_6_im; wire [15:0] s4_7_im; wire [15:0] s4_8_im; wire [15:0] s4_9_im;
wire [15:0] s4_10_im; wire [15:0] s4_11_im; wire [15:0] s4_12_im; wire [15:0] s4_13_im; wire [15:0] s4_14_im; wire [15:0] s4_15_im;
wire [15:0] s4_3_im_tmp; wire [15:0] s4_7_im_tmp; wire [15:0] s4_11_im_tmp; wire [15:0] s4_15_im_tmp;
wire [16:0] x0_re; wire [16:0] x8_re;
wire [16:0] x1_re; wire [16:0] x2_re; wire [16:0] x3_re; wire [16:0] x4_re; wire [16:0] x5_re; wire [16:0] x6_re; wire [16:0] x7_re;
wire [16:0] x1_im; wire [16:0] x2_im; wire [16:0] x3_im; wire [16:0] x4_im; wire [16:0] x5_im; wire [16:0] x6_im; wire [16:0] x7_im;
wire [17:0] x0; wire [17:0] x1; wire [17:0] x2; wire [17:0] x3; wire [17:0] x4; wire [17:0] x5; wire [17:0] x6; wire [17:0] x7; wire [17:0] x8;

  assign s0 = fourier_block_data_input[11:0];
  assign s1 = fourier_block_data_input[23:12];
  assign s2 = fourier_block_data_input[35:24];
  assign s3 = fourier_block_data_input[47:36];
  assign s4 = fourier_block_data_input[59:48];
  assign s5 = fourier_block_data_input[71:60];
  assign s6 = fourier_block_data_input[83:72];
  assign s7 = fourier_block_data_input[95:84];
  assign s8 = fourier_block_data_input[107:96];
  assign s9 = fourier_block_data_input[119:108];
  assign s10 = fourier_block_data_input[131:120];
  assign s11 = fourier_block_data_input[143:132];
  assign s12 = fourier_block_data_input[155:144];
  assign s13 = fourier_block_data_input[167:156];
  assign s14 = fourier_block_data_input[179:168];
  assign s15 = fourier_block_data_input[191:180];
  plus_12_fourier_block plus_12_fourier_block_1_component(
    .plus_12_fourier_input_1(s0),
    .plus_12_fourier_input_2(s8),
    .plus_12_fourier_en(fourier_block_en),
    .plus_12_fourier_output(s1_0));

  plus_12_fourier_block plus_12_fourier_block_2_component(
    .plus_12_fourier_input_1(s1),
    .plus_12_fourier_input_2(s9),
    .plus_12_fourier_en(fourier_block_en),
    .plus_12_fourier_output(s1_1));

  plus_12_fourier_block plus_12_fourier_block_3_component(
    .plus_12_fourier_input_1(s2),
    .plus_12_fourier_input_2(s10),
    .plus_12_fourier_en(fourier_block_en),
    .plus_12_fourier_output(s1_2));

  plus_12_fourier_block plus_12_fourier_block_4_component(
    .plus_12_fourier_input_1(s3),
    .plus_12_fourier_input_2(s11),
    .plus_12_fourier_en(fourier_block_en),
    .plus_12_fourier_output(s1_3));

  plus_12_fourier_block plus_12_fourier_block_5_component(
    .plus_12_fourier_input_1(s4),
    .plus_12_fourier_input_2(s12),
    .plus_12_fourier_en(fourier_block_en),
    .plus_12_fourier_output(s1_4));

  plus_12_fourier_block plus_12_fourier_block_6_component(
    .plus_12_fourier_input_1(s5),
    .plus_12_fourier_input_2(s13),
    .plus_12_fourier_en(fourier_block_en),
    .plus_12_fourier_output(s1_5));

  plus_12_fourier_block plus_12_fourier_block_7_component(
    .plus_12_fourier_input_1(s6),
    .plus_12_fourier_input_2(s14),
    .plus_12_fourier_en(fourier_block_en),
    .plus_12_fourier_output(s1_6));

  plus_12_fourier_block plus_12_fourier_block_8_component(
    .plus_12_fourier_input_1(s7),
    .plus_12_fourier_input_2(s15),
    .plus_12_fourier_en(fourier_block_en),
    .plus_12_fourier_output(s1_7));

  minus_12_fourier_block minus_12_fourier_block_1_component(
    .minus_12_fourier_input_1(s0),
    .minus_12_fourier_input_2(s8),
    .minus_12_fourier_en(fourier_block_en),
    .minus_12_fourier_output(s1_8));

  minus_12_fourier_block minus_12_fourier_block_2_component(
    .minus_12_fourier_input_1(s1),
    .minus_12_fourier_input_2(s9),
    .minus_12_fourier_en(fourier_block_en),
    .minus_12_fourier_output(s1_9));

  minus_12_fourier_block minus_12_fourier_block_3_component(
    .minus_12_fourier_input_1(s2),
    .minus_12_fourier_input_2(s10),
    .minus_12_fourier_en(fourier_block_en),
    .minus_12_fourier_output(s1_10));

  minus_12_fourier_block minus_12_fourier_block_4_component(
    .minus_12_fourier_input_1(s3),
    .minus_12_fourier_input_2(s11),
    .minus_12_fourier_en(fourier_block_en),
    .minus_12_fourier_output(s1_11));

  minus_12_fourier_block minus_12_fourier_block_5_component(
    .minus_12_fourier_input_1(s4),
    .minus_12_fourier_input_2(s12),
    .minus_12_fourier_en(fourier_block_en),
    .minus_12_fourier_output(s1_12));

  minus_12_fourier_block minus_12_fourier_block_6_component(
    .minus_12_fourier_input_1(s5),
    .minus_12_fourier_input_2(s13),
    .minus_12_fourier_en(fourier_block_en),
    .minus_12_fourier_output(s1_13));

  minus_12_fourier_block minus_12_fourier_block_7_component(
    .minus_12_fourier_input_1(s6),
    .minus_12_fourier_input_2(s14),
    .minus_12_fourier_en(fourier_block_en),
    .minus_12_fourier_output(s1_14));

  minus_12_fourier_block minus_12_fourier_block_8_component(
    .minus_12_fourier_input_1(s7),
    .minus_12_fourier_input_2(s15),
    .minus_12_fourier_en(fourier_block_en),
    .minus_12_fourier_output(s1_15));

  assign s2_0_re = s1_0;
  assign s2_1_re = s1_1;
  assign s2_2_re = s1_2;
  assign s2_3_re = s1_3;
  assign s2_4_re = s1_4;
  assign s2_5_re = s1_5;
  assign s2_6_re = s1_6;
  assign s2_7_re = s1_7;
  assign s2_8_re = s1_8;
  assign s2_12_im =  -(s1_12);
  shift_fourier_1_1_block shift_fourier_1_1_1_block_component(
    .shift_fourier_1_1_block_input(s1_10),
    .shift_fourier_1_1_block_output(s2_10_re));

  assign s2_10_im =  -(s2_10_re);
  shift_fourier_1_1_block shift_fourier_1_1_2_block_component(
    .shift_fourier_1_1_block_input(s1_14),
    .shift_fourier_1_1_block_output(s2_14_tmp));

  assign s2_14_im =  -(s2_14_tmp);
  assign s2_14_re =  -(s2_14_tmp);
  shift_fourier_1_2_block shift_fourier_1_2_1_block_component(
    .shift_fourier_1_2_block_input(s1_9),
    .shift_fourier_1_2_block_output(s2_9_re));

  shift_fourier_1_2_block shift_fourier_1_2_2_block_component(
    .shift_fourier_1_2_block_input(s1_11),
    .shift_fourier_1_2_block_output(s2_11_im_tmp));

  assign s2_11_im =  -(s2_11_im_tmp);
  shift_fourier_1_2_block shift_fourier_1_2_3_block_component(
    .shift_fourier_1_2_block_input(s1_13),
    .shift_fourier_1_2_block_output(s2_13_im_tmp));

  assign s2_13_im =  -(s2_13_im_tmp);
  shift_fourier_1_2_block shift_fourier_1_2_4_block_component(
    .shift_fourier_1_2_block_input(s1_15),
    .shift_fourier_1_2_block_output(s2_15_re_tmp));

  assign s2_15_re =  -(s2_15_re_tmp);
  shift_fourier_1_3_block shift_fourier_1_3_1_block_component(
    .shift_fourier_1_3_block_input(s1_9),
    .shift_fourier_1_3_block_output(s2_9_im_tmp));

  assign s2_9_im =  -(s2_9_im_tmp);
  shift_fourier_1_3_block shift_fourier_1_3_2_block_component(
    .shift_fourier_1_3_block_input(s1_11),
    .shift_fourier_1_3_block_output(s2_11_re));

  shift_fourier_1_3_block shift_fourier_1_3_3_block_component(
    .shift_fourier_1_3_block_input(s1_13),
    .shift_fourier_1_3_block_output(s2_13_re_tmp));

  assign s2_13_re =  -(s2_13_re_tmp);
  shift_fourier_1_3_block shift_fourier_1_3_4_block_component(
    .shift_fourier_1_3_block_input(s1_15),
    .shift_fourier_1_3_block_output(s2_15_im_tmp));

  assign s2_15_im =  -(s2_15_im_tmp);
  plus_13_fourier_block plus_13_fourier_block_1_component(
    .plus_13_fourier_input_1(s2_0_re),
    .plus_13_fourier_input_2(s2_4_re),
    .plus_13_fourier_output(s3_0_re));

  plus_13_fourier_block plus_13_fourier_block_3_component(
    .plus_13_fourier_input_1(s2_1_re),
    .plus_13_fourier_input_2(s2_5_re),
    .plus_13_fourier_output(s3_1_re));

  plus_13_fourier_block plus_13_fourier_block_5_component(
    .plus_13_fourier_input_1(s2_2_re),
    .plus_13_fourier_input_2(s2_6_re),
    .plus_13_fourier_output(s3_2_re));

  plus_13_fourier_block plus_13_fourier_block_7_component(
    .plus_13_fourier_input_1(s2_3_re),
    .plus_13_fourier_input_2(s2_7_re),
    .plus_13_fourier_output(s3_3_re));

  minus_13_fourier_block minus_13_fourier_block_1_component(
    .minus_13_fourier_input_1(s2_0_re),
    .minus_13_fourier_input_2(s2_4_re),
    .minus_13_fourier_output(s3_4_re));

  minus_13_fourier_block minus_13_fourier_block_3_component(
    .minus_13_fourier_input_1(s2_1_re),
    .minus_13_fourier_input_2(s2_5_re),
    .minus_13_fourier_output(s3_5_re_tmp));

  shift_fourier_2_block shift_fourier_2_block_1_component(
    .shift_fourier_2_block_input(s3_5_re_tmp),
    .shift_fourier_2_block_output(s3_5_re));

  assign s3_5_im =  -(s3_5_re);
  minus_13_fourier_block minus_13_fourier_block_6_component(
    .minus_13_fourier_input_1(s2_2_re),
    .minus_13_fourier_input_2(s2_6_re),
    .minus_13_fourier_output(s3_6_im_tmp));

  assign s3_6_im =  -(s3_6_im_tmp);
  minus_13_fourier_block minus_13_fourier_block_7_component(
    .minus_13_fourier_input_1(s2_3_re),
    .minus_13_fourier_input_2(s2_7_re),
    .minus_13_fourier_output(s3_7_re_tmp));

  shift_fourier_2_block shift_fourier_2_block_4_component(
    .shift_fourier_2_block_input(s3_7_re_tmp),
    .shift_fourier_2_block_output(s3_7_shift_tmp));

  assign s3_7_re =  -(s3_7_shift_tmp);
  assign s3_7_im =  -(s3_7_shift_tmp);
  assign s3_8_re = s2_8_re;
  assign s3_8_im = s2_12_im;
  assign s3_12_re = s2_8_re;
  assign s3_12_im =  -(s2_12_im);
  plus_13_fourier_block plus_13_fourier_block_11_component(
    .plus_13_fourier_input_1(s2_9_im),
    .plus_13_fourier_input_2(s2_13_im),
    .plus_13_fourier_output(s3_9_im));

  plus_13_fourier_block plus_13_fourier_block_12_component(
    .plus_13_fourier_input_1(s2_9_re),
    .plus_13_fourier_input_2(s2_13_re),
    .plus_13_fourier_output(s3_9_re));

  plus_13_fourier_block plus_13_fourier_block_13_component(
    .plus_13_fourier_input_1(s2_10_im),
    .plus_13_fourier_input_2(s2_14_im),
    .plus_13_fourier_output(s3_10_im));

  plus_13_fourier_block plus_13_fourier_block_14_component(
    .plus_13_fourier_input_1(s2_10_re),
    .plus_13_fourier_input_2(s2_14_re),
    .plus_13_fourier_output(s3_10_re));

  plus_13_fourier_block plus_13_fourier_block_15_component(
    .plus_13_fourier_input_1(s2_11_im),
    .plus_13_fourier_input_2(s2_15_im),
    .plus_13_fourier_output(s3_11_im));

  plus_13_fourier_block plus_13_fourier_block_16_component(
    .plus_13_fourier_input_1(s2_11_re),
    .plus_13_fourier_input_2(s2_15_re),
    .plus_13_fourier_output(s3_11_re));

  minus_13_fourier_block minus_13_fourier_block_11_component(
    .minus_13_fourier_input_1(s2_9_re),
    .minus_13_fourier_input_2(s2_13_re),
    .minus_13_fourier_output(s3_13_re_tmp));

  minus_13_fourier_block minus_13_fourier_block_12_component(
    .minus_13_fourier_input_1(s2_9_im),
    .minus_13_fourier_input_2(s2_13_im),
    .minus_13_fourier_output(s3_13_im_tmp));

  minus_13_fourier_tmp_block minus_13_fourier_tmp_block_3_component(
    .minus_13_fourier_tmp_input_1(s3_13_im_tmp),
    .minus_13_fourier_tmp_input_2(s3_13_re_tmp),
    .minus_13_fourier_tmp_output(s3_13_minus_tmp));

  shift_fourier_2_block shift_fourier_2_block_5_component(
    .shift_fourier_2_block_input(s3_13_minus_tmp),
    .shift_fourier_2_block_output(s3_13_im));

  plus_13_fourier_tmp_block plus_13_fourier_tmp_block_3_component(
    .plus_13_fourier_tmp_input_1(s3_13_im_tmp),
    .plus_13_fourier_tmp_input_2(s3_13_re_tmp),
    .plus_13_fourier_tmp_output(s3_13_plus_tmp));

  shift_fourier_2_block shift_fourier_2_block_6_component(
    .shift_fourier_2_block_input(s3_13_plus_tmp),
    .shift_fourier_2_block_output(s3_13_re));

  minus_13_fourier_block minus_13_fourier_block_13_component(
    .minus_13_fourier_input_1(s2_10_im),
    .minus_13_fourier_input_2(s2_14_im),
    .minus_13_fourier_output(s3_14_re));

  minus_13_fourier_block minus_13_fourier_block_14_component(
    .minus_13_fourier_input_1(s2_10_re),
    .minus_13_fourier_input_2(s2_14_re),
    .minus_13_fourier_output(s3_14_im_tmp));

  assign s3_14_im =  -(s3_14_im_tmp);
  minus_13_fourier_block minus_13_fourier_block_15_component(
    .minus_13_fourier_input_1(s2_11_re),
    .minus_13_fourier_input_2(s2_15_re),
    .minus_13_fourier_output(s3_15_re_tmp));

  minus_13_fourier_block minus_13_fourier_block_16_component(
    .minus_13_fourier_input_1(s2_11_im),
    .minus_13_fourier_input_2(s2_15_im),
    .minus_13_fourier_output(s3_15_im_tmp));

  minus_13_fourier_tmp_block minus_13_fourier_tmp_block_4_component(
    .minus_13_fourier_tmp_input_1(s3_15_im_tmp),
    .minus_13_fourier_tmp_input_2(s3_15_re_tmp),
    .minus_13_fourier_tmp_output(s3_15_minus_tmp));

  shift_fourier_2_block shift_fourier_2_block_7_component(
    .shift_fourier_2_block_input(s3_15_minus_tmp),
    .shift_fourier_2_block_output(s3_15_re));

  plus_13_fourier_tmp_block plus_13_fourier_tmp_block_4_component(
    .plus_13_fourier_tmp_input_1(s3_15_im_tmp),
    .plus_13_fourier_tmp_input_2(s3_15_re_tmp),
    .plus_13_fourier_tmp_output(s3_15_plus_tmp));

  shift_fourier_2_block shift_fourier_2_block_8_component(
    .shift_fourier_2_block_input(s3_15_plus_tmp),
    .shift_fourier_2_block_output(s3_15_1_im));

  assign s3_15_im =  -(s3_15_1_im);
  plus_14_fourier_block plus_14_fourier_block_1_component(
    .plus_14_fourier_input_1(s3_0_re),
    .plus_14_fourier_input_2(s3_2_re),
    .plus_14_fourier_output(s4_0_re));

  plus_14_fourier_block plus_14_fourier_block_3_component(
    .plus_14_fourier_input_1(s3_1_re),
    .plus_14_fourier_input_2(s3_3_re),
    .plus_14_fourier_output(s4_1_re));

  minus_14_fourier_block minus_14_fourier_block_1_component(
    .minus_14_fourier_input_1(s3_0_re),
    .minus_14_fourier_input_2(s3_2_re),
    .minus_14_fourier_output(s4_2_re));

  minus_14_fourier_block minus_14_fourier_block_4_component(
    .minus_14_fourier_input_1(s3_1_re),
    .minus_14_fourier_input_2(s3_3_re),
    .minus_14_fourier_output(s4_3_im_tmp));

  assign s4_3_im =  -(s4_3_im_tmp);
  assign s4_4_re = s3_4_re;
  assign s4_6_im = s3_6_im;
  plus_14_fourier_block plus_14_fourier_block_7_component(
    .plus_14_fourier_input_1(s3_5_re),
    .plus_14_fourier_input_2(s3_7_re),
    .plus_14_fourier_output(s4_5_re));

  plus_14_fourier_block plus_14_fourier_block_8_component(
    .plus_14_fourier_input_1(s3_5_im),
    .plus_14_fourier_input_2(s3_7_im),
    .plus_14_fourier_output(s4_5_im));

  minus_14_fourier_block minus_14_fourier_block_7_component(
    .minus_14_fourier_input_1(s3_5_im),
    .minus_14_fourier_input_2(s3_7_im),
    .minus_14_fourier_output(s4_7_re));

  minus_14_fourier_block minus_14_fourier_block_8_component(
    .minus_14_fourier_input_1(s3_5_re),
    .minus_14_fourier_input_2(s3_7_re),
    .minus_14_fourier_output(s4_7_im_tmp));

  assign s4_7_im =  -(s4_7_im_tmp);
  plus_14_fourier_block plus_14_fourier_block_9_component(
    .plus_14_fourier_input_1(s3_8_re),
    .plus_14_fourier_input_2(s3_10_re),
    .plus_14_fourier_output(s4_8_re));

  plus_14_fourier_block plus_14_fourier_block_10_component(
    .plus_14_fourier_input_1(s3_8_im),
    .plus_14_fourier_input_2(s3_10_im),
    .plus_14_fourier_output(s4_8_im));

  plus_14_fourier_block plus_14_fourier_block_11_component(
    .plus_14_fourier_input_1(s3_9_re),
    .plus_14_fourier_input_2(s3_11_re),
    .plus_14_fourier_output(s4_9_re));

  plus_14_fourier_block plus_14_fourier_block_12_component(
    .plus_14_fourier_input_1(s3_9_im),
    .plus_14_fourier_input_2(s3_11_im),
    .plus_14_fourier_output(s4_9_im));

  minus_14_fourier_block minus_14_fourier_block_9_component(
    .minus_14_fourier_input_1(s3_8_re),
    .minus_14_fourier_input_2(s3_10_re),
    .minus_14_fourier_output(s4_10_re));

  minus_14_fourier_block minus_14_fourier_block_10_component(
    .minus_14_fourier_input_1(s3_8_im),
    .minus_14_fourier_input_2(s3_10_im),
    .minus_14_fourier_output(s4_10_im));

  minus_14_fourier_block minus_14_fourier_block_11_component(
    .minus_14_fourier_input_1(s3_9_im),
    .minus_14_fourier_input_2(s3_11_im),
    .minus_14_fourier_output(s4_11_re));

  minus_14_fourier_block minus_14_fourier_block_12_component(
    .minus_14_fourier_input_1(s3_9_re),
    .minus_14_fourier_input_2(s3_11_re),
    .minus_14_fourier_output(s4_11_im_tmp));

  assign s4_11_im =  -(s4_11_im_tmp);
  plus_14_fourier_block plus_14_fourier_block_13_component(
    .plus_14_fourier_input_1(s3_12_re),
    .plus_14_fourier_input_2(s3_14_re),
    .plus_14_fourier_output(s4_12_re));

  plus_14_fourier_block plus_14_fourier_block_14_component(
    .plus_14_fourier_input_1(s3_12_im),
    .plus_14_fourier_input_2(s3_14_im),
    .plus_14_fourier_output(s4_12_im));

  plus_14_fourier_block plus_14_fourier_block_15_component(
    .plus_14_fourier_input_1(s3_13_re),
    .plus_14_fourier_input_2(s3_15_re),
    .plus_14_fourier_output(s4_13_re));

  plus_14_fourier_block plus_14_fourier_block_16_component(
    .plus_14_fourier_input_1(s3_13_im),
    .plus_14_fourier_input_2(s3_15_im),
    .plus_14_fourier_output(s4_13_im));

  minus_14_fourier_block minus_14_fourier_block_13_component(
    .minus_14_fourier_input_1(s3_12_re),
    .minus_14_fourier_input_2(s3_14_re),
    .minus_14_fourier_output(s4_14_re));

  minus_14_fourier_block minus_14_fourier_block_14_component(
    .minus_14_fourier_input_1(s3_12_im),
    .minus_14_fourier_input_2(s3_14_im),
    .minus_14_fourier_output(s4_14_im));

  minus_14_fourier_block minus_14_fourier_block_15_component(
    .minus_14_fourier_input_1(s3_13_im),
    .minus_14_fourier_input_2(s3_15_im),
    .minus_14_fourier_output(s4_15_re));

  minus_14_fourier_block minus_14_fourier_block_16_component(
    .minus_14_fourier_input_1(s3_13_re),
    .minus_14_fourier_input_2(s3_15_re),
    .minus_14_fourier_output(s4_15_im_tmp));

  assign s4_15_im =  -(s4_15_im_tmp);
  plus_15_fourier_block plus_15_fourier_block_1_component(
    .plus_15_fourier_input_1(s4_0_re),
    .plus_15_fourier_input_2(s4_1_re),
    .plus_15_fourier_output(x0_re));

  minus_15_fourier_block minus_15_fourier_block_2_component(
    .minus_15_fourier_input_1(s4_0_re),
    .minus_15_fourier_input_2(s4_1_re),
    .minus_15_fourier_output(x8_re));

  assign x4_im = s4_3_im;
  assign x4_re = s4_2_re;
  assign x2_im = s4_5_im;
  plus_15_fourier_block plus_15_fourier_block_6_component(
    .plus_15_fourier_input_1(s4_4_re),
    .plus_15_fourier_input_2(s4_5_re),
    .plus_15_fourier_output(x2_re));

  plus_15_fourier_block plus_15_fourier_block_7_component(
    .plus_15_fourier_input_1(s4_6_im),
    .plus_15_fourier_input_2(s4_7_im),
    .plus_15_fourier_output(x6_im));

  assign x6_re = s4_7_re;
  plus_15_fourier_block plus_15_fourier_block_9_component(
    .plus_15_fourier_input_1(s4_8_im),
    .plus_15_fourier_input_2(s4_9_im),
    .plus_15_fourier_output(x1_im));

  plus_15_fourier_block plus_15_fourier_block_10_component(
    .plus_15_fourier_input_1(s4_8_re),
    .plus_15_fourier_input_2(s4_9_re),
    .plus_15_fourier_output(x1_re));

  plus_15_fourier_block plus_15_fourier_block_11_component(
    .plus_15_fourier_input_1(s4_10_im),
    .plus_15_fourier_input_2(s4_11_im),
    .plus_15_fourier_output(x5_im));

  plus_15_fourier_block plus_15_fourier_block_12_component(
    .plus_15_fourier_input_1(s4_10_re),
    .plus_15_fourier_input_2(s4_11_re),
    .plus_15_fourier_output(x5_re));

  plus_15_fourier_block plus_15_fourier_block_13_component(
    .plus_15_fourier_input_1(s4_12_re),
    .plus_15_fourier_input_2(s4_13_re),
    .plus_15_fourier_output(x3_re));

  plus_15_fourier_block plus_15_fourier_block_14_component(
    .plus_15_fourier_input_1(s4_12_im),
    .plus_15_fourier_input_2(s4_13_im),
    .plus_15_fourier_output(x3_im));

  plus_15_fourier_block plus_15_fourier_block_15_component(
    .plus_15_fourier_input_1(s4_14_im),
    .plus_15_fourier_input_2(s4_15_im),
    .plus_15_fourier_output(x7_im));

  plus_15_fourier_block plus_15_fourier_block_16_component(
    .plus_15_fourier_input_1(s4_14_re),
    .plus_15_fourier_input_2(s4_15_re),
    .plus_15_fourier_output(x7_re));

  assign x0 = ( ( $signed(x0_re) < 0 ) ? -$signed(x0_re) : x0_re );
  assign x8 = ( ( $signed(x8_re) < 0 ) ? -$signed(x8_re) : x8_re );
  abs_fourier_block abs_fourier_block_2_component(
    .abs_fourier_re(x1_re),
    .abs_fourier_im(x1_im),
    .abs_fourier_abs(x1));

  abs_fourier_block abs_fourier_block_3_component(
    .abs_fourier_re(x2_re),
    .abs_fourier_im(x2_im),
    .abs_fourier_abs(x2));

  abs_fourier_block abs_fourier_block_4_component(
    .abs_fourier_re(x3_re),
    .abs_fourier_im(x3_im),
    .abs_fourier_abs(x3));

  abs_fourier_block abs_fourier_block_5_component(
    .abs_fourier_re(x4_re),
    .abs_fourier_im(x4_im),
    .abs_fourier_abs(x4));

  abs_fourier_block abs_fourier_block_6_component(
    .abs_fourier_re(x5_re),
    .abs_fourier_im(x5_im),
    .abs_fourier_abs(x5));

  abs_fourier_block abs_fourier_block_7_component(
    .abs_fourier_re(x6_re),
    .abs_fourier_im(x6_im),
    .abs_fourier_abs(x6));

  abs_fourier_block abs_fourier_block_8_component(
    .abs_fourier_re(x7_re),
    .abs_fourier_im(x7_im),
    .abs_fourier_abs(x7));

  assign fourier_block_data_output = {x8,x7,x6,x5,x4,x3,x2,x1,x0};

endmodule
