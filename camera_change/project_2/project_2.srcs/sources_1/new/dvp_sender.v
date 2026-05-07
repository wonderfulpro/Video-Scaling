`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/07/16 17:28:04
// Design Name: 
// Module Name: dvp_sender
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


module dvp_sender (
    input wire clk,
    input wire rst,
    input wire [15:0] vin_dat,
    input wire vin_valid,
    output reg [15:0] dvp_data,
    output reg dvp_valid,
    output reg dvp_href,
    output reg dvp_vsync
);

// 这里简单地将输入数据直接发送为DVP输出
always @(posedge clk or posedge rst) begin
    if (rst) begin
        dvp_data <= 0;
        dvp_valid <= 0;
        dvp_href <= 0;
        dvp_vsync <= 0;
    end else begin
        dvp_data <= vin_dat;
        dvp_valid <= vin_valid;
        dvp_href <= vin_valid;
        dvp_vsync <= !vin_valid;
    end
end

endmodule
