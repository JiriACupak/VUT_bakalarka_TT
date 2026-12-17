// File Window_reg_3_block.vhd translated with vhd2vl 3.0 VHDL to Verilog RTL translator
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

module window_reg_3_block(
input wire window_reg_3_push,
input wire window_reg_3_plus,
input wire window_reg_3_reset,
input wire [11:0] window_reg_3_input,
input wire [11:0] window_reg_3_input_plus,
output wire [11:0] window_reg_3_output
);




reg [11:0] reg_data;
wire [11:0] next_data;
wire combined_clk;

  assign combined_clk = window_reg_3_push | window_reg_3_plus;
  assign next_data = (window_reg_3_plus == 1'b1) ? (window_reg_3_input) + (window_reg_3_input_plus) : window_reg_3_input;
  always @(negedge window_reg_3_push, negedge window_reg_3_reset) begin
    if(window_reg_3_reset == 1'b1) begin
      reg_data <= {12{1'b0}};
    end else begin
      reg_data <= next_data;
    end
  end

  assign window_reg_3_output = reg_data;

endmodule
