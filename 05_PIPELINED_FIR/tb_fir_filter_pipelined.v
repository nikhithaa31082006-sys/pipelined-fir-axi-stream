`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 31.12.2026 16:03:33
// Design Name: 
// Module Name: tb_fir_filter_pipelined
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

module tb_fir_filter_pipelined;

reg clk;
reg reset;
reg signed [15:0] data_in;

reg signed [15:0] coeff0, coeff1;
reg signed [15:0] coeff2, coeff3;
reg signed [15:0] coeff4, coeff5;
reg signed [15:0] coeff6, coeff7;

wire signed [34:0] filter_out;

integer cycle_count;

// Instantiate pipelined FIR filter

fir_filter_pipelined uut (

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

// Test procedure

initial begin

    clk = 0;
    reset = 1;
    data_in = 0;
    cycle_count = 0;

    // Coefficients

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

    // Apply input samples

    repeat(11) begin

        @(negedge clk);

        case(cycle_count)

            0: data_in = 10;
            1: data_in = 20;
            2: data_in = 30;
            3: data_in = 40;
            4: data_in = 50;
            5: data_in = 60;
            6: data_in = 70;
            7: data_in = 80;

            default: data_in = 0;

        endcase

        @(posedge clk);
        #1;

        cycle_count = cycle_count + 1;

        // Pipeline latency is 3 additional cycles

        if(cycle_count >= 4)
        begin
            $display(
                "Pipeline Output = %0d",
                filter_out
            );
        end

    end

    $finish;

end

endmodule

