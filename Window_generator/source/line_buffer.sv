`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/31/2026 06:26:12 PM
// Design Name: 
// Module Name: line_buffer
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


module line_buffer #(

    parameter IMAGE_WIDTH = 32,   // Each row has 32 separate address
    parameter DATA_WIDTH  = 8     // Each address store  8 bits value 
    
)(

    input logic clk, rst,
    input logic valid_in,
    input logic [DATA_WIDTH-1:0] pixel_in,
    output logic [DATA_WIDTH-1:0] pixel_out,
    output logic valid_out
    
);
localparam PTR_WIDTH = (IMAGE_WIDTH <= 1) ? 1 : $clog2(IMAGE_WIDTH);  //Bits required to identify the unique address in row => for 32 address , 5 bits 

logic [DATA_WIDTH-1:0] buffer [0:IMAGE_WIDTH-1];                      //buffer has 32 separate address each address store  of 8 bits value

// Current column
logic [PTR_WIDTH-1:0] col_count;                                      //col_count 00000  ,  00001 , 00010 , 00011  -> 11111

logic first_row_done;                                                 //flag for completion of first row

assign pixel_out = buffer[col_count];                                 // Reads the pixel at the current column

assign valid_out = valid_in && first_row_done;   

always_ff @(posedge clk) begin
    if (rst) begin
        col_count      <= '0;
        first_row_done <= 1'b0;
        
    end else if (valid_in) begin
    
        buffer[col_count] <= pixel_in;
        if (col_count == IMAGE_WIDTH-1) begin
            col_count      <= '0;
            first_row_done <= 1'b1;
        end else begin
            col_count <= col_count + 1'b1;
        end
    end
end
endmodule
