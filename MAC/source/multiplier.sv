`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/30/2026 03:39:43 PM
// Design Name: 
// Module Name: multiplier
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


module multiplier #(
    parameter int PIXEL_W  = 8,
    parameter int WEIGHT_W = 8,
    parameter int PROD_W   = PIXEL_W + WEIGHT_W
)(
    input  logic                         clk,
    input  logic                         rst_n,
    input  logic        [PIXEL_W-1:0]    pixel,              //Pixels are always non-negative (0-255) in a standard grayscale image.
    input  logic signed [WEIGHT_W-1:0]    weight,
    output logic signed [PROD_W-1:0]     product
);

    logic signed [PIXEL_W:0] pixel_s;
    logic signed [PROD_W-1:0] product_full;

    always_comb begin
        // Convert unsigned pixel into a positive signed value
        pixel_s = {1'b0, pixel};

        // Signed multiplication
        product_full = pixel_s * weight;
    end

    always_ff @(posedge clk or negedge rst_n) begin         //posedge clk triggers on a rising clock edge, while negedge rst_n triggers when reset goes from 1 to 0.
        if (!rst_n)
            product <= '0;
        else
            product <= product_full;
    end

endmodule
