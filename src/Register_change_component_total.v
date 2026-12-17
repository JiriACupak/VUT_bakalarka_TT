// File Register_change_component_total.vhd translated with vhd2vl 3.0 VHDL to Verilog RTL translator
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

module register_change_component_total(
input wire register_change_component_total_clk,
input wire register_change_component_total_rst,
input wire [5:0] register_change_component_total_en,
input wire [20:0] register_change_component_total_d_in,
output wire [20:0] register_change_component_total_d_out
);





  register_8_block register_chance_plus_component(
    .clk(register_change_component_total_clk),
    .rst(register_change_component_total_rst),
    .en(register_change_component_total_en[0]),
    .d_in(register_change_component_total_d_in[7:0]),
    .d_out(register_change_component_total_d_out[7:0]));

  register_1_block register_change_inv_block(
    .clk(register_change_component_total_clk),
    .rst(register_change_component_total_rst),
    .en(register_change_component_total_en[3]),
    .d_in(register_change_component_total_d_in[8]),
    .d_out(register_change_component_total_d_out[8]));

  register_8_block register_change_order_block(
    .clk(register_change_component_total_clk),
    .rst(register_change_component_total_rst),
    .en(register_change_component_total_en[4]),
    .d_in(register_change_component_total_d_in[16:9]),
    .d_out(register_change_component_total_d_out[16:9]));

  register_4_block register_chance_mld_component(
    .clk(register_change_component_total_clk),
    .rst(register_change_component_total_rst),
    .en(register_change_component_total_en[5]),
    .d_in(register_change_component_total_d_in[20:17]),
    .d_out(register_change_component_total_d_out[20:17]));


endmodule
