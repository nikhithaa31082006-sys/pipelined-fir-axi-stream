`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 31.12.2026 14:51:32
// Design Name: 
// Module Name: fir_filter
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



module fir_filter (

    input wire clk,
    input wire reset,

    input wire signed [15:0] data_in,

    input wire signed [15:0] coeff0,
    input wire signed [15:0] coeff1,
    input wire signed [15:0] coeff2,
    input wire signed [15:0] coeff3,
    input wire signed [15:0] coeff4,
    input wire signed [15:0] coeff5,
    input wire signed [15:0] coeff6,
    input wire signed [15:0] coeff7,

    output wire signed [34:0] filter_out

);

// 1. Delay line outputs

wire signed [15:0] d1, d2, d3, d4;
wire signed [15:0] d5, d6, d7;

fir_delay_line DL (
    .clk(clk),
    .reset(reset),
    .data_in(data_in),

    .delay1(d1),
    .delay2(d2),
    .delay3(d3),
    .delay4(d4),
    .delay5(d5),
    .delay6(d6),
    .delay7(d7)
);

// 2. Multiplier outputs

wire signed [31:0] p0, p1, p2, p3;
wire signed [31:0] p4, p5, p6, p7;

// 3. Eight multiplier instances

fir_multiplier M0 (data_in, coeff0, p0);
fir_multiplier M1 (d1, coeff1, p1);
fir_multiplier M2 (d2, coeff2, p2);
fir_multiplier M3 (d3, coeff3, p3);
fir_multiplier M4 (d4, coeff4, p4);
fir_multiplier M5 (d5, coeff5, p5);
fir_multiplier M6 (d6, coeff6, p6);
fir_multiplier M7 (d7, coeff7, p7);

// 4. Extend products to 35 bits

wire signed [34:0] s0, s1, s2, s3;
wire signed [34:0] s4, s5, s6, s7;

assign s0 = {{3{p0[31]}}, p0};
assign s1 = {{3{p1[31]}}, p1};
assign s2 = {{3{p2[31]}}, p2};
assign s3 = {{3{p3[31]}}, p3};
assign s4 = {{3{p4[31]}}, p4};
assign s5 = {{3{p5[31]}}, p5};
assign s6 = {{3{p6[31]}}, p6};
assign s7 = {{3{p7[31]}}, p7};

// 5. Add all eight products

assign filter_out =
    s0 + s1 + s2 + s3 +
    s4 + s5 + s6 + s7;

endmodule

