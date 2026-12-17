// File From_window_register_plc_block.vhd translated with vhd2vl 3.0 VHDL to Verilog RTL translator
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

module from_window_register_plc_block(
input wire from_window_register_plc_block_rst,
input wire from_window_register_plc_block_clk,
input wire [3:0] from_window_register_plc_block_sel,
input wire [1:0] from_window_register_plc_block_in,
output wire [25:0] from_window_register_plc_block_out
);




wire demultiplexor_from_register_block_out_1_signal;
wire demultiplexor_from_register_block_out_2_signal;
wire demultiplexor_from_register_block_out_3_signal;
wire demultiplexor_from_register_block_out_4_signal;
wire demultiplexor_from_register_block_out_5_signal;
wire demultiplexor_from_register_block_out_6_signal;
wire demultiplexor_from_register_block_out_7_signal;
wire demultiplexor_from_register_block_out_8_signal;
wire demultiplexor_from_register_block_out_9_signal;
wire demultiplexor_from_register_block_out_10_signal;
wire demultiplexor_from_register_block_out_11_signal;
wire demultiplexor_from_register_block_out_12_signal;
wire demultiplexor_from_register_block_out_13_signal;

  demultiplexor_from_register_block demultiplexor_from_register_block_component(
    .demultiplexor_from_register_block_out_2(demultiplexor_from_register_block_out_2_signal),
    .demultiplexor_from_register_block_out_1(demultiplexor_from_register_block_out_1_signal),
    .demultiplexor_from_register_block_out_3(demultiplexor_from_register_block_out_3_signal),
    .demultiplexor_from_register_block_out_4(demultiplexor_from_register_block_out_4_signal),
    .demultiplexor_from_register_block_out_5(demultiplexor_from_register_block_out_5_signal),
    .demultiplexor_from_register_block_out_6(demultiplexor_from_register_block_out_6_signal),
    .demultiplexor_from_register_block_out_7(demultiplexor_from_register_block_out_7_signal),
    .demultiplexor_from_register_block_out_8(demultiplexor_from_register_block_out_8_signal),
    .demultiplexor_from_register_block_out_9(demultiplexor_from_register_block_out_9_signal),
    .demultiplexor_from_register_block_out_10(demultiplexor_from_register_block_out_10_signal),
    .demultiplexor_from_register_block_out_11(demultiplexor_from_register_block_out_11_signal),
    .demultiplexor_from_register_block_out_12(demultiplexor_from_register_block_out_12_signal),
    .demultiplexor_from_register_block_out_13(demultiplexor_from_register_block_out_13_signal),
    .demultiplexor_from_register_block_sel(from_window_register_plc_block_sel));

  register_2_block register_2_block_1_component(
    .clk(from_window_register_plc_block_clk),
    .rst(from_window_register_plc_block_rst),
    .en(demultiplexor_from_register_block_out_1_signal),
    .d_in(from_window_register_plc_block_in),
    .d_out(from_window_register_plc_block_out[1:0]));

  register_2_block register_2_block_2_component(
    .clk(from_window_register_plc_block_clk),
    .rst(from_window_register_plc_block_rst),
    .en(demultiplexor_from_register_block_out_2_signal),
    .d_in(from_window_register_plc_block_in),
    .d_out(from_window_register_plc_block_out[3:2]));

  register_2_block register_2_block_3_component(
    .clk(from_window_register_plc_block_clk),
    .rst(from_window_register_plc_block_rst),
    .en(demultiplexor_from_register_block_out_3_signal),
    .d_in(from_window_register_plc_block_in),
    .d_out(from_window_register_plc_block_out[5:4]));

  register_2_block register_2_block_4_component(
    .clk(from_window_register_plc_block_clk),
    .rst(from_window_register_plc_block_rst),
    .en(demultiplexor_from_register_block_out_4_signal),
    .d_in(from_window_register_plc_block_in),
    .d_out(from_window_register_plc_block_out[7:6]));

  register_2_block register_2_block_5_component(
    .clk(from_window_register_plc_block_clk),
    .rst(from_window_register_plc_block_rst),
    .en(demultiplexor_from_register_block_out_5_signal),
    .d_in(from_window_register_plc_block_in),
    .d_out(from_window_register_plc_block_out[9:8]));

  register_2_block register_2_block_6_component(
    .clk(from_window_register_plc_block_clk),
    .rst(from_window_register_plc_block_rst),
    .en(demultiplexor_from_register_block_out_6_signal),
    .d_in(from_window_register_plc_block_in),
    .d_out(from_window_register_plc_block_out[11:10]));

  register_2_block register_2_block_7_component(
    .clk(from_window_register_plc_block_clk),
    .rst(from_window_register_plc_block_rst),
    .en(demultiplexor_from_register_block_out_7_signal),
    .d_in(from_window_register_plc_block_in),
    .d_out(from_window_register_plc_block_out[13:12]));

  register_2_block register_2_block_8_component(
    .clk(from_window_register_plc_block_clk),
    .rst(from_window_register_plc_block_rst),
    .en(demultiplexor_from_register_block_out_8_signal),
    .d_in(from_window_register_plc_block_in),
    .d_out(from_window_register_plc_block_out[15:14]));

  register_2_block register_2_block_9_component(
    .clk(from_window_register_plc_block_clk),
    .rst(from_window_register_plc_block_rst),
    .en(demultiplexor_from_register_block_out_9_signal),
    .d_in(from_window_register_plc_block_in),
    .d_out(from_window_register_plc_block_out[17:16]));

  register_2_block register_2_block_10_component(
    .clk(from_window_register_plc_block_clk),
    .rst(from_window_register_plc_block_rst),
    .en(demultiplexor_from_register_block_out_10_signal),
    .d_in(from_window_register_plc_block_in),
    .d_out(from_window_register_plc_block_out[19:18]));

  register_2_block register_2_block_11_component(
    .clk(from_window_register_plc_block_clk),
    .rst(from_window_register_plc_block_rst),
    .en(demultiplexor_from_register_block_out_11_signal),
    .d_in(from_window_register_plc_block_in),
    .d_out(from_window_register_plc_block_out[21:20]));

  register_2_block register_2_block_12_component(
    .clk(from_window_register_plc_block_clk),
    .rst(from_window_register_plc_block_rst),
    .en(demultiplexor_from_register_block_out_12_signal),
    .d_in(from_window_register_plc_block_in),
    .d_out(from_window_register_plc_block_out[23:22]));

  register_2_block register_2_block_13_component(
    .clk(from_window_register_plc_block_clk),
    .rst(from_window_register_plc_block_rst),
    .en(demultiplexor_from_register_block_out_13_signal),
    .d_in(from_window_register_plc_block_in),
    .d_out(from_window_register_plc_block_out[25:24]));


endmodule
