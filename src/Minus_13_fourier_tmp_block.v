// File Minus_13_fourier_tmp_block.vhd translated with vhd2vl 3.0 VHDL to Verilog RTL translator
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

module minus_13_fourier_tmp_block(
input wire [14:0] minus_13_fourier_tmp_input_1,
input wire [14:0] minus_13_fourier_tmp_input_2,
output wire [14:0] minus_13_fourier_tmp_output
);




wire [14:0] input_1;
wire [14:0] input_2;
  wire [14:0] output_1;

  assign input_1 = minus_13_fourier_tmp_input_1;
  assign input_2 = minus_13_fourier_tmp_input_2;
  assign output_1 = input_1 - input_2;
  assign minus_13_fourier_tmp_output = output_1;

endmodule
