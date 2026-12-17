module central_control_block (
    input  wire       clk,
    input  wire       ena,
    input  wire       reset,
    input  wire [7:0] central_control_in,

    output reg  [2:0] central_control_reg_in_sel,
    output reg        central_control_reg_in_en,
    output reg  [3:0] central_control_reg_fourier_processing_sel,
    output reg        central_control_reg_fourier_processing_en,
    output reg  [7:0] central_control_delay_num,
    output reg        central_control_delay_en,
    output reg        central_control_reg_change_sel,
    output reg        central_control_reg_change_en,
    output reg  [7:0] central_control_reg_change_plus_sel,
    output reg        central_control_reg_change_plus_en,
    output reg  [3:0] central_control_reg_change_mld_sel,
    output reg        central_control_reg_change_mld_en,
    output reg  [7:0] central_control_reg_change_order_sel,
    output reg        central_control_reg_change_order_en,
    output reg  [3:0] central_control_reg_window_plc_sel,
    output reg  [1:0] central_control_reg_window_plc_en,
    output reg  [1:0] central_control_reg_window_now_sel,
    output reg        central_control_reg_window_now_en,
    output reg  [3:0] central_control_reg_window_from_sel,
    output reg  [4:0] central_control_reg_window_from_en,
    output reg        central_control_reg_difference_sel,
    output reg        central_control_reg_difference_en,
    output reg        central_control_reg_fourier_sel,
    output reg        central_control_reg_fourier_en,
    output reg  [2:0] central_control_reg_smooth_sel,
    output reg        central_control_reg_smooth_en,
    output reg  [1:0] central_control_reg_mul_out_sel,
    output reg        central_control_reg_mul_out_en,
    output reg  [2:0] central_control_reg_out_sel,
    output reg        central_control_reg_out_en,
    output reg        central_control_step
);

    // Definice stavů (ekvivalent VHDL type t_state)
    localparam [2:0] EXEC_STANDART = 3'd0,
                     EXEC_FROM     = 3'd1,
                     EXEC_PLUS     = 3'd2,
                     EXEC_PLC      = 3'd3,
                     EXEC_DLY      = 3'd4;

    reg [2:0] state;
    reg [2:0] next_state;
    reg       from_plus_minus;

    always @(posedge clk or posedge reset) begin
            if (reset) begin
                state           <= EXEC_STANDART;
                from_plus_minus <= 1'b0;
            end else if (!ena) begin
                state           <= EXEC_STANDART;
                from_plus_minus <= 1'b0;
            end else begin
                state <= next_state;
                if ((state == EXEC_STANDART) && (central_control_in[7:4] == 4'b0100)) begin
                    from_plus_minus <= central_control_in[0];
                end
            end
        end

    // Kombinační proces
    always @(*) begin
        next_state = EXEC_STANDART;

        // Výchozí hodnoty ('-' ve VHDL odpovídá 'x' ve Verilogu pro don't care)
        central_control_reg_in_sel                 = 3'bxxx;
        central_control_reg_in_en                  = 1'b0;
        central_control_reg_fourier_processing_sel = 4'bxxxx;
        central_control_reg_fourier_processing_en  = 1'b0;
        central_control_delay_num                  = 8'bxxxxxxxx;
        central_control_delay_en                   = 1'b0;
        central_control_reg_change_sel             = 1'bx;
        central_control_reg_change_en              = 1'b0;
        central_control_reg_change_plus_sel        = 8'bxxxxxxxx;
        central_control_reg_change_plus_en         = 1'b0;
        central_control_reg_change_mld_sel         = 4'bxxxx;
        central_control_reg_change_mld_en          = 1'b0;
        central_control_reg_change_order_sel       = 8'bxxxxxxxx;
        central_control_reg_change_order_en        = 1'b0;
        central_control_reg_window_plc_sel         = 4'bxxxx;
        central_control_reg_window_plc_en          = 2'b00;
        central_control_reg_window_now_sel         = 2'bxx;
        central_control_reg_window_now_en          = 1'b0;
        central_control_reg_window_from_sel        = 4'b1111;
        central_control_reg_window_from_en         = 5'bxxxxx;
        central_control_reg_difference_sel         = 1'bx;
        central_control_reg_difference_en          = 1'b0;
        central_control_reg_fourier_sel            = 1'bx;
        central_control_reg_fourier_en             = 1'b0;
        central_control_reg_smooth_sel             = 3'bxxx;
        central_control_reg_smooth_en              = 1'b0;
        central_control_reg_mul_out_sel            = 2'bxx;
        central_control_reg_mul_out_en             = 1'b0;
        central_control_reg_out_sel                = 3'bxxx;
        central_control_reg_out_en                 = 1'b0;
        central_control_step                       = 1'b0;

        case (state)
            EXEC_STANDART: begin
                case (central_control_in[7:4])
                    4'b0000: begin
                        central_control_reg_mul_out_sel = central_control_in[1:0];
                        central_control_reg_mul_out_en  = 1'b1;
                    end

                    4'b0001: begin
                        central_control_reg_in_en  = 1'b1;
                        central_control_reg_in_sel = central_control_in[2:0];
                    end

                    4'b0010: begin
                        central_control_reg_out_en  = 1'b1;
                        central_control_reg_out_sel = central_control_in[2:0];
                    end

                    4'b0011: begin
                        central_control_reg_change_order_en = 1'b1;
                        case (central_control_in[2:0])
                            3'b000:  central_control_reg_change_order_sel = 8'b10100010;
                            3'b001:  central_control_reg_change_order_sel = 8'b01001010;
                            3'b010:  central_control_reg_change_order_sel = 8'b00011001;
                            3'b011:  central_control_reg_change_order_sel = 8'b01010000;
                            3'b100:  central_control_reg_change_order_sel = 8'b10000101;
                            3'b101:  central_control_reg_change_order_sel = 8'b00100100;
                            default: central_control_reg_change_order_sel = 8'bxxxxxxxx;
                        endcase
                    end

                    4'b0100: begin
                        next_state = EXEC_FROM;
                    end

                    4'b0101: begin
                        next_state = EXEC_PLUS;
                    end

                    4'b0110: begin
                        next_state = EXEC_PLC;
                    end

                    4'b0111: begin
                        next_state = EXEC_DLY;
                    end

                    4'b1000: begin
                        if (central_control_in[3:0] == 4'b0000) begin
                            central_control_reg_fourier_sel = 1'b0;
                            central_control_reg_fourier_en  = 1'b1;
                        end else begin
                            central_control_reg_fourier_sel            = 1'b1;
                            central_control_reg_fourier_en             = 1'b1;
                            central_control_reg_fourier_processing_sel = central_control_in[3:0];
                            central_control_reg_fourier_processing_en  = 1'b1;
                        end
                    end

                    4'b1001: begin
                        central_control_reg_smooth_sel = central_control_in[2:0];
                        central_control_reg_smooth_en  = 1'b1;
                    end

                    4'b1010: begin
                        central_control_reg_difference_sel = central_control_in[0];
                        central_control_reg_difference_en  = 1'b1;
                    end

                    4'b1011: begin
                        central_control_reg_window_now_sel = central_control_in[1:0];
                        central_control_reg_window_now_en  = 1'b1;
                    end

                    4'b1100: begin
                        central_control_reg_change_sel = central_control_in[0];
                        central_control_reg_change_en  = 1'b1;
                    end

                    4'b1110: begin
                        central_control_reg_change_mld_en  = 1'b1;
                        central_control_reg_change_mld_sel = central_control_in[3:0];
                    end

                    4'b1111: begin
                        central_control_step = central_control_in[0];
                    end

                    default: ; // null
                endcase
            end

            EXEC_FROM: begin
                central_control_reg_window_from_en[4]   = from_plus_minus;
                central_control_reg_window_from_en[3:0] = central_control_in[3:0];
                central_control_reg_window_from_sel     = central_control_in[7:4];
            end

            EXEC_PLUS: begin
                central_control_reg_change_plus_en  = 1'b1;
                central_control_reg_change_plus_sel = central_control_in;
            end

            EXEC_PLC: begin
                central_control_reg_window_plc_sel = central_control_in[7:4];
                central_control_reg_window_plc_en  = central_control_in[1:0];
            end

            EXEC_DLY: begin
                central_control_delay_num = central_control_in;
                central_control_delay_en  = 1'b1;
            end

            default: begin
                next_state = EXEC_STANDART;
            end
        endcase
    end

endmodule
