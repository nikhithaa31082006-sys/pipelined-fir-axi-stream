`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01.01.2027 18:49:42
// Design Name: 
// Module Name: tb_fir_axis_top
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
//////////////////////////////////////////////////////////////////////////////

`timescale 1ns / 1ps

module tb_fir_axis_top;

reg ACLK;
reg ARESETN;

reg [15:0] S_AXIS_TDATA;
reg S_AXIS_TVALID;
wire S_AXIS_TREADY;

wire [15:0] M_AXIS_TDATA;
wire M_AXIS_TVALID;
reg M_AXIS_TREADY;

reg signed [15:0] input_samples [0:19];
integer expected_output [0:19];

integer i;
integer out_count;
integer errors;

fir_axis_top DUT (
    .ACLK(ACLK),
    .ARESETN(ARESETN),
    .S_AXIS_TDATA(S_AXIS_TDATA),
    .S_AXIS_TVALID(S_AXIS_TVALID),
    .S_AXIS_TREADY(S_AXIS_TREADY),
    .M_AXIS_TDATA(M_AXIS_TDATA),
    .M_AXIS_TVALID(M_AXIS_TVALID),
    .M_AXIS_TREADY(M_AXIS_TREADY)
);

// Clock generation
initial begin
    ACLK = 0;
    forever #5 ACLK = ~ACLK;
end

// Capture and compare output samples
always @(posedge ACLK) begin
    if (ARESETN && M_AXIS_TVALID && M_AXIS_TREADY) begin
        if (out_count < 20) begin

            $display("Sample %0d: Verilog = %0d, MATLAB = %0d",
                out_count + 1,
                $signed(M_AXIS_TDATA),
                expected_output[out_count]);

            if ($signed(M_AXIS_TDATA) != expected_output[out_count])
                errors = errors + 1;

            out_count = out_count + 1;
        end
    end
end

initial begin

    out_count = 0;
    errors = 0;

    // MATLAB Q2.14 input samples
    input_samples[0]  = 0;
    input_samples[1]  = 14462;
    input_samples[2]  = 11585;
    input_samples[3]  = 6945;
    input_samples[4]  = 16384;
    input_samples[5]  = 23329;
    input_samples[6]  = 11585;
    input_samples[7]  = -1922;
    input_samples[8]  = 0;
    input_samples[9]  = 1922;
    input_samples[10] = -11585;
    input_samples[11] = -23329;
    input_samples[12] = -16384;
    input_samples[13] = -6945;
    input_samples[14] = -11585;
    input_samples[15] = -14462;
    input_samples[16] = 0;
    input_samples[17] = 14462;
    input_samples[18] = 11585;
    input_samples[19] = 6945;

    // MATLAB expected Q2.14 output samples
    expected_output[0]  = 0;
    expected_output[1]  = 52;
    expected_output[2]  = 592;
    expected_output[3]  = 2795;
    expected_output[4]  = 6489;
    expected_output[5]  = 9570;
    expected_output[6]  = 11407;
    expected_output[7]  = 13544;
    expected_output[8]  = 15212;
    expected_output[9]  = 13023;
    expected_output[10] = 7311;
    expected_output[11] = 2026;
    expected_output[12] = -2026;
    expected_output[13] = -7311;
    expected_output[14] = -13023;
    expected_output[15] = -15212;
    expected_output[16] = -13544;
    expected_output[17] = -11355;
    expected_output[18] = -8978;
    expected_output[19] = -3694;

    // Initialize signals
    ARESETN = 0;
    S_AXIS_TDATA = 0;
    S_AXIS_TVALID = 0;
    M_AXIS_TREADY = 1;

    #20;
    ARESETN = 1;

    // Send MATLAB input samples through AXI-Stream
    for (i = 0; i < 20; i = i + 1) begin

        @(negedge ACLK);
        S_AXIS_TDATA = input_samples[i];
        S_AXIS_TVALID = 1;

        // Wait until input handshake is accepted
        @(posedge ACLK);

        while (S_AXIS_TREADY !== 1'b1) begin
            @(posedge ACLK);
        end

        @(negedge ACLK);
        S_AXIS_TVALID = 0;
        S_AXIS_TDATA = 0;

    end

    // Wait for all 20 output samples
    wait(out_count == 20);

    #10;

    $display("--------------------------------");
    $display("TOTAL OUTPUTS = %0d", out_count);
    $display("TOTAL ERRORS  = %0d", errors);

    if (errors == 0)
        $display("MATLAB-VERILOG COMPARISON PASSED");
    else
        $display("MATLAB-VERILOG COMPARISON FAILED");

    $display("--------------------------------");

    $finish;
end

endmodule


