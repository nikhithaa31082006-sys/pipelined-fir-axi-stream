`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 31.12.2026 14:19:48
// Design Name: 
// Module Name: tb_fir_multiplier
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



module tb_fir_multiplier;

reg signed [15:0] data_in;
reg signed [15:0] coefficient;

wire signed [31:0] product;

fir_multiplier uut (
    .data_in(data_in),
    .coefficient(coefficient),
    .product(product)
);

initial begin

    // Test 1: Positive x Positive
    data_in = 16'sd100;
    coefficient = 16'sd117;
    #10;

    // Test 2: Negative x Positive
    data_in = -16'sd100;
    coefficient = 16'sd117;
    #10;

    // Test 3: Positive x Positive
    data_in = 16'sd200;
    coefficient = 16'sd1248;
    #10;

    // Test 4: Zero input
    data_in = 16'sd0;
    coefficient = 16'sd117;
    #10;

    $finish;

end

endmodule
