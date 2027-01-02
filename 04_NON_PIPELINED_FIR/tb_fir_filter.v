`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 31.12.2026 14:54:43
// Design Name: 
// Module Name: tb_fir_filter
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



`timescale 1ns / 1ps

`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 31.12.2026 14:54:43
// Design Name: 
// Module Name: tb_fir_filter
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





`timescale 1ns / 1ps

module tb_fir_filter;

reg clk;
reg reset;
reg signed [15:0] data_in;

reg signed [15:0] coeff0, coeff1;
reg signed [15:0] coeff2, coeff3;
reg signed [15:0] coeff4, coeff5;
reg signed [15:0] coeff6, coeff7;

wire signed [34:0] filter_out;

fir_filter uut (
    .clk(clk),
    .reset(reset),
    .data_in(data_in),
    .coeff0(coeff0),
    .coeff1(coeff1),
    .coeff2(coeff2),
    .coeff3(coeff3),
    .coeff4(coeff4),
    .coeff5(coeff5),
    .coeff6(coeff6),
    .coeff7(coeff7),
    .filter_out(filter_out)
);

// Clock generation
always #5 clk = ~clk;

initial begin

    clk = 0;
    reset = 1;
    data_in = 0;

    // FIR coefficients
    coeff0 = 117;
    coeff1 = 1248;
    coeff2 = 5277;
    coeff3 = 9743;
    coeff4 = 9743;
    coeff5 = 5277;
    coeff6 = 1248;
    coeff7 = 117;

    // Reset
    repeat(2) @(posedge clk);

    @(negedge clk);
    reset = 0;

    // Sample 1
    data_in = 10;
    #1;
    $display("Input = 10, FIR Output = %0d", filter_out);

    // Sample 2
    @(negedge clk);
    data_in = 20;
    #1;
    $display("Input = 20, FIR Output = %0d", filter_out);

    // Sample 3
    @(negedge clk);
    data_in = 30;
    #1;
    $display("Input = 30, FIR Output = %0d", filter_out);

    // Sample 4
    @(negedge clk);
    data_in = 40;
    #1;
    $display("Input = 40, FIR Output = %0d", filter_out);

    // Sample 5
    @(negedge clk);
    data_in = 50;
    #1;
    $display("Input = 50, FIR Output = %0d", filter_out);

    // Sample 6
    @(negedge clk);
    data_in = 60;
    #1;
    $display("Input = 60, FIR Output = %0d", filter_out);

    // Sample 7
    @(negedge clk);
    data_in = 70;
    #1;
    $display("Input = 70, FIR Output = %0d", filter_out);

    // Sample 8
    @(negedge clk);
    data_in = 80;
    #1;
    $display("Input = 80, FIR Output = %0d", filter_out);

    $finish;

end

endmodule

