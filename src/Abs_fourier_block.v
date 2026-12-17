// File Abs_fourier_block.vhd translated with vhd2vl 3.0 VHDL to Verilog RTL translator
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

module abs_fourier_block(
input wire [16:0] abs_fourier_re,
input wire [16:0] abs_fourier_im,
output wire [17:0] abs_fourier_abs
);




wire [16:0] abs_re; wire [16:0] abs_im;
wire [16:0] max_v; wire [16:0] min_v;
wire [16:0] min_3_8;

  assign abs_re = ( ( $signed(abs_fourier_re) < 0 ) ? -$signed(abs_fourier_re) : abs_fourier_re );
  assign abs_im = ( ( $signed(abs_fourier_im) < 0 ) ? -$signed(abs_fourier_im) : abs_fourier_im );
  assign max_v = abs_re >= abs_im ? abs_re : abs_im;
  assign min_v = abs_re >= abs_im ? abs_im : abs_re;
  assign min_3_8 = ({2'b00,min_v[16:2]}) + ({3'b000,min_v[16:3]});
  assign abs_fourier_abs = ({1'b0,max_v}) + ({1'b0,min_3_8});

endmodule
