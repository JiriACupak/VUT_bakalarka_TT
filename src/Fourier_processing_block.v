`default_nettype none

module fourier_processing_block (
    input  wire [161:0] Fourier_processing_block_in,
    output reg  [11:0]  Fourier_processing_block_out,
    input  wire         Fourier_processing_block_clk,
    input  wire [3:0]   Fourier_processing_block_sel
);

    wire [17:0] x8 = Fourier_processing_block_in[161:144];
    wire [17:0] x7 = Fourier_processing_block_in[143:126];
    wire [17:0] x6 = Fourier_processing_block_in[125:108];
    wire [17:0] x5 = Fourier_processing_block_in[107:90];
    wire [17:0] x4 = Fourier_processing_block_in[89:72];
    wire [17:0] x3 = Fourier_processing_block_in[71:54];
    wire [17:0] x2 = Fourier_processing_block_in[53:36];
    wire [17:0] x1 = Fourier_processing_block_in[35:18];
    // wire [17:0] x0 = Fourier_processing_block_in[17:0]; // nepoužívá se

    reg         mux_phase = 1'b0;
    reg  [16:0] max_val;
    reg  [3:0]  max_idx;
    reg  [19:0] sum_energy;
    reg  [3:0]  rolloff_idx;
    reg  [4:0]  flatness_q44;

    // Historie předchozího spektra (horních 8 bitů z každého kanálu = 64 DFF)
    reg  [7:0]  prev_spec [1:8];
    reg  [10:0] flux_val;

    // Inicializace registrů pro simulaci
    integer i;
    initial begin
        for (i = 1; i <= 8; i = i + 1) begin
            prev_spec[i] = 8'd0;
        end
    end

    // Pomocné signály pro aktuální spektrum (horních 8 bitů)
    wire [7:0] curr_s [1:8];
    assign curr_s[1] = x1[16:9];
    assign curr_s[2] = x2[16:9];
    assign curr_s[3] = x3[16:9];
    assign curr_s[4] = x4[16:9];
    assign curr_s[5] = x5[16:9];
    assign curr_s[6] = x6[16:9];
    assign curr_s[7] = x7[16:9];
    assign curr_s[8] = x8[16:9];

    // 1. Hodinový proces: přepínač multiplexování ("0100") a ukládání historie pro Flux ("1000")
    always @(posedge Fourier_processing_block_clk) begin
        if (Fourier_processing_block_sel == 4'b0100) begin
            mux_phase <= ~mux_phase;
        end else begin
            mux_phase <= 1'b0;
        end

        if (curr_s[1] != prev_spec[1] || curr_s[2] != prev_spec[2] ||
            curr_s[3] != prev_spec[3] || curr_s[4] != prev_spec[4] ||
            curr_s[5] != prev_spec[5] || curr_s[6] != prev_spec[6] ||
            curr_s[7] != prev_spec[7] || curr_s[8] != prev_spec[8]) begin
            prev_spec[1] <= curr_s[1];
            prev_spec[2] <= curr_s[2];
            prev_spec[3] <= curr_s[3];
            prev_spec[4] <= curr_s[4];
            prev_spec[5] <= curr_s[5];
            prev_spec[6] <= curr_s[6];
            prev_spec[7] <= curr_s[7];
            prev_spec[8] <= curr_s[8];
        end
    end

    // 2. Kombinační výpočet spektrálního fluxu: suma |X_k[n] - X_k[n-1]|
    reg [7:0] d [1:8];
    reg [8:0] d12, d34, d56, d78;
    reg [9:0] d14, d58;
    integer k;

    always @(*) begin
        for (k = 1; k <= 8; k = k + 1) begin
            if (curr_s[k] >= prev_spec[k])
                d[k] = curr_s[k] - prev_spec[k];
            else
                d[k] = prev_spec[k] - curr_s[k];
        end

        d12 = {1'b0, d[1]} + {1'b0, d[2]};
        d34 = {1'b0, d[3]} + {1'b0, d[4]};
        d56 = {1'b0, d[5]} + {1'b0, d[6]};
        d78 = {1'b0, d[7]} + {1'b0, d[8]};

        d14 = {1'b0, d12} + {1'b0, d34};
        d58 = {1'b0, d56} + {1'b0, d78};

        flux_val = {1'b0, d14} + {1'b0, d58};
    end

    // 3. Výpočet celkové energie a spektrálního roll-offu (87,5 %)
    reg [16:0] u1, u2, u3, u4, u5, u6, u7, u8;
    reg [17:0] s12, s34, s56, s78;
    reg [18:0] s14, s58;
    reg [19:0] tot_e;
    reg [19:0] c1, c2, c3, c4, c5, c6, c7;
    reg [19:0] thresh_875;

    always @(*) begin
        u1 = x1[16:0];
        u2 = x2[16:0];
        u3 = x3[16:0];
        u4 = x4[16:0];
        u5 = x5[16:0];
        u6 = x6[16:0];
        u7 = x7[16:0];
        u8 = x8[16:0];

        s12   = {1'b0, u1} + {1'b0, u2};
        s34   = {1'b0, u3} + {1'b0, u4};
        s56   = {1'b0, u5} + {1'b0, u6};
        s78   = {1'b0, u7} + {1'b0, u8};
        s14   = {1'b0, s12} + {1'b0, s34};
        s58   = {1'b0, s56} + {1'b0, s78};
        tot_e = {1'b0, s14} + {1'b0, s58};

        sum_energy = tot_e;
        thresh_875 = tot_e - {3'b000, tot_e[19:3]};

        c1 = {3'b000, u1};
        c2 = {2'b00, s12};
        c3 = c2 + {3'b000, u3};
        c4 = {1'b0, s14};
        c5 = c4 + {3'b000, u5};
        c6 = c4 + {2'b00, s56};
        c7 = tot_e - {3'b000, u8};

        if (tot_e == 20'd0)
            rolloff_idx = 4'b0000;
        else if (c1 >= thresh_875)
            rolloff_idx = 4'b0001;
        else if (c2 >= thresh_875)
            rolloff_idx = 4'b0010;
        else if (c3 >= thresh_875)
            rolloff_idx = 4'b0011;
        else if (c4 >= thresh_875)
            rolloff_idx = 4'b0100;
        else if (c5 >= thresh_875)
            rolloff_idx = 4'b0101;
        else if (c6 >= thresh_875)
            rolloff_idx = 4'b0110;
        else if (c7 >= thresh_875)
            rolloff_idx = 4'b0111;
        else
            rolloff_idx = 4'b1000;
    end

    // 4. Stromový komparátor maxima (x1..x8)
    reg [16:0] m12, m34, m56, m78, m14, m58;
    reg [3:0]  i12, i34, i56, i78, i14, i58;

    always @(*) begin
        if (x2[16:0] > x1[16:0]) begin m12 = x2[16:0]; i12 = 4'b0010; end
        else                     begin m12 = x1[16:0]; i12 = 4'b0001; end

        if (x4[16:0] > x3[16:0]) begin m34 = x4[16:0]; i34 = 4'b0100; end
        else                     begin m34 = x3[16:0]; i34 = 4'b0011; end

        if (x6[16:0] > x5[16:0]) begin m56 = x6[16:0]; i56 = 4'b0110; end
        else                     begin m56 = x5[16:0]; i56 = 4'b0101; end

        if (x8[16:0] > x7[16:0]) begin m78 = x8[16:0]; i78 = 4'b1000; end
        else                     begin m78 = x7[16:0]; i78 = 4'b0111; end

        if (m34 > m12) begin m14 = m34; i14 = i34; end
        else           begin m14 = m12; i14 = i12; end

        if (m78 > m56) begin m58 = m78; i58 = i78; end
        else           begin m58 = m56; i58 = i56; end

        if (m58 > m14) begin
            max_val = m58;
            max_idx = (m58 == 17'd0) ? 4'b0000 : i58;
        end else begin
            max_val = m14;
            max_idx = (m14 == 17'd0) ? 4'b0000 : i14;
        end
    end

    // 5. Dělení pro flatness_q44
    reg [20:0] rem_v;
    reg [20:0] den;
    reg [4:0]  q;
    integer j;

    always @(*) begin
            q            = 5'd0;
            rem_v        = 21'd0;
            den          = 21'd0;
            flatness_q44 = 5'd0;
    
            if (max_val != 17'd0) begin
                rem_v = {sum_energy, 1'b0};
                for (j = 4; j >= 0; j = j - 1) begin
                    den = {4'b0000, max_val} << j;
                    if (rem_v >= den) begin
                        rem_v = rem_v - den;
                        q[j]  = 1'b1;
                    end
                end
            end
            flatness_q44 = q;
        end

    // 6. Výstupní multiplexor pro všechny režimy
    always @(*) begin
        Fourier_processing_block_out = 12'd0;

        case (Fourier_processing_block_sel)
            4'b0001: begin
                if (x8[16:13] != 4'b0000) Fourier_processing_block_out[11] = 1'b1;
                if (x7[16:13] != 4'b0000) Fourier_processing_block_out[10] = 1'b1;
                if (x6[16:13] != 4'b0000) Fourier_processing_block_out[9]  = 1'b1;
                if (x5[16:13] != 4'b0000) Fourier_processing_block_out[8]  = 1'b1;
                if (x4[16:13] != 4'b0000) Fourier_processing_block_out[7]  = 1'b1;
                if (x3[16:13] != 4'b0000) Fourier_processing_block_out[6]  = 1'b1;
                if (x2[16:13] != 4'b0000) Fourier_processing_block_out[5]  = 1'b1;
                if (x1[16:13] != 4'b0000) Fourier_processing_block_out[4]  = 1'b1;
            end

            4'b0010: begin
                if (x8[16:10] != 7'd0) Fourier_processing_block_out[11] = 1'b1;
                if (x7[16:10] != 7'd0) Fourier_processing_block_out[10] = 1'b1;
                if (x6[16:10] != 7'd0) Fourier_processing_block_out[9]  = 1'b1;
                if (x5[16:10] != 7'd0) Fourier_processing_block_out[8]  = 1'b1;
                if (x4[16:10] != 7'd0) Fourier_processing_block_out[7]  = 1'b1;
                if (x3[16:10] != 7'd0) Fourier_processing_block_out[6]  = 1'b1;
                if (x2[16:10] != 7'd0) Fourier_processing_block_out[5]  = 1'b1;
                if (x1[16:10] != 7'd0) Fourier_processing_block_out[4]  = 1'b1;
            end

            4'b0011: begin
                if (x8[16:8] != 9'd0) Fourier_processing_block_out[11] = 1'b1;
                if (x7[16:8] != 9'd0) Fourier_processing_block_out[10] = 1'b1;
                if (x6[16:8] != 9'd0) Fourier_processing_block_out[9]  = 1'b1;
                if (x5[16:8] != 9'd0) Fourier_processing_block_out[8]  = 1'b1;
                if (x4[16:8] != 9'd0) Fourier_processing_block_out[7]  = 1'b1;
                if (x3[16:8] != 9'd0) Fourier_processing_block_out[6]  = 1'b1;
                if (x2[16:8] != 9'd0) Fourier_processing_block_out[5]  = 1'b1;
                if (x1[16:8] != 9'd0) Fourier_processing_block_out[4]  = 1'b1;
            end

            4'b0100: begin
                if (mux_phase == 1'b0)
                    Fourier_processing_block_out[11:4] = max_val[16:9];
                else
                    Fourier_processing_block_out[11:4] = {4'b0000, max_idx};
            end

            4'b0101: begin
                Fourier_processing_block_out[11:0] = sum_energy[19:8];
            end

            4'b0110: begin
                Fourier_processing_block_out[11:4] = {4'b0000, rolloff_idx};
            end

            4'b0111: begin
                Fourier_processing_block_out[4:0] = flatness_q44;
            end

            4'b1000: begin
                Fourier_processing_block_out[11:1] = flux_val;
            end

            default: begin
                Fourier_processing_block_out = 12'd0;
            end
        endcase
    end

endmodule
