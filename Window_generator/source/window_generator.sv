`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/01/2026 02:07:14 AM
// Design Name: 
// Module Name: window_generator
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////

module window_generator #(
    parameter DATA_WIDTH  = 8,
    parameter IMAGE_WIDTH = 32
)(
    input logic clk,
    input logic rst,
    input logic valid_in,
    input logic [DATA_WIDTH-1:0] pixel_in,

    output logic [DATA_WIDTH-1:0] window [0:2][0:2],
    output logic window_valid
);

    // ============================================================
    // Pixel signals from line buffer chain
    // ============================================================
    logic [DATA_WIDTH-1:0] current_pixel;
    logic [DATA_WIDTH-1:0] prev_pixel;
    logic [DATA_WIDTH-1:0] prev_2_pixel;

    logic valid_1_row;
    logic valid_2_row;

    // ============================================================
    // Column counter
    // ============================================================
    localparam PTR_WIDTH =
        (IMAGE_WIDTH <= 1) ? 1 : $clog2(IMAGE_WIDTH);

    logic [PTR_WIDTH-1:0] col_count;

    // ============================================================
    // Line buffer chain
    // ============================================================
    linebuffer_chain #(
        .DATA_WIDTH  (DATA_WIDTH),
        .IMAGE_WIDTH (IMAGE_WIDTH)
    ) lb_chain (
        .clk           (clk),
        .rst           (rst),
        .valid_in      (valid_in),
        .pixel_in      (pixel_in),

        .current_pixel (current_pixel),
        .prev_pixel    (prev_pixel),
        .prev_2_pixel  (prev_2_pixel),

        .valid_1_row   (valid_1_row),
        .valid_2_row   (valid_2_row)
    );

    // ============================================================
    // Horizontal shift registers
    //
    // top    = row-2
    // middle = row-1
    // bottom = current row
    // ============================================================
    logic [DATA_WIDTH-1:0] shift_reg_top    [0:2];
    logic [DATA_WIDTH-1:0] shift_reg_middle [0:2];
    logic [DATA_WIDTH-1:0] shift_reg_bottom [0:2];

    always_ff @(posedge clk) begin
        if (rst) begin

            shift_reg_bottom[0] <= '0;
            shift_reg_bottom[1] <= '0;
            shift_reg_bottom[2] <= '0;

            shift_reg_middle[0] <= '0;
            shift_reg_middle[1] <= '0;
            shift_reg_middle[2] <= '0;

            shift_reg_top[0] <= '0;
            shift_reg_top[1] <= '0;
            shift_reg_top[2] <= '0;

        end else begin

            // ----------------------------------------------------
            // Top row
            // ----------------------------------------------------
            if (valid_2_row) begin
                shift_reg_top[0] <= prev_2_pixel;             //
                shift_reg_top[1] <= shift_reg_top[0];
                shift_reg_top[2] <= shift_reg_top[1];
            end

            // ----------------------------------------------------
            // Middle row
            // ----------------------------------------------------
            if (valid_1_row) begin
                shift_reg_middle[0] <= prev_pixel;
                shift_reg_middle[1] <= shift_reg_middle[0];
                shift_reg_middle[2] <= shift_reg_middle[1];
            end

            // ----------------------------------------------------
            // Bottom row
            // ----------------------------------------------------
            if (valid_in) begin
                shift_reg_bottom[0] <= current_pixel;              //The shift registers do not update on every positive clock edge. They update only when valid_in = 1.
                shift_reg_bottom[1] <= shift_reg_bottom[0];
                shift_reg_bottom[2] <= shift_reg_bottom[1];
            end

        end
    end

    // ============================================================
    // Window output
    // ============================================================
    assign window[0][0] = shift_reg_top[2];
    assign window[0][1] = shift_reg_top[1];
    assign window[0][2] = shift_reg_top[0];

    assign window[1][0] = shift_reg_middle[2];
    assign window[1][1] = shift_reg_middle[1];
    assign window[1][2] = shift_reg_middle[0];

    assign window[2][0] = shift_reg_bottom[2];
    assign window[2][1] = shift_reg_bottom[1];
    assign window[2][2] = shift_reg_bottom[0];

    // ============================================================
    // Column counter
    //
    // Only advances when valid_in is high.
    // This preserves synchronization during input stalls.
    // ============================================================
    always_ff @(posedge clk) begin               //one important correction: col_count does not increment on every positive clock edge. It increments only when valid_in = 1
        if (rst) begin
            col_count <= '0;
        end else if (valid_in) begin

            if (col_count == IMAGE_WIDTH-1) begin
                col_count <= '0;
            end else begin
                col_count <= col_count + 1'b1;
            end

        end
    end

    // ============================================================
    // Window validity
    //
    // A valid 3x3 window requires:
    //   - current pixel valid
    //   - previous row available
    //   - two previous rows available
    //   - current column >= 2
    // ============================================================
    logic window_valid_comb;

    assign window_valid_comb =
        valid_in &&
        valid_1_row &&
        valid_2_row &&
        (col_count >= 2);

    // ============================================================
    // Register window_valid
    // ============================================================
    always_ff @(posedge clk) begin
        if (rst) begin
            window_valid <= 1'b0;
        end else begin
            window_valid <= window_valid_comb;
        end
    end

    

endmodule
