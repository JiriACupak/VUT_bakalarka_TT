// File Shift_block.vhd translated with vhd2vl 3.0 VHDL to Verilog RTL translator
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

module shift_block(
input wire [11:0] shift_12_block_in,
output wire [11:0] shift_12_block_out,
input wire [3:0] shift_3_block_sel
);




wire [11:0] s_data_in;
wire [31:0] shift_amt;
wire [19:0] s_left_base;
wire [19:0] s_left_extended;
reg [11:0] s_out_left;
(* keep *) wire [11:0] s_out_right;
parameter max_val = 2047;
parameter min_val = -12'd2048;

  assign s_data_in = shift_12_block_in;
  assign shift_amt = $unsigned(shift_3_block_sel[2:0]);
  assign s_left_base = {s_data_in,1'b0};
  assign s_left_extended = s_left_base << shift_amt;
  always @(s_left_extended) begin
    if((s_left_extended[19:11] != 9'b000000000) && (s_left_extended[19:11] != 9'b111111111)) begin
      if(s_left_extended[19] == 1'b0) begin
        s_out_left <= max_val;
      end
      else begin
        s_out_left <= min_val;
      end
    end
    else begin
      s_out_left <= s_left_extended[11:0];
    end
  end

  assign s_out_right = s_data_in >> shift_amt;
  assign shift_12_block_out = shift_3_block_sel[3] == 1'b1 ? s_out_left : s_out_right;

endmodule
