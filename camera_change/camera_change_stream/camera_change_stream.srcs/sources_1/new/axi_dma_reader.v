`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/07/22 14:00:20
// Design Name: 
// Module Name: axi_dma_reader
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


module axi_dma_reader(
    input  wire                         clk                        ,// 时钟输入
    input  wire                         rst                        ,// 复位输入
    input  wire                         s_axi_tvalid               ,// AXI Stream就绪信号
    input  wire                         fifo_change_full           ,
    output wire                         s_axi_tready               ,// AXI Stream有效信号
    input  wire        [  15:0]         s_axi_data                 ,// AXI Stream数据
    output wire                         fifo_change_write          ,// FIFO写使能信号
    output wire        [  15:0]         fifo_change_data_in         // 写入FIFO的数据
    );

assign s_axi_tready=!fifo_change_full;
assign fifo_change_write=s_axi_tvalid && s_axi_tready;
assign fifo_change_data_in=s_axi_data;



endmodule
