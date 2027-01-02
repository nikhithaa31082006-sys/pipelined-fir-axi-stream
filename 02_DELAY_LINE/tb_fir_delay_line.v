`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 31.12.2026 13:34:46
// Design Name: 
// Module Name: tb_fir_delay_line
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




module tb_fir_delay_line;

reg clk;
reg reset;
reg signed [15:0] data_in;

wire signed [15:0] delay1;
wire signed [15:0] delay2;
wire signed [15:0] delay3;
wire signed [15:0] delay4;
wire signed [15:0] delay5;
wire signed [15:0] delay6;
wire signed [15:0] delay7;

// Instantiate the FIR delay-line module
fir_delay_line uut (
    .clk(clk),
    .reset(reset),
    .data_in(data_in),
    .delay1(delay1),
    .delay2(delay2),
    .delay3(delay3),
    .delay4(delay4),
    .delay5(delay5),
    .delay6(delay6),
    .delay7(delay7)
);

// Generate clock
initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

// Apply test inputs
initial begin
    reset = 1;
    data_in = 0;

    #12;
    reset = 0;

    #10 data_in = 100;
    #10 data_in = 200;
    #10 data_in = 300;
    #10 data_in = 400;
    #10 data_in = 500;
    #10 data_in = 600;
    #10 data_in = 700;
    #10 data_in = 800;

    #50;
    $finish;
end

endmodule

