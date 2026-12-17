// File Change_block.vhd translated with vhd2vl 3.0 VHDL to Verilog RTL translator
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

module change_block(
output wire [11:0] change_block_out,
input wire [11:0] change_block_in,
input wire [20:0] change_block_sel,
input wire change_block_clk
);




wire [11:0] invert_12_block_in_signal;
wire [11:0] invert_12_block_out_signal;
wire invert_12_block_en_signal;
wire [11:0] plus_12_block_in_signal;
wire [11:0] plus_12_block_out_signal;
wire [7:0] plus_12_block_in_1_signal;
wire [11:0] shift_12_block_in_signal;
wire [11:0] shift_12_block_out_signal;
wire [3:0] shift_3_block_sel_signal;
wire [11:0] demultiplexor_12_3_block_in_signal_1;
wire [11:0] demultiplexor_12_3_block_out_2_signal_1;
wire [11:0] demultiplexor_12_3_block_out_1_signal_1;
wire [11:0] demultiplexor_12_3_block_out_3_signal_1;
wire [1:0] demultiplexor_12_3_block_sel_signal_1;
wire [11:0] demultiplexor_12_3_block_in_signal_2;
wire [11:0] demultiplexor_12_3_block_out_2_signal_2;
wire [11:0] demultiplexor_12_3_block_out_1_signal_2;
wire [11:0] demultiplexor_12_3_block_out_3_signal_2;
wire [1:0] demultiplexor_12_3_block_sel_signal_2;
wire [11:0] demultiplexor_12_3_block_in_signal_3;
wire [11:0] demultiplexor_12_3_block_out_2_signal_3;
wire [11:0] demultiplexor_12_3_block_out_1_signal_3;
wire [11:0] demultiplexor_12_3_block_out_3_signal_3;
wire [1:0] demultiplexor_12_3_block_sel_signal_3;
wire [11:0] demultiplexor_12_3_block_in_signal_4;
wire [11:0] demultiplexor_12_3_block_out_2_signal_4;
wire [11:0] demultiplexor_12_3_block_out_1_signal_4;
wire [11:0] demultiplexor_12_3_block_out_3_signal_4;
wire [1:0] demultiplexor_12_3_block_sel_signal_4;
wire [11:0] multiplexor_12_3_block_in_1_signal_1;
wire [11:0] multiplexor_12_3_block_in_2_signal_1;
wire [11:0] multiplexor_12_3_block_in_3_signal_1;
wire [11:0] multiplexor_12_3_block_out_signal_1;
wire [1:0] multiplexor_12_3_block_sel_signal_1;
wire [11:0] multiplexor_12_3_block_in_1_signal_2;
wire [11:0] multiplexor_12_3_block_in_2_signal_2;
wire [11:0] multiplexor_12_3_block_in_3_signal_2;
wire [11:0] multiplexor_12_3_block_out_signal_2;
wire [1:0] multiplexor_12_3_block_sel_signal_2;
wire [11:0] multiplexor_12_3_block_in_1_signal_3;
wire [11:0] multiplexor_12_3_block_in_2_signal_3;
wire [11:0] multiplexor_12_3_block_in_3_signal_3;
wire [11:0] multiplexor_12_3_block_out_signal_3;
wire [1:0] multiplexor_12_3_block_sel_signal_3;
wire [11:0] multiplexor_12_3_block_in_1_signal_4;
wire [11:0] multiplexor_12_3_block_in_2_signal_4;
wire [11:0] multiplexor_12_3_block_in_3_signal_4;
wire [11:0] multiplexor_12_3_block_out_signal_4;
wire [1:0] multiplexor_12_3_block_sel_signal_4;
wire [11:0] flip_flop_12_input_inv_signal;
wire [11:0] flip_flop_12_output_inv_signal;
wire [11:0] flip_flop_12_input_plus_signal;
wire [11:0] flip_flop_12_output_plus_signal;
wire [11:0] flip_flop_12_input_sht_signal;
wire [11:0] flip_flop_12_output_sht_signal;
wire flip_flop_12_clk_signal;
wire [1:0] sel_satur;

  invert_12_block invert_12_block_component(
    .invert_12_block_in(invert_12_block_in_signal),
    .invert_12_block_out(invert_12_block_out_signal),
    .invert_12_block_en(invert_12_block_en_signal));

  plus_12_change_block plus_12_block_component(
    .plus_12_block_in(plus_12_block_in_signal),
    .plus_12_block_out(plus_12_block_out_signal),
    .plus_12_block_in_1(plus_12_block_in_1_signal));

  shift_block shift_block_component(
    .shift_12_block_in(shift_12_block_in_signal),
    .shift_12_block_out(shift_12_block_out_signal),
    .shift_3_block_sel(shift_3_block_sel_signal));

  multiplexor_12_3_block multiplexor_12_3_block_component_1(
    .multiplexor_12_3_block_in_1(multiplexor_12_3_block_in_1_signal_1),
    .multiplexor_12_3_block_in_2(multiplexor_12_3_block_in_2_signal_1),
    .multiplexor_12_3_block_in_3(multiplexor_12_3_block_in_3_signal_1),
    .multiplexor_12_3_block_out(multiplexor_12_3_block_out_signal_1),
    .multiplexor_12_3_block_sel(multiplexor_12_3_block_sel_signal_1));

  multiplexor_12_3_block multiplexor_12_3_block_component_2(
    .multiplexor_12_3_block_in_1(multiplexor_12_3_block_in_1_signal_2),
    .multiplexor_12_3_block_in_2(multiplexor_12_3_block_in_2_signal_2),
    .multiplexor_12_3_block_in_3(multiplexor_12_3_block_in_3_signal_2),
    .multiplexor_12_3_block_out(multiplexor_12_3_block_out_signal_2),
    .multiplexor_12_3_block_sel(multiplexor_12_3_block_sel_signal_2));

  multiplexor_12_3_block multiplexor_12_3_block_component_3(
    .multiplexor_12_3_block_in_1(multiplexor_12_3_block_in_1_signal_3),
    .multiplexor_12_3_block_in_2(multiplexor_12_3_block_in_2_signal_3),
    .multiplexor_12_3_block_in_3(multiplexor_12_3_block_in_3_signal_3),
    .multiplexor_12_3_block_out(multiplexor_12_3_block_out_signal_3),
    .multiplexor_12_3_block_sel(multiplexor_12_3_block_sel_signal_3));

  multiplexor_12_3_block multiplexor_12_3_block_component_4(
    .multiplexor_12_3_block_in_1(multiplexor_12_3_block_in_1_signal_4),
    .multiplexor_12_3_block_in_2(multiplexor_12_3_block_in_2_signal_4),
    .multiplexor_12_3_block_in_3(multiplexor_12_3_block_in_3_signal_4),
    .multiplexor_12_3_block_out(multiplexor_12_3_block_out_signal_4),
    .multiplexor_12_3_block_sel(multiplexor_12_3_block_sel_signal_4));

  flip_flop_12_block flip_flop_12_block_component_plus(
    .flip_flop_12_input(flip_flop_12_input_plus_signal),
    .flip_flop_12_output(flip_flop_12_output_plus_signal),
    .flip_flop_12_clk(flip_flop_12_clk_signal));

  flip_flop_12_block flip_flop_12_block_component_sht(
    .flip_flop_12_input(flip_flop_12_input_sht_signal),
    .flip_flop_12_output(flip_flop_12_output_sht_signal),
    .flip_flop_12_clk(flip_flop_12_clk_signal));

  flip_flop_12_block flip_flop_12_block_component_inv(
    .flip_flop_12_input(flip_flop_12_input_inv_signal),
    .flip_flop_12_output(flip_flop_12_output_inv_signal),
    .flip_flop_12_clk(flip_flop_12_clk_signal));

  assign multiplexor_12_3_block_in_3_signal_1 = demultiplexor_12_3_block_out_1_signal_1;
  assign multiplexor_12_3_block_in_2_signal_2 = demultiplexor_12_3_block_out_2_signal_1;
  assign multiplexor_12_3_block_in_2_signal_3 = demultiplexor_12_3_block_out_3_signal_1;
  assign multiplexor_12_3_block_in_1_signal_1 = demultiplexor_12_3_block_out_1_signal_4;
  assign multiplexor_12_3_block_in_2_signal_1 = demultiplexor_12_3_block_out_1_signal_3;
  assign flip_flop_12_input_inv_signal = multiplexor_12_3_block_out_signal_1;
  assign multiplexor_12_3_block_sel_signal_1 = change_block_sel[1:0];
  assign invert_12_block_in_signal = flip_flop_12_output_inv_signal;
  assign multiplexor_12_3_block_in_1_signal_2 = demultiplexor_12_3_block_out_3_signal_2;
  assign multiplexor_12_3_block_in_3_signal_2 = demultiplexor_12_3_block_out_2_signal_4;
  assign flip_flop_12_input_plus_signal = multiplexor_12_3_block_out_signal_2;
  assign multiplexor_12_3_block_sel_signal_2 = change_block_sel[3:2];
  assign plus_12_block_in_signal = flip_flop_12_output_plus_signal;
  assign multiplexor_12_3_block_in_1_signal_3 = demultiplexor_12_3_block_out_2_signal_2;
  assign multiplexor_12_3_block_in_3_signal_3 = demultiplexor_12_3_block_out_3_signal_3;
  assign flip_flop_12_input_sht_signal = multiplexor_12_3_block_out_signal_3;
  assign multiplexor_12_3_block_sel_signal_3 = change_block_sel[5:4];
  assign shift_12_block_in_signal = flip_flop_12_output_sht_signal;
  assign multiplexor_12_3_block_in_1_signal_4 = demultiplexor_12_3_block_out_1_signal_2;
  assign multiplexor_12_3_block_in_2_signal_4 = demultiplexor_12_3_block_out_2_signal_3;
  assign multiplexor_12_3_block_in_3_signal_4 = demultiplexor_12_3_block_out_3_signal_4;
  assign change_block_out = multiplexor_12_3_block_out_signal_4;
  assign multiplexor_12_3_block_sel_signal_4 = change_block_sel[7:6];
  assign invert_12_block_en_signal = change_block_sel[8];
  assign plus_12_block_in_1_signal = change_block_sel[16:9];
  assign shift_3_block_sel_signal = change_block_sel[20:17];
  assign demultiplexor_12_3_block_out_1_signal_1 = change_block_in;
  assign demultiplexor_12_3_block_out_2_signal_1 = change_block_in;
  assign demultiplexor_12_3_block_out_3_signal_1 = change_block_in;
  assign demultiplexor_12_3_block_out_1_signal_2 = invert_12_block_out_signal;
  assign demultiplexor_12_3_block_out_2_signal_2 = invert_12_block_out_signal;
  assign demultiplexor_12_3_block_out_3_signal_2 = invert_12_block_out_signal;
  assign demultiplexor_12_3_block_out_1_signal_3 = plus_12_block_out_signal;
  assign demultiplexor_12_3_block_out_2_signal_3 = plus_12_block_out_signal;
  assign demultiplexor_12_3_block_out_3_signal_3 = plus_12_block_out_signal;
  assign demultiplexor_12_3_block_out_1_signal_4 = shift_12_block_out_signal;
  assign demultiplexor_12_3_block_out_2_signal_4 = shift_12_block_out_signal;
  assign demultiplexor_12_3_block_out_3_signal_4 = shift_12_block_out_signal;
  assign flip_flop_12_clk_signal = change_block_clk;

endmodule
