`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 31.12.2026 15:58:45
// Design Name: 
// Module Name: fir_filter_pipelined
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





module fir_filter_pipelined (

    input wire clk,
    input wire reset,

    input wire signed [15:0] data_in,
    input wire in_valid,
    output wire in_ready,

    input wire signed [15:0] coeff0,
    input wire signed [15:0] coeff1,
    input wire signed [15:0] coeff2,
    input wire signed [15:0] coeff3,
    input wire signed [15:0] coeff4,
    input wire signed [15:0] coeff5,
    input wire signed [15:0] coeff6,
    input wire signed [15:0] coeff7,

    output wire signed [34:0] filter_out,
    output wire out_valid,
    input wire out_ready
);

// Delay line
wire signed [15:0] d1, d2, d3, d4;
wire signed [15:0] d5, d6, d7;

// Valid registers
reg v0, v1, v2, v3;

// Ready signals
wire r0, r1, r2, r3;

assign r3 = !v3 || out_ready;
assign r2 = !v2 || r3;
assign r1 = !v1 || r2;
assign r0 = !v0 || r1;

assign in_ready = r0;
assign out_valid = v3;

// Delay line advances only when input is accepted
fir_delay_line DL (
    .clk(clk),
    .reset(reset),
    .enable(in_valid && in_ready),
    .data_in(data_in),
    .delay1(d1),
    .delay2(d2),
    .delay3(d3),
    .delay4(d4),
    .delay5(d5),
    .delay6(d6),
    .delay7(d7)
);

// Multipliers
wire signed [31:0] m0, m1, m2, m3;
wire signed [31:0] m4, m5, m6, m7;

fir_multiplier M0(data_in, coeff0, m0);
fir_multiplier M1(d1, coeff1, m1);
fir_multiplier M2(d2, coeff2, m2);
fir_multiplier M3(d3, coeff3, m3);
fir_multiplier M4(d4, coeff4, m4);
fir_multiplier M5(d5, coeff5, m5);
fir_multiplier M6(d6, coeff6, m6);
fir_multiplier M7(d7, coeff7, m7);

// Pipeline registers
reg signed [31:0] p0, p1, p2, p3;
reg signed [31:0] p4, p5, p6, p7;

reg signed [32:0] sum01, sum23;
reg signed [32:0] sum45, sum67;

reg signed [33:0] sum0123, sum4567;

reg signed [34:0] result_reg;

assign filter_out = result_reg;

// Pipeline control and arithmetic
always @(posedge clk)
begin
    if (reset)
    begin
        v0 <= 0;
        v1 <= 0;
        v2 <= 0;
        v3 <= 0;

        p0 <= 0; p1 <= 0;
        p2 <= 0; p3 <= 0;
        p4 <= 0; p5 <= 0;
        p6 <= 0; p7 <= 0;

        sum01 <= 0; sum23 <= 0;
        sum45 <= 0; sum67 <= 0;

        sum0123 <= 0;
        sum4567 <= 0;

        result_reg <= 0;
    end
    else
    begin

        // Stage 4
        if (r3)
        begin
            v3 <= v2;

            if (v2)
                result_reg <=
                    {sum0123[33], sum0123} +
                    {sum4567[33], sum4567};
        end

        // Stage 3
        if (r2)
        begin
            v2 <= v1;

            if (v1)
            begin
                sum0123 <=
                    {sum01[32], sum01} +
                    {sum23[32], sum23};

                sum4567 <=
                    {sum45[32], sum45} +
                    {sum67[32], sum67};
            end
        end

        // Stage 2
        if (r1)
        begin
            v1 <= v0;

            if (v0)
            begin
                sum01 <= {p0[31],p0} + {p1[31],p1};
                sum23 <= {p2[31],p2} + {p3[31],p3};
                sum45 <= {p4[31],p4} + {p5[31],p5};
                sum67 <= {p6[31],p6} + {p7[31],p7};
            end
        end

        // Stage 1
        if (r0)
        begin
            v0 <= in_valid && in_ready;

            if (in_valid && in_ready)
            begin
                p0 <= m0; p1 <= m1;
                p2 <= m2; p3 <= m3;
                p4 <= m4; p5 <= m5;
                p6 <= m6; p7 <= m7;
            end
        end

    end
end

endmodule




