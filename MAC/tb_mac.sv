`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/30/2026 04:41:42 PM
// Design Name: 
// Module Name: tb_mac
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



module tb_mac;

    // Parameters
    parameter PIXEL_W  = 8;
    parameter WEIGHT_W = 8;
    parameter PROD_W   = 16;
    parameter ACC_W    = 20;

    // Inputs
    logic clk;
    logic rst_n;
    logic enable;
    logic clear;

    logic [PIXEL_W-1:0] pixel;
    logic signed [WEIGHT_W-1:0] weight;

    // Output
    logic signed [ACC_W-1:0] acc;

    // DUT
    mac #(
        .PIXEL_W  (PIXEL_W),
        .WEIGHT_W (WEIGHT_W),
        .PROD_W   (PROD_W),
        .ACC_W    (ACC_W)
    ) dut (
        .clk     (clk),
        .rst_n   (rst_n),
        .enable  (enable),
        .clear   (clear),
        .pixel   (pixel),
        .weight  (weight),
        .acc     (acc)
    );

    // Clock generation: 10ns period
    always #5 clk = ~clk;

    // Test stimulus
    initial begin

        // Initial values
        clk    = 0;
        rst_n  = 0;
        enable = 0;
        clear  = 0;
        pixel  = 0;
        weight = 0;

        // Reset
        #20;
        rst_n = 1;

        // Test 1: First multiplication
        @(negedge clk);
        enable = 1;
        pixel  = 8'd10;
        weight = 8'sd2;

        // Test 2: Second multiplication
        @(negedge clk);
        pixel  = 8'd5;
        weight = 8'sd3;

        // Test 3: Negative multiplication
        @(negedge clk);
        pixel  = 8'd4;
        weight = -8'sd2;

        // Test 4: Stop accumulation
        @(negedge clk);
        enable = 0;
        pixel  = 8'd8;
        weight = 8'sd4;

        // Test 5: Clear accumulator
        @(negedge clk);
        clear = 1;

        @(negedge clk);
        clear = 0;
        enable = 1;

        // Test 6: New accumulation after clear
        pixel  = 8'd3;
        weight = 8'sd4;

        @(negedge clk);
        pixel  = 8'd2;
        weight = 8'sd5;
 

        $finish;

    end
   

endmodule

