// File Window_block.vhd translated with vhd2vl 3.0 VHDL to Verilog RTL translator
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

module window_block(
input wire [11:0] window_block_input_data,
output wire [11:0] window_block_output_data,
output wire [191:0] window_block_output_work,
input wire [90:0] window_block_hub_sel,
input wire window_block_reset,
input wire window_block_step,
input wire window_block_clk,
input wire [1:0] window_block_sel_output
);




wire [11:0] input_reg_1;
wire [11:0] input_reg_2;
wire [11:0] input_reg_3;
wire [11:0] input_reg_4;
wire [11:0] input_reg_5;
wire [11:0] input_reg_6;
wire [11:0] input_reg_7;
wire [11:0] input_reg_8;
wire [11:0] input_reg_9;
wire [11:0] input_reg_10;
wire [11:0] input_reg_11;
wire [11:0] input_reg_12;
wire [11:0] input_reg_13;
wire [11:0] input_reg_14;
wire [11:0] input_reg_15;
wire [11:0] input_reg_16;
wire [11:0] input_reg_tpm;
wire push_reg_1;
wire push_reg_2;
wire push_reg_3;
wire push_reg_4;
wire push_reg_5;
wire push_reg_6;
wire push_reg_7;
wire push_reg_8;
wire push_reg_9;
wire push_reg_10;
wire push_reg_11;
wire push_reg_12;
wire push_reg_13;
wire push_reg_14;
wire push_reg_15;
wire push_reg_16;
wire [11:0] plus_reg_1;
wire [11:0] plus_reg_9;
wire [11:0] plus_reg_16;
wire plus_sig_reg_1;
wire plus_sig_reg_9;
wire plus_sig_reg_16;
wire [11:0] output_reg_1;
wire [11:0] output_reg_2;
wire [11:0] output_reg_3;
wire [11:0] output_reg_4;
wire [11:0] output_reg_5;
wire [11:0] output_reg_6;
wire [11:0] output_reg_7;
wire [11:0] output_reg_8;
wire [11:0] output_reg_9;
wire [11:0] output_reg_10;
wire [11:0] output_reg_11;
wire [11:0] output_reg_12;
wire [11:0] output_reg_13;
wire [11:0] output_reg_14;
wire [11:0] output_reg_15;
wire [11:0] output_reg_16;
wire [11:0] hub_block_out_1_2_signal;
wire [11:0] hub_block_out_2_2_signal;
wire [11:0] hub_block_out_3_2_signal;
wire [11:0] hub_block_out_1_3_signal;
wire [11:0] hub_block_out_2_3_signal;
wire [11:0] hub_block_out_3_3_signal;
wire [11:0] hub_block_out_1_4_signal;
wire [11:0] hub_block_out_2_4_signal;
wire [11:0] hub_block_out_3_4_signal;
wire [11:0] hub_block_out_1_5_signal;
wire [11:0] hub_block_out_2_5_signal;
wire [11:0] hub_block_out_3_5_signal;
wire [11:0] hub_block_out_1_6_signal;
wire [11:0] hub_block_out_2_6_signal;
wire [11:0] hub_block_out_3_6_signal;
wire [11:0] hub_block_out_1_7_signal;
wire [11:0] hub_block_out_2_7_signal;
wire [11:0] hub_block_out_3_7_signal;
wire [11:0] hub_block_out_1_8_signal;
wire [11:0] hub_block_out_2_8_signal;
wire [11:0] hub_block_out_3_8_signal;
wire [11:0] hub_block_out_1_10_signal;
wire [11:0] hub_block_out_2_10_signal;
wire [11:0] hub_block_out_3_10_signal;
wire [11:0] hub_block_out_1_11_signal;
wire [11:0] hub_block_out_2_11_signal;
wire [11:0] hub_block_out_3_11_signal;
wire [11:0] hub_block_out_1_12_signal;
wire [11:0] hub_block_out_2_12_signal;
wire [11:0] hub_block_out_3_12_signal;
wire [11:0] hub_block_out_1_13_signal;
wire [11:0] hub_block_out_2_13_signal;
wire [11:0] hub_block_out_3_13_signal;
wire [11:0] hub_block_out_1_14_signal;
wire [11:0] hub_block_out_2_14_signal;
wire [11:0] hub_block_out_3_14_signal;
wire [11:0] hub_block_out_1_15_signal;
wire [11:0] hub_block_out_2_15_signal;
wire [11:0] hub_block_out_3_15_signal;
reg step_dly_1;
wire step_pulse_dly;
wire active_sum_1;
wire active_sum_9;
wire active_sum_16;

  assign input_reg_1 = window_block_input_data;
  window_reg_3_block window_reg_3_component_1(
    .window_reg_3_push(push_reg_1),
    .window_reg_3_plus(plus_sig_reg_1),
    .window_reg_3_reset(window_block_reset),
    .window_reg_3_input(input_reg_1),
    .window_reg_3_input_plus(plus_reg_1),
    .window_reg_3_output(input_reg_2));

  assign output_reg_1 = input_reg_2;
  window_reg_3_block window_reg_3_component_9(
    .window_reg_3_push(push_reg_9),
    .window_reg_3_plus(plus_sig_reg_9),
    .window_reg_3_reset(window_block_reset),
    .window_reg_3_input(input_reg_9),
    .window_reg_3_input_plus(plus_reg_9),
    .window_reg_3_output(input_reg_10));

  assign output_reg_9 = input_reg_10;
  window_reg_3_block window_reg_3_component_16(
    .window_reg_3_push(push_reg_16),
    .window_reg_3_plus(plus_sig_reg_16),
    .window_reg_3_reset(window_block_reset),
    .window_reg_3_input(input_reg_16),
    .window_reg_3_input_plus(plus_reg_16),
    .window_reg_3_output(input_reg_tpm));

  assign output_reg_16 = input_reg_tpm;
  window_reg_13_block window_reg_13_component_2(
    .window_reg_13_push(push_reg_2),
    .window_reg_13_reset(window_block_reset),
    .window_reg_13_input(input_reg_2),
    .window_reg_13_output(input_reg_3));

  assign output_reg_2 = input_reg_3;
  window_reg_13_block window_reg_13_component_3(
    .window_reg_13_push(push_reg_3),
    .window_reg_13_reset(window_block_reset),
    .window_reg_13_input(input_reg_3),
    .window_reg_13_output(input_reg_4));

  assign output_reg_3 = input_reg_4;
  window_reg_13_block window_reg_13_component_4(
    .window_reg_13_push(push_reg_4),
    .window_reg_13_reset(window_block_reset),
    .window_reg_13_input(input_reg_4),
    .window_reg_13_output(input_reg_5));

  assign output_reg_4 = input_reg_5;
  window_reg_13_block window_reg_13_component_5(
    .window_reg_13_push(push_reg_5),
    .window_reg_13_reset(window_block_reset),
    .window_reg_13_input(input_reg_5),
    .window_reg_13_output(input_reg_6));

  assign output_reg_5 = input_reg_6;
  window_reg_13_block window_reg_13_component_6(
    .window_reg_13_push(push_reg_6),
    .window_reg_13_reset(window_block_reset),
    .window_reg_13_input(input_reg_6),
    .window_reg_13_output(input_reg_7));

  assign output_reg_6 = input_reg_7;
  window_reg_13_block window_reg_13_component_7(
    .window_reg_13_push(push_reg_7),
    .window_reg_13_reset(window_block_reset),
    .window_reg_13_input(input_reg_7),
    .window_reg_13_output(input_reg_8));

  assign output_reg_7 = input_reg_8;
  window_reg_13_block window_reg_13_component_8(
    .window_reg_13_push(push_reg_8),
    .window_reg_13_reset(window_block_reset),
    .window_reg_13_input(input_reg_8),
    .window_reg_13_output(input_reg_9));

  assign output_reg_8 = input_reg_9;
  window_reg_13_block window_reg_13_component_10(
    .window_reg_13_push(push_reg_10),
    .window_reg_13_reset(window_block_reset),
    .window_reg_13_input(input_reg_10),
    .window_reg_13_output(input_reg_11));

  assign output_reg_10 = input_reg_11;
  window_reg_13_block window_reg_13_component_11(
    .window_reg_13_push(push_reg_11),
    .window_reg_13_reset(window_block_reset),
    .window_reg_13_input(input_reg_11),
    .window_reg_13_output(input_reg_12));

  assign output_reg_11 = input_reg_12;
  window_reg_13_block window_reg_13_component_12(
    .window_reg_13_push(push_reg_12),
    .window_reg_13_reset(window_block_reset),
    .window_reg_13_input(input_reg_12),
    .window_reg_13_output(input_reg_13));

  assign output_reg_12 = input_reg_13;
  window_reg_13_block window_reg_13_component_13(
    .window_reg_13_push(push_reg_13),
    .window_reg_13_reset(window_block_reset),
    .window_reg_13_input(input_reg_13),
    .window_reg_13_output(input_reg_14));

  assign output_reg_13 = input_reg_14;
  window_reg_13_block window_reg_13_component_14(
    .window_reg_13_push(push_reg_14),
    .window_reg_13_reset(window_block_reset),
    .window_reg_13_input(input_reg_14),
    .window_reg_13_output(input_reg_15));

  assign output_reg_14 = input_reg_15;
  window_reg_13_block window_reg_13_component_15(
    .window_reg_13_push(push_reg_15),
    .window_reg_13_reset(window_block_reset),
    .window_reg_13_input(input_reg_15),
    .window_reg_13_output(input_reg_16));

  assign output_reg_15 = input_reg_16;
  multiplexor_12_3_block multiplexor_12_3_component(
    .multiplexor_12_3_block_in_1(output_reg_1),
    .multiplexor_12_3_block_in_2(output_reg_9),
    .multiplexor_12_3_block_in_3(input_reg_tpm),
    .multiplexor_12_3_block_out(window_block_output_data),
    .multiplexor_12_3_block_sel(window_block_sel_output));

  assign window_block_output_work = {input_reg_tpm,input_reg_16,input_reg_15,input_reg_14,input_reg_13,input_reg_12,input_reg_11,input_reg_10,input_reg_9,input_reg_8,input_reg_7,input_reg_6,input_reg_5,input_reg_4,input_reg_3,input_reg_2};
  hub_block hub_block_2_component(
    .hub_block_in(input_reg_3),
    .hub_block_out_1(hub_block_out_1_2_signal),
    .hub_block_out_2(hub_block_out_2_2_signal),
    .hub_block_out_3(hub_block_out_3_2_signal),
    .hub_block_sh_sel(window_block_hub_sel[3:0]),
    .hub_block_dir_sel(window_block_hub_sel[6:5]),
    .hub_block_inv_sel(window_block_hub_sel[4]));

  hub_block hub_block_3_component(
    .hub_block_in(input_reg_4),
    .hub_block_out_1(hub_block_out_1_3_signal),
    .hub_block_out_2(hub_block_out_2_3_signal),
    .hub_block_out_3(hub_block_out_3_3_signal),
    .hub_block_sh_sel(window_block_hub_sel[10:7]),
    .hub_block_dir_sel(window_block_hub_sel[13:12]),
    .hub_block_inv_sel(window_block_hub_sel[11]));

  hub_block hub_block_4_component(
    .hub_block_in(input_reg_5),
    .hub_block_out_1(hub_block_out_1_4_signal),
    .hub_block_out_2(hub_block_out_2_4_signal),
    .hub_block_out_3(hub_block_out_3_4_signal),
    .hub_block_sh_sel(window_block_hub_sel[17:14]),
    .hub_block_dir_sel(window_block_hub_sel[20:19]),
    .hub_block_inv_sel(window_block_hub_sel[18]));

  hub_block hub_block_5_component(
    .hub_block_in(input_reg_6),
    .hub_block_out_1(hub_block_out_1_5_signal),
    .hub_block_out_2(hub_block_out_2_5_signal),
    .hub_block_out_3(hub_block_out_3_5_signal),
    .hub_block_sh_sel(window_block_hub_sel[24:21]),
    .hub_block_dir_sel(window_block_hub_sel[27:26]),
    .hub_block_inv_sel(window_block_hub_sel[25]));

  hub_block hub_block_6_component(
    .hub_block_in(input_reg_7),
    .hub_block_out_1(hub_block_out_1_6_signal),
    .hub_block_out_2(hub_block_out_2_6_signal),
    .hub_block_out_3(hub_block_out_3_6_signal),
    .hub_block_sh_sel(window_block_hub_sel[31:28]),
    .hub_block_dir_sel(window_block_hub_sel[34:33]),
    .hub_block_inv_sel(window_block_hub_sel[32]));

  hub_block hub_block_7_component(
    .hub_block_in(input_reg_8),
    .hub_block_out_1(hub_block_out_1_7_signal),
    .hub_block_out_2(hub_block_out_2_7_signal),
    .hub_block_out_3(hub_block_out_3_7_signal),
    .hub_block_sh_sel(window_block_hub_sel[38:35]),
    .hub_block_dir_sel(window_block_hub_sel[41:40]),
    .hub_block_inv_sel(window_block_hub_sel[39]));

  hub_block hub_block_8_component(
    .hub_block_in(input_reg_9),
    .hub_block_out_1(hub_block_out_1_8_signal),
    .hub_block_out_2(hub_block_out_2_8_signal),
    .hub_block_out_3(hub_block_out_3_8_signal),
    .hub_block_sh_sel(window_block_hub_sel[45:42]),
    .hub_block_dir_sel(window_block_hub_sel[48:47]),
    .hub_block_inv_sel(window_block_hub_sel[46]));

  hub_block hub_block_10_component(
    .hub_block_in(input_reg_11),
    .hub_block_out_1(hub_block_out_1_10_signal),
    .hub_block_out_2(hub_block_out_2_10_signal),
    .hub_block_out_3(hub_block_out_3_10_signal),
    .hub_block_sh_sel(window_block_hub_sel[52:49]),
    .hub_block_dir_sel(window_block_hub_sel[55:54]),
    .hub_block_inv_sel(window_block_hub_sel[53]));

  hub_block hub_block_11_component(
    .hub_block_in(input_reg_12),
    .hub_block_out_1(hub_block_out_1_11_signal),
    .hub_block_out_2(hub_block_out_2_11_signal),
    .hub_block_out_3(hub_block_out_3_11_signal),
    .hub_block_sh_sel(window_block_hub_sel[59:56]),
    .hub_block_dir_sel(window_block_hub_sel[62:61]),
    .hub_block_inv_sel(window_block_hub_sel[60]));

  hub_block hub_block_12_component(
    .hub_block_in(input_reg_13),
    .hub_block_out_1(hub_block_out_1_12_signal),
    .hub_block_out_2(hub_block_out_2_12_signal),
    .hub_block_out_3(hub_block_out_3_12_signal),
    .hub_block_sh_sel(window_block_hub_sel[66:63]),
    .hub_block_dir_sel(window_block_hub_sel[69:68]),
    .hub_block_inv_sel(window_block_hub_sel[67]));

  hub_block hub_block_13_component(
    .hub_block_in(input_reg_14),
    .hub_block_out_1(hub_block_out_1_13_signal),
    .hub_block_out_2(hub_block_out_2_13_signal),
    .hub_block_out_3(hub_block_out_3_13_signal),
    .hub_block_sh_sel(window_block_hub_sel[73:70]),
    .hub_block_dir_sel(window_block_hub_sel[76:75]),
    .hub_block_inv_sel(window_block_hub_sel[74]));

  hub_block hub_block_14_component(
    .hub_block_in(input_reg_15),
    .hub_block_out_1(hub_block_out_1_14_signal),
    .hub_block_out_2(hub_block_out_2_14_signal),
    .hub_block_out_3(hub_block_out_3_14_signal),
    .hub_block_sh_sel(window_block_hub_sel[80:77]),
    .hub_block_dir_sel(window_block_hub_sel[83:82]),
    .hub_block_inv_sel(window_block_hub_sel[81]));

  hub_block hub_block_15_component(
    .hub_block_in(input_reg_16),
    .hub_block_out_1(hub_block_out_1_15_signal),
    .hub_block_out_2(hub_block_out_2_15_signal),
    .hub_block_out_3(hub_block_out_3_15_signal),
    .hub_block_sh_sel(window_block_hub_sel[87:84]),
    .hub_block_dir_sel(window_block_hub_sel[90:89]),
    .hub_block_inv_sel(window_block_hub_sel[88]));

  plus_13_12b_block plus_13_12b_block_1_component(
    .plus_13_input_1(hub_block_out_1_2_signal),
    .plus_13_input_2(hub_block_out_1_3_signal),
    .plus_13_input_3(hub_block_out_1_4_signal),
    .plus_13_input_4(hub_block_out_1_5_signal),
    .plus_13_input_5(hub_block_out_1_6_signal),
    .plus_13_input_6(hub_block_out_1_7_signal),
    .plus_13_input_7(hub_block_out_1_8_signal),
    .plus_13_input_8(hub_block_out_1_10_signal),
    .plus_13_input_9(hub_block_out_1_11_signal),
    .plus_13_input_10(hub_block_out_1_12_signal),
    .plus_13_input_11(hub_block_out_1_13_signal),
    .plus_13_input_12(hub_block_out_1_14_signal),
    .plus_13_input_13(hub_block_out_1_15_signal),
    .plus_13_output(plus_reg_1),
    .plus_13_satur(1'b1));

  plus_13_12b_block plus_13_12b_block_2_component(
    .plus_13_input_1(hub_block_out_2_2_signal),
    .plus_13_input_2(hub_block_out_2_3_signal),
    .plus_13_input_3(hub_block_out_2_4_signal),
    .plus_13_input_4(hub_block_out_2_5_signal),
    .plus_13_input_5(hub_block_out_2_6_signal),
    .plus_13_input_6(hub_block_out_2_7_signal),
    .plus_13_input_7(hub_block_out_2_8_signal),
    .plus_13_input_8(hub_block_out_2_10_signal),
    .plus_13_input_9(hub_block_out_2_11_signal),
    .plus_13_input_10(hub_block_out_2_12_signal),
    .plus_13_input_11(hub_block_out_2_13_signal),
    .plus_13_input_12(hub_block_out_2_14_signal),
    .plus_13_input_13(hub_block_out_2_15_signal),
    .plus_13_output(plus_reg_9),
    .plus_13_satur(1'b1));

  plus_13_12b_block plus_13_12b_block_3_component(
    .plus_13_input_1(hub_block_out_3_2_signal),
    .plus_13_input_2(hub_block_out_3_3_signal),
    .plus_13_input_3(hub_block_out_3_4_signal),
    .plus_13_input_4(hub_block_out_3_5_signal),
    .plus_13_input_5(hub_block_out_3_6_signal),
    .plus_13_input_6(hub_block_out_3_7_signal),
    .plus_13_input_7(hub_block_out_3_8_signal),
    .plus_13_input_8(hub_block_out_3_10_signal),
    .plus_13_input_9(hub_block_out_3_11_signal),
    .plus_13_input_10(hub_block_out_3_12_signal),
    .plus_13_input_11(hub_block_out_3_13_signal),
    .plus_13_input_12(hub_block_out_3_14_signal),
    .plus_13_input_13(hub_block_out_3_15_signal),
    .plus_13_output(plus_reg_16),
    .plus_13_satur(1'b1));

  assign push_reg_1 = window_block_step;
  assign push_reg_2 = window_block_step;
  assign push_reg_3 = window_block_step;
  assign push_reg_4 = window_block_step;
  assign push_reg_5 = window_block_step;
  assign push_reg_6 = window_block_step;
  assign push_reg_7 = window_block_step;
  assign push_reg_8 = window_block_step;
  assign push_reg_9 = window_block_step;
  assign push_reg_10 = window_block_step;
  assign push_reg_11 = window_block_step;
  assign push_reg_12 = window_block_step;
  assign push_reg_13 = window_block_step;
  assign push_reg_14 = window_block_step;
  assign push_reg_15 = window_block_step;
  assign push_reg_16 = window_block_step;
  assign active_sum_1 = (window_block_hub_sel[6:5] == 2'b01 || window_block_hub_sel[13:12] == 2'b01 || window_block_hub_sel[20:19] == 2'b01 || window_block_hub_sel[27:26] == 2'b01 || window_block_hub_sel[34:33] == 2'b01 || window_block_hub_sel[41:40] == 2'b01 || window_block_hub_sel[48:47] == 2'b01 || window_block_hub_sel[55:54] == 2'b01 || window_block_hub_sel[62:61] == 2'b01 || window_block_hub_sel[69:68] == 2'b01 || window_block_hub_sel[76:75] == 2'b01 || window_block_hub_sel[83:82] == 2'b01 || window_block_hub_sel[90:89] == 2'b01) ? 1'b1 : 1'b0;
  assign active_sum_9 = (window_block_hub_sel[6:5] == 2'b10 || window_block_hub_sel[13:12] == 2'b10 || window_block_hub_sel[20:19] == 2'b10 || window_block_hub_sel[27:26] == 2'b10 || window_block_hub_sel[34:33] == 2'b10 || window_block_hub_sel[41:40] == 2'b10 || window_block_hub_sel[48:47] == 2'b10 || window_block_hub_sel[55:54] == 2'b10 || window_block_hub_sel[62:61] == 2'b10 || window_block_hub_sel[69:68] == 2'b10 || window_block_hub_sel[76:75] == 2'b10 || window_block_hub_sel[83:82] == 2'b10 || window_block_hub_sel[90:89] == 2'b10) ? 1'b1 : 1'b0;
  assign active_sum_16 = (window_block_hub_sel[6:5] == 2'b11 || window_block_hub_sel[13:12] == 2'b11 || window_block_hub_sel[20:19] == 2'b11 || window_block_hub_sel[27:26] == 2'b11 || window_block_hub_sel[34:33] == 2'b11 || window_block_hub_sel[41:40] == 2'b11 || window_block_hub_sel[48:47] == 2'b11 || window_block_hub_sel[55:54] == 2'b11 || window_block_hub_sel[62:61] == 2'b11 || window_block_hub_sel[69:68] == 2'b11 || window_block_hub_sel[76:75] == 2'b11 || window_block_hub_sel[83:82] == 2'b11 || window_block_hub_sel[90:89] == 2'b11) ? 1'b1 : 1'b0;
  always @(posedge window_block_clk, posedge window_block_reset) begin
    if(window_block_reset == 1'b1) begin
      step_dly_1 <= 1'b0;
    end else begin
      step_dly_1 <= window_block_step;
    end
  end

  assign step_pulse_dly = step_dly_1;
  assign plus_sig_reg_1 = active_sum_1;
  assign plus_sig_reg_9 = active_sum_9;
  assign plus_sig_reg_16 = active_sum_16;

endmodule
