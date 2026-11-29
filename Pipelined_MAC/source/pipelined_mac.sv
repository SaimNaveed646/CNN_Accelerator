`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/30/2026 10:59:25 PM
// Design Name: 
// Module Name: pipelined_mac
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


`timescale 1ns/1ps

module pipelined_mac #(
    parameter int N        = 9,
    parameter int PIXEL_W  = 8,
    parameter int WEIGHT_W = 8,
    parameter int PROD_W   = PIXEL_W + WEIGHT_W,
    parameter int ACC_W    = 20
)(
    input  logic                         clk,
    input  logic                         rst_n,

    input  logic [PIXEL_W-1:0]  pixel [0:N-1],                //9 pixels each pixels has 8 bits
    input  logic signed [WEIGHT_W-1:0] weight [0:N-1],        //9 weights each weights has 8 bits

    output logic signed [ACC_W-1:0]     sum
);

    logic signed [PROD_W-1:0] product [0:N-1];

    mac_engine #(
        .N        (N),
        .PIXEL_W  (PIXEL_W),
        .WEIGHT_W (WEIGHT_W),
        .PROD_W   (PROD_W)
    ) u_mac_engine (
        .clk     (clk),
        .rst_n   (rst_n),
        .pixel   (pixel),
        .weight  (weight),
        .product (product)
    );

    adder_tree #(
        .IN_W  (PROD_W),
        .OUT_W (ACC_W)
    ) u_adder_tree (
        .clk     (clk),
        .rst_n   (rst_n),
        .product (product),
        .sum      (sum)
    );

endmodule
