`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/30/2026 04:15:28 PM
// Design Name: 
// Module Name: accumulator_testbench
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

module accumulator_testbench;

    parameter int PROD_W = 16;
    parameter int ACC_W  = 20;

    logic clk;
    logic rst_n;
    logic enable;
    logic clear;

    logic signed [PROD_W-1:0] value;
    logic signed [ACC_W-1:0] acc;


    accumulator #(
        .PROD_W(PROD_W),
        .ACC_W(ACC_W)
    ) dut (
        .clk(clk),
        .rst_n(rst_n),
        .enable(enable),
        .clear(clear),
        .value(value),
        .acc(acc)
    );

    // Clock generation: 10ns period
    always #5 clk = ~clk;

    initial begin

        // Initial values
        clk    = 0;
        rst_n  = 0;
        enable = 0;
        clear  = 0;
        value  = 0;

        // Test 1: Reset
        #10;
        rst_n = 1;
        #10;
        $display("Test 1 - Reset: acc = %0d", acc);

        // Test 2: Positive addition
        enable = 1;
        value = 16'sd10;
        #10;
        
        
        // Test 3: 
        value = 16'sd20;
        #10;
        

        // Test 4: Negative addition
        value = -16'sd5;
        #10;
       

        // Expected: 10 + 20 - 5 = 25

        // Test 5: Disable accumulator
        enable = 0;
        value = 16'sd100;
        #10;
       
       
        // Test 6: Clear accumulator
        clear = 1;
        #10;
        

        clear = 0;

        // Test 7: Mixed positive and negative values
        enable = 1;

        value = 16'sd50;
        #10;

        value = -16'sd20;
        #10;

        value = -16'sd10;
        #10;

        
        // Expected: 50 - 20 - 10 = 20

        // Test 8: Asynchronous reset
        #2;
        rst_n = 0;
        #1;
       
       
        #10;
        $finish;

    end

endmodule

