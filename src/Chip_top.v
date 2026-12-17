module tt_um_chip_top (
    input  wire [7:0] ui_in,
    output wire [7:0] uo_out,
    input  wire [7:0] uio_in,
    output wire [7:0] uio_out,
    output wire [7:0] uio_oe,
    input  wire       ena,
    input  wire       clk,
    input  wire       rst_n
);

    wire       rst;
    assign rst = ~rst_n;

    // Interní signály
    wire [7:0]   in_block_in_signal;
    wire [11:0]  in_block_out_signal;
    wire [2:0]   in_block_sel_signal;

    wire [11:0]  out_block_in_signal;
    wire [7:0]   out_block_out_signal;
    wire [2:0]   out_block_sel_signal;

    wire [11:0]  change_block_in_signal;
    wire [11:0]  change_block_out_signal;
    wire [20:0]  change_block_sel_signal;

    wire         out_block_reg_clk_signal;
    wire         out_block_reg_rst_signal;
    wire         out_block_reg_en_signal;
    wire [2:0]   out_block_reg_in_signal;
    wire [2:0]   out_block_reg_out_signal;

    wire         in_block_reg_clk_signal;
    wire         in_block_reg_rst_signal;
    wire         in_block_reg_en_signal;
    wire [2:0]   in_block_reg_in_signal;
    wire [2:0]   in_block_reg_out_signal;

    wire         change_block_reg_clk_signal;
    wire         change_block_reg_rst_signal;
    wire         change_block_reg_en_signal;
    wire         change_block_reg_in_signal;
    wire         change_block_reg_out_signal;
    wire         change_block_clk_signal;

    wire         change_block_reg_order_en_signal;
    wire [7:0]   change_block_reg_order_in_signal;
    wire [7:0]   change_block_reg_order_out_signal;

    wire         delay_block_step_signal;
    wire         delay_block_num_en_signal;
    wire [7:0]   delay_block_num_signal;

    wire [191:0] window_block_output_work_signal;
    wire [90:0]  window_block_hub_sel_signal;
    wire [1:0]   window_block_sel_output_signal;
    wire [11:0]  window_block_data_output_signal;

    wire [161:0] fourier_block_data_output_signal;

    wire [11:0]  smooth_block_data_output_signal;

    wire [1:0]   multiplexor_to_out_component_sel_signal;

    wire         smooth_block_reg_en_signal;
    wire [2:0]   smooth_block_reg_in_signal;
    wire [2:0]   smooth_block_reg_out_signal;

    wire [3:0]   window_block_reg_plc_sel_signal;
    wire [1:0]   window_block_reg_plc_in_signal;

    wire [191:0] smooth_work_signal;
    wire [191:0] fourier_work_signal;

    wire [1:0]   window_block_out_sel_signal;

    wire [11:0]  different_block_out_signal;
    wire         different_block_sel;

    wire         register_difference_block_reg_en_signal;
    wire         register_difference_block_reg_in_signal;

    wire         register_multiplexor_to_out_reg_en_signal;
    wire [1:0]   register_multiplexor_to_out_reg_in_signal;

    wire         register_change_block_satur_mld_component_en_signal;
    wire         register_change_block_satur_mld_component_in_signal;

    wire         register_change_block_satur_plus_component_en_signal;
    wire         register_change_block_satur_plus_component_in_signal;

    wire         register_difference_block_reg_satur_signal;
    wire         register_difference_block_reg_in_satur_signal;
    wire         different_block_satur;

    wire [11:0]  fourier_processing_block_data_output_signal;
    wire [3:0]   fourier_processing_block_sel_signal;

    wire [3:0]   fourier_processing_register_component_in_signal;
    wire         fourier_processing_register_component_en_signal;

    wire         register_fourier_en_in_signal;
    wire         register_fourier_en_en_signal;

    wire         fourier_block_en_signal;

    wire [4:0]   from_window_register_block_in_signal;
    wire [3:0]   from_window_register_block_sel_signal;

    wire         register_chance_plus_component_en_signal;
    wire [7:0]   register_chance_plus_component_in_signal;

    wire         register_chance_mld_component_en_signal;
    wire [3:0]   register_chance_mld_component_in_signal;

    wire         register_window_now_component_en_signal;
    wire [1:0]   register_window_now_component_in_signal;

    wire         step_signal;
    wire         delay_flop_signal;
    wire [7:0]   in_block_new_in_signal;

    // -------------------------------------------------------------------------
    // Instanciace podmodulů
    // -------------------------------------------------------------------------

    in_block in_component (
        .in_block_in  (in_block_new_in_signal),
        .in_block_out (change_block_in_signal),
        .in_block_sel (in_block_sel_signal)
    );

    delay_block delay_component (
        .delay_block_step   (step_signal),
        .delay_block_reset  (rst),
        .delay_block_in     (in_block_in_signal),
        .delay_block_num    (delay_block_num_signal),
        .delay_block_num_en (delay_block_num_en_signal),
        .clk                (clk),
        .delay_block_flop   (delay_flop_signal),
        .delay_block_out    (in_block_new_in_signal)
    );

    out_block out_component (
        .out_block_in  (out_block_in_signal),
        .out_block_out (out_block_out_signal),
        .out_block_sel (out_block_sel_signal)
    );

    change_block change_component (
        .change_block_in  (change_block_in_signal),
        .change_block_out (change_block_out_signal),
        .change_block_sel (change_block_sel_signal),
        .change_block_clk (change_block_clk_signal)
    );

    register_change_component_total register_change_total (
        .register_change_component_total_clk (clk),
        .register_change_component_total_rst (rst),
        .register_change_component_total_en  ({
            register_chance_mld_component_en_signal,
            change_block_reg_order_en_signal,
            change_block_reg_en_signal,
            register_change_block_satur_plus_component_en_signal,
            register_change_block_satur_mld_component_en_signal,
            register_chance_plus_component_en_signal
        }),
        .register_change_component_total_d_in ({
            register_chance_mld_component_in_signal, // [20:17]
            change_block_reg_order_in_signal,        // [16:9]
            change_block_reg_in_signal,              // [8]
            register_chance_plus_component_in_signal // [7:0]
        }),
        .register_change_component_total_d_out ({
            change_block_sel_signal[20:17],          // [20:17]
            change_block_sel_signal[7:0],            // [16:9]
            change_block_sel_signal[8],              // [8]
            change_block_sel_signal[16:9]            // [7:0]
        })
    );

    register_3_block register_in_block (
        .clk   (in_block_reg_clk_signal),
        .rst   (in_block_reg_rst_signal),
        .en    (in_block_reg_en_signal),
        .d_in  (in_block_reg_in_signal),
        .d_out (in_block_reg_out_signal)
    );

    register_3_block register_out_block (
        .clk   (out_block_reg_clk_signal),
        .rst   (out_block_reg_rst_signal),
        .en    (out_block_reg_en_signal),
        .d_in  (out_block_reg_in_signal),
        .d_out (out_block_reg_out_signal)
    );

    window_block window_component (
        .window_block_input_data  (change_block_out_signal),
        .window_block_output_data (window_block_data_output_signal),
        .window_block_output_work (window_block_output_work_signal),
        .window_block_sel_output  (window_block_sel_output_signal),
        .window_block_hub_sel     (window_block_hub_sel_signal),
        .window_block_clk         (clk),
        .window_block_step        (delay_flop_signal),
        .window_block_reset       (rst)
    );

    fourier_block fourier_component (
        .fourier_block_data_input  (window_block_output_work_signal),
        .fourier_block_en          (fourier_block_en_signal),
        .fourier_block_data_output (fourier_block_data_output_signal)
    );

    multiplexor_12_3_block multiplexor_to_out_component (
        .multiplexor_12_3_block_in_1 (fourier_processing_block_data_output_signal),
        .multiplexor_12_3_block_in_2 (different_block_out_signal),
        .multiplexor_12_3_block_in_3 (smooth_block_data_output_signal),
        .multiplexor_12_3_block_out  (out_block_in_signal),
        .multiplexor_12_3_block_sel  (multiplexor_to_out_component_sel_signal)
    );

    smooth_block smooth_component (
        .smooth_block_data_input  (window_block_output_work_signal),
        .smooth_block_data_output (smooth_block_data_output_signal),
        .smooth_block_sel         (smooth_block_reg_out_signal)
    );

    register_3_block register_smooth_block (
        .clk   (clk),
        .rst   (rst),
        .en    (smooth_block_reg_en_signal),
        .d_in  (smooth_block_reg_in_signal),
        .d_out (smooth_block_reg_out_signal)
    );

    from_window_register_plc_block from_window_register_plc_block_component (
        .from_window_register_plc_block_rst (rst),
        .from_window_register_plc_block_clk (clk),
        .from_window_register_plc_block_sel (window_block_reg_plc_sel_signal),
        .from_window_register_plc_block_in  (window_block_reg_plc_in_signal),
        .from_window_register_plc_block_out ({
            window_block_hub_sel_signal[90:89], // [25:24]
            window_block_hub_sel_signal[83:82], // [23:22]
            window_block_hub_sel_signal[76:75], // [21:20]
            window_block_hub_sel_signal[69:68], // [19:18]
            window_block_hub_sel_signal[62:61], // [17:16]
            window_block_hub_sel_signal[55:54], // [15:14]
            window_block_hub_sel_signal[48:47], // [13:12]
            window_block_hub_sel_signal[41:40], // [11:10]
            window_block_hub_sel_signal[34:33], // [9:8]
            window_block_hub_sel_signal[27:26], // [7:6]
            window_block_hub_sel_signal[20:19], // [5:4]
            window_block_hub_sel_signal[13:12], // [3:2]
            window_block_hub_sel_signal[6:5]    // [1:0]
        })
    );

    register_1_block register_fourier_en (
        .clk   (clk),
        .rst   (rst),
        .en    (register_fourier_en_en_signal),
        .d_in  (register_fourier_en_in_signal),
        .d_out (fourier_block_en_signal)
    );

    difference_block difference_block_component (
        .difference_block_in    (window_block_data_output_signal),
        .difference_block_out   (different_block_out_signal),
        .difference_block_step  (delay_block_step_signal),
        .difference_block_reset (rst),
        .clk                    (clk),
        .difference_block_sel   (different_block_sel)
    );

    register_1_block register_difference_block_sel_component (
        .clk   (clk),
        .rst   (rst),
        .en    (register_difference_block_reg_en_signal),
        .d_in  (register_difference_block_reg_in_signal),
        .d_out (different_block_sel)
    );

    register_2_block register_multiplexor_to_out_component (
        .clk   (clk),
        .rst   (rst),
        .en    (register_multiplexor_to_out_reg_en_signal),
        .d_in  (register_multiplexor_to_out_reg_in_signal),
        .d_out (multiplexor_to_out_component_sel_signal)
    );

    fourier_processing_block fourier_processing_block_component (
        .Fourier_processing_block_in  (fourier_block_data_output_signal),
        .Fourier_processing_block_out (fourier_processing_block_data_output_signal),
        .Fourier_processing_block_clk (clk),
        .Fourier_processing_block_sel (fourier_processing_block_sel_signal)
    );

 //   fourier_processing_register_component_inst : begin end // nepoužito; správně viz níže:
    register_4_block fourier_processing_register_component (
        .clk   (clk),
        .rst   (rst),
        .en    (fourier_processing_register_component_en_signal),
        .d_in  (fourier_processing_register_component_in_signal),
        .d_out (fourier_processing_block_sel_signal)
    );

    from_window_register_block from_window_register_block_plus_shift_component (
        .from_window_register_block_rst (rst),
        .from_window_register_block_clk (clk),
        .from_window_register_block_sel (from_window_register_block_sel_signal),
        .from_window_register_block_in  (from_window_register_block_in_signal),
        .from_window_register_block_out ({
            window_block_hub_sel_signal[88],    // [64]
            window_block_hub_sel_signal[87:84], // [63:60]
            window_block_hub_sel_signal[81],    // [59]
            window_block_hub_sel_signal[80:77], // [58:55]
            window_block_hub_sel_signal[74],    // [54]
            window_block_hub_sel_signal[73:70], // [53:50]
            window_block_hub_sel_signal[67],    // [49]
            window_block_hub_sel_signal[66:63], // [48:45]
            window_block_hub_sel_signal[60],    // [44]
            window_block_hub_sel_signal[59:56], // [43:40]
            window_block_hub_sel_signal[53],    // [39]
            window_block_hub_sel_signal[52:49], // [38:35]
            window_block_hub_sel_signal[46],    // [34]
            window_block_hub_sel_signal[45:42], // [33:30]
            window_block_hub_sel_signal[39],    // [29]
            window_block_hub_sel_signal[38:35], // [28:25]
            window_block_hub_sel_signal[32],    // [24]
            window_block_hub_sel_signal[31:28], // [23:20]
            window_block_hub_sel_signal[25],    // [19]
            window_block_hub_sel_signal[24:21], // [18:15]
            window_block_hub_sel_signal[18],    // [14]
            window_block_hub_sel_signal[17:14], // [13:10]
            window_block_hub_sel_signal[11],    // [9]
            window_block_hub_sel_signal[10:7],  // [8:5]
            window_block_hub_sel_signal[4],     // [4]
            window_block_hub_sel_signal[3:0]    // [3:0]
        })
    );

    register_2_block register_window_now_component (
        .rst   (rst),
        .clk   (clk),
        .en    (register_window_now_component_en_signal),
        .d_in  (register_window_now_component_in_signal),
        .d_out (window_block_sel_output_signal)
    );

    central_control_block central_control_block_component (
        .clk                                         (clk),
        .reset                                       (rst),
        .ena                                         (ena),
        .central_control_in                          (uio_in),
        .central_control_reg_in_sel                  (in_block_reg_in_signal),
        .central_control_reg_in_en                   (in_block_reg_en_signal),
        .central_control_reg_fourier_processing_sel  (fourier_processing_register_component_in_signal),
        .central_control_reg_fourier_processing_en   (fourier_processing_register_component_en_signal),
        .central_control_delay_num                   (delay_block_num_signal),
        .central_control_delay_en                    (delay_block_num_en_signal),
        .central_control_reg_change_sel              (change_block_reg_in_signal),
        .central_control_reg_change_en               (change_block_reg_en_signal),
        .central_control_reg_change_plus_sel         (register_chance_plus_component_in_signal),
        .central_control_reg_change_plus_en          (register_chance_plus_component_en_signal),
        .central_control_reg_change_mld_sel          (register_chance_mld_component_in_signal),
        .central_control_reg_change_mld_en           (register_chance_mld_component_en_signal),
        .central_control_reg_change_order_sel        (change_block_reg_order_in_signal),
        .central_control_reg_change_order_en         (change_block_reg_order_en_signal),
        .central_control_reg_window_plc_sel          (window_block_reg_plc_sel_signal),
        .central_control_reg_window_plc_en           (window_block_reg_plc_in_signal),
        .central_control_reg_window_now_sel          (register_window_now_component_in_signal),
        .central_control_reg_window_now_en           (register_window_now_component_en_signal),
        .central_control_reg_window_from_sel         (from_window_register_block_sel_signal),
        .central_control_reg_window_from_en          (from_window_register_block_in_signal),
        .central_control_reg_difference_sel          (register_difference_block_reg_in_signal),
        .central_control_reg_difference_en           (register_difference_block_reg_en_signal),
        .central_control_reg_fourier_sel             (register_fourier_en_in_signal),
        .central_control_reg_fourier_en              (register_fourier_en_en_signal),
        .central_control_reg_smooth_sel              (smooth_block_reg_in_signal),
        .central_control_reg_smooth_en               (smooth_block_reg_en_signal),
        .central_control_reg_mul_out_sel             (register_multiplexor_to_out_reg_in_signal),
        .central_control_reg_mul_out_en              (register_multiplexor_to_out_reg_en_signal),
        .central_control_reg_out_sel                 (out_block_reg_in_signal),
        .central_control_reg_out_en                  (out_block_reg_en_signal),
        .central_control_step                        (step_signal)
    );

    // Propojení signálů
    assign in_block_in_signal         = ui_in;
    assign uo_out                     = out_block_out_signal;

    assign in_block_reg_clk_signal    = clk;
    assign in_block_reg_rst_signal    = rst;
    assign in_block_sel_signal        = in_block_reg_out_signal;

    assign out_block_reg_clk_signal   = clk;
    assign out_block_reg_rst_signal   = rst;
    assign out_block_sel_signal       = out_block_reg_out_signal;

    assign change_block_reg_clk_signal = clk;
    assign change_block_reg_rst_signal = rst;
    assign change_block_clk_signal     = clk;
    assign delay_block_step_signal     = delay_flop_signal;

    assign uio_oe  = 8'b00000000;
    assign uio_out = 8'b00000000;

endmodule
