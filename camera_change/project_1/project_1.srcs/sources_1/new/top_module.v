`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/07/16 16:49:16
// Design Name: 
// Module Name: top_module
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


module top_module (
    input  wire                         clk                        ,// 时钟输入
    input  wire                         rst                        ,// 复位输入
    input  wire                         dvp_pclk                   ,// DVP像素时钟
    input  wire                         dvp_href                   ,// DVP水平参考信号
    input  wire                         dvp_vsync                  ,// DVP垂直同步信号
    input  wire        [   7:0]         dvp_data                   ,// DVP数据输入（8位）
    input  wire                         m_axis_tready              ,// AXI Stream就绪信号
    output wire                         fifo_full                  ,// FIFO满信号
    output wire                         fifo_empty                 ,// FIFO空信号
    output wire        [   7:0]         fifo_out                   ,// FIFO数据输出
    output wire                         m_axis_tvalid               // AXI流传输有效信号
);

wire fifo_valid; // FIFO有效信号
wire [7:0] fifo_data; // FIFO数据
wire fifo_read; // FIFO读信号

// 实例化DVP接收器模块
dvp_receiver dvp_receiver_inst (
    .clk(clk),
    .rst(rst),
    .dvp_pclk(dvp_pclk),
    .dvp_href(dvp_href),
    .dvp_vsync(dvp_vsync),
    .dvp_data(dvp_data),
    .fifo_valid(fifo_valid), // FIFO有效信号
    .fifo_data(fifo_data)    // FIFO数据
);

// 实例化视频FIFO模块
fifo_video fifo_video_inst (
    .clk(clk),
    .rst(rst),
    .dvp_valid(fifo_valid), // DVP有效信号
    .dvp_data(fifo_data),   // DVP数据
    .fifo_full(fifo_full),  // FIFO满信号
    .fifo_empty(fifo_empty),// FIFO空信号
    .fifo_out(fifo_out),   // FIFO数据输出
    .fifo_read(fifo_read)   // FIFO读信号
);


wire [7:0] m_axis_tdata; // AXI流传输数据


// 实例化AXI流传输主模块
axi_stream_master axi_stream_master_inst (
    .clk(clk),
    .rst(rst),
    .fifo_empty(fifo_empty), // FIFO空信号
    .fifo_out(fifo_out),    // FIFO数据输出
    .dvp_vsync(dvp_vsync),
    .fifo_read(fifo_read),   // FIFO读信号
    .m_axis_tvalid(m_axis_tvalid), // AXI流传输有效信号
    .m_axis_tdata(m_axis_tdata),   // AXI流传输数据
    .m_axis_tready(m_axis_tready)   // AXI流传输就绪信号
);

// AXI DMA IP实例及其连接
// 注意：这部分通常在Vivado IP集成器中完成
// AXI DMA配置、连接和控制信号应在您的块设计中处理

endmodule

