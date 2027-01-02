`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01.01.2027 18:20:35
// Design Name: 
// Module Name: axi_stream_input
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



module axi_stream_input (

    input wire ACLK,
    input wire ARESETN,

    input wire [15:0] S_AXIS_TDATA,
    input wire S_AXIS_TVALID,
    output wire S_AXIS_TREADY,

    input wire FIR_READY,

    output reg [15:0] FIR_DATA,
    output reg FIR_VALID

);

// Receiver is ready when buffer is empty
// or when FIR can accept the current data

assign S_AXIS_TREADY = ~FIR_VALID | FIR_READY;

always @(posedge ACLK)
begin

    if (!ARESETN)
    begin
        FIR_DATA <= 16'd0;
        FIR_VALID <= 1'b0;
    end

    else
    begin

        if (S_AXIS_TREADY)
        begin

            FIR_VALID <= S_AXIS_TVALID;

            if (S_AXIS_TVALID)
                FIR_DATA <= S_AXIS_TDATA;

        end

    end

end

endmodule

