`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/07/16 17:30:40
// Design Name: 
// Module Name: line_buf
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


module line_buf (
    input             clk,
    input             reset,
    input             waddren,
    input             we,
    input   [15:0]    waddr,
    input   [15:0]    wdata_a,
    input             raddren,
    input             re,
    input   [15:0]    raddr,
    output  [15:0]    rdata_b
);

    // 定义一个内存缓冲区，假设视频宽度最大为4096
    parameter MAX_WIDTH = 4096;
    reg [15:0] mem [0:MAX_WIDTH-1];
    reg [15:0] read_data;

    // 写操作
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            // Reset logic, if needed
        end else if (we && waddren) begin
            mem[waddr] <= wdata_a;
        end
    end

    // 读操作
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            read_data <= 16'd0;
        end else if (re && raddren) begin
            read_data <= mem[raddr];
        end
    end

    assign rdata_b = read_data;

endmodule

