// File Delay_block.vhd translated with vhd2vl 3.0 VHDL to Verilog RTL translator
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

module delay_block(
input wire delay_block_step,
input wire delay_block_reset,
input wire [7:0] delay_block_in,
input wire [7:0] delay_block_num,
input wire delay_block_num_en,
input wire clk,
output wire delay_block_flop,
output wire [7:0] delay_block_out
);




wire [7:0] reg_num_signal;
wire [7:0] reg_step_signal;
wire reset_cmp_signal;
wire reset_flop_signal;

  delay_register_12_block delay_register_12_component(
    .delay_register_12_block_step(delay_block_step),
    .delay_register_12_block_en(reset_flop_signal),
    .delay_register_12_block_reset(delay_block_reset),
    .delay_register_12_block_in(delay_block_in),
    .delay_register_12_block_out(delay_block_out));

  delay_register_num delay_register_num_component(
    .delay_register_num_en(delay_block_num_en),
    .delay_register_num_reset(delay_block_reset),
    .delay_register_num_num(delay_block_num),
    .clk(clk),
    .delay_register_num_out(reg_num_signal));

  delay_register_step_block delay_register_step_component(
    .delay_register_step_block_step(delay_block_step),
    .delay_register_step_block_reset(delay_block_reset),
    .delay_register_step_block_reset_cmp(reset_cmp_signal),
    .delay_register_step_block_out(reg_step_signal));

  comparator_block comparator_component(
    .comparator_block_flop(reset_flop_signal),
    .comparator_block_reset(reset_cmp_signal),
    .comparator_block_reg_num(reg_num_signal),
    .comparator_block_reg_step(reg_step_signal));

  assign delay_block_flop = reset_flop_signal & delay_block_step;

endmodule
