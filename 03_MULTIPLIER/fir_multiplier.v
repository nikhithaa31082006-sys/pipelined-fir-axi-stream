`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 31.12.2026 14:17:47
// Design Name: 
// Module Name: fir_multiplier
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



module fir_multiplier (

    input wire signed [15:0] data_in,
    input wire signed [15:0] coefficient,

    output wire signed [31:0] product

);

// Extend both 16-bit signed inputs to 32 bits
wire signed [31:0] data_extended;
wire signed [31:0] coeff_extended;

assign data_extended = {{16{data_in[15]}}, data_in};

assign coeff_extended = {{16{coefficient[15]}}, coefficient};

// Perform multiplication
assign product = data_extended * coeff_extended;

endmodule

