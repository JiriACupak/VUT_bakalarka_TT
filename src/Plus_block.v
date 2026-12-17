// File Plus_block.vhd translated with vhd2vl 3.0 VHDL to Verilog RTL translator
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

module plus_12_change_block(
input wire [11:0] plus_12_block_in,
output reg [11:0] plus_12_block_out,
input wire [7:0] plus_12_block_in_1
);




parameter max_val = 2047;
parameter min_val = -13'd2048;

  always @(plus_12_block_in, plus_12_block_in_1) begin : P1
    reg [12:0] v_in_a;
    reg [12:0] v_in_b;
    reg [12:0] v_sum13;

    v_in_a = plus_12_block_in;
    v_in_b = {plus_12_block_in_1,4'b0000};
    v_sum13 = v_in_a + v_in_b;
    if(v_sum13 > max_val) begin
      plus_12_block_out <= 12'b011111111111;
    end
    else if(v_sum13 < min_val) begin
      plus_12_block_out <= 12'b100000000000;
    end
    else begin
      plus_12_block_out <= v_sum13[11:0];
    end
  end


endmodule
