// File Hub_block.vhd translated with vhd2vl 3.0 VHDL to Verilog RTL translator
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

module hub_block(
input wire [11:0] hub_block_in,
output wire [11:0] hub_block_out_1,
output wire [11:0] hub_block_out_2,
output wire [11:0] hub_block_out_3,
input wire [3:0] hub_block_sh_sel,
input wire [1:0] hub_block_dir_sel,
input wire hub_block_inv_sel
);




wire [11:0] shift_block_out_signal;
wire [11:0] invert_block_out_signal;

  shift_block shift_block_component(
    .shift_12_block_in(hub_block_in),
    .shift_12_block_out(shift_block_out_signal),
    .shift_3_block_sel(hub_block_sh_sel[3:0]));

  invert_12_block invert_12_block_component(
    .invert_12_block_in(shift_block_out_signal),
    .invert_12_block_out(invert_block_out_signal),
    .invert_12_block_en(hub_block_inv_sel));

  demultiplexor_12_3_block demultiplexor_12_3_block_component(
    .demultiplexor_12_3_block_in(invert_block_out_signal),
    .demultiplexor_12_3_block_out_2(hub_block_out_2),
    .demultiplexor_12_3_block_out_1(hub_block_out_1),
    .demultiplexor_12_3_block_out_3(hub_block_out_3),
    .demultiplexor_12_3_block_sel(hub_block_dir_sel));


endmodule
