`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 31.12.2026 13:27:34
// Design Name: 
// Module Name: fir_delay_line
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




module fir_delay_line (
    input wire clk,
    input wire reset,
    input wire enable,

    input wire signed [15:0] data_in,

    output reg signed [15:0] delay1,
    output reg signed [15:0] delay2,
    output reg signed [15:0] delay3,
    output reg signed [15:0] delay4,
    output reg signed [15:0] delay5,
    output reg signed [15:0] delay6,
    output reg signed [15:0] delay7
);

always @(posedge clk)
begin
    if (reset)
    begin
        delay1 <= 0;
        delay2 <= 0;
        delay3 <= 0;
        delay4 <= 0;
        delay5 <= 0;
        delay6 <= 0;
        delay7 <= 0;
    end
    else if (enable)
    begin
        delay1 <= data_in;
        delay2 <= delay1;
        delay3 <= delay2;
        delay4 <= delay3;
        delay5 <= delay4;
        delay6 <= delay5;
        delay7 <= delay6;
    end
end

endmodule
