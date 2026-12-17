// File difference_block.vhd translated with vhd2vl 3.0 VHDL to Verilog RTL translator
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

module difference_block(
input wire [11:0] difference_block_in,
output wire [11:0] difference_block_out,
input wire difference_block_step,
input wire difference_block_reset,
input wire difference_block_sel,
input wire clk
);




reg [11:0] tmp_signal;
wire [11:0] diff12;
reg [11:0] diff_reg;
wire sign_a;
wire sign_b;
wire overflow;

  assign sign_a = difference_block_in[11];
  assign sign_b = tmp_signal[11];
  assign diff12 = (difference_block_in) - tmp_signal;
  assign overflow = (sign_a != sign_b) && (diff12[11] != sign_a) ? 1'b1 : 1'b0;
  always @(posedge clk, posedge difference_block_reset) begin
    if(difference_block_reset == 1'b1) begin
      tmp_signal <= {12{1'b0}};
      diff_reg <= {12{1'b0}};
    end else begin
      if(difference_block_step == 1'b1) begin
        tmp_signal <= difference_block_in;
        if(overflow == 1'b1) begin
          if(sign_a == 1'b0) begin
            diff_reg <= 12'b011111111111;
          end
          else begin
            diff_reg <= 12'b100000000000;
          end
        end
        else begin
          diff_reg <= diff12;
        end
      end
    end
  end

  assign difference_block_out = difference_block_sel == 1'b0 ? difference_block_in : diff_reg;

endmodule
