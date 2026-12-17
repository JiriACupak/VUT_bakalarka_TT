// File Delay_register_12.vhd translated with vhd2vl 3.0 VHDL to Verilog RTL translator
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

module delay_register_12_block(
input wire delay_register_12_block_step,
input wire delay_register_12_block_en,
input wire delay_register_12_block_reset,
input wire [7:0] delay_register_12_block_in,
output reg [7:0] delay_register_12_block_out
);





  always @(posedge delay_register_12_block_step, posedge delay_register_12_block_reset) begin
    if(delay_register_12_block_reset == 1'b1) begin
      delay_register_12_block_out <= {8{1'b0}};
    end else begin
      if(delay_register_12_block_en == 1'b1) begin
        delay_register_12_block_out <= delay_register_12_block_in;
      end
    end
  end


endmodule
