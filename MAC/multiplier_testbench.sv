`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/30/2026 03:54:16 PM
// Design Name: 
// Module Name: multiplier_testbench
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


module tb_multiplier;

    // Clock and reset
    logic clk;
    logic rst_n;

    // Inputs
    logic [7:0] pixel;
    logic signed [7:0] weight;

    // Output
    logic signed [15:0] product;

    // DUT (Design Under Test)
    multiplier #(
        .PIXEL_W(8),
        .WEIGHT_W(8),
        .PROD_W(16)
    ) dut (
        .clk(clk),
        .rst_n(rst_n),
        .pixel(pixel),
        .weight(weight),
        .product(product)
    );

    // Clock generation: 10ns period
    always #5 clk = ~clk;

    initial begin

        // Initial values
        clk    = 0;
        rst_n  = 0;
        pixel  = 0;
        weight = 0;

        // Reset
        #12;
        rst_n = 1;
        
        

        // Test 1: Positive pixel, positive weight
        @(negedge clk);
        pixel  = 10;
        weight = 3;

        @(posedge clk);
        #1;
        
        
        
        

        // Test 2: Positive pixel, negative weight
        @(negedge clk);
        pixel  = 10;
        weight = -3;

        @(posedge clk);
        
        
        
        

        // Test 3: Maximum pixel value
        @(negedge clk);
        pixel  = 255;
        weight = 2;

        @(posedge clk);
        #1;
        
        
        

        // Test 4: Negative result
        @(negedge clk);
        pixel  = 200;
        weight = -5;

        @(posedge clk);
        #1;
        
        
        
        
        // Test 5: Zero pixel
        @(negedge clk);
        pixel  = 0;
        weight = -10;

        @(posedge clk);
        #1;
        
        
        
        
        
        // Test 6: Both maximum positive values
        @(negedge clk);
        pixel  = 255;
        weight = 127;

        @(posedge clk);
        #1;
        

        $finish;

    end

endmodule

