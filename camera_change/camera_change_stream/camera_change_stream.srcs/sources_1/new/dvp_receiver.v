`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/07/21 16:58:57
// Design Name: 
// Module Name: dvp_receiver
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


module dvp_receiver(
    input  wire                         clk                        ,// 时钟输入
    input  wire                         rst                        ,// 复位输入
    input  wire                         dvp_pclk                   ,// DVP像素时钟
    input  wire                         dvp_href                   ,// DVP水平参考信号
    input  wire                         dvp_vsync                  ,// DVP垂直同步信号
    input  wire        [  15:0]         dvp_data                   ,// DVP数据输入（8位）
    input  wire                         dvp_in_tvalid              ,
    input  wire                         fifo_full                  ,
    output wire                         dvp_in_tready              ,
    output wire                         fifo_valid                 ,// FIFO有效信号
    output wire        [  15:0]         fifo_data                   // FIFO数据输出
    );

    // 寄存器，用于存储DVP数据有效性状态
reg dvp_valid_reg = 0;
reg dvp_in_tready_reg=0;

// 将DVP数据有效信号赋值给FIFO有效信号输出
assign fifo_valid = dvp_valid_reg;
// 将DVP数据直接赋值给FIFO数据输出
assign fifo_data = dvp_data;

assign dvp_in_tready=dvp_in_tready_reg;

// 时钟上升沿或复位信号触发的always块
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // 如果复位，将dvp_valid_reg清零
        dvp_valid_reg <= 0;
    end else if(dvp_in_tvalid && !fifo_full)
    begin
        // 当DVP水平参考信号为高且垂直同步信号为低时，设置dvp_valid_reg为1
        // 这通常表示新的一行像素数据的开始
        //dvp_valid_reg <= dvp_href && !dvp_vsync;
        dvp_valid_reg=1;
        dvp_in_tready_reg=1;
    end
end
endmodule
