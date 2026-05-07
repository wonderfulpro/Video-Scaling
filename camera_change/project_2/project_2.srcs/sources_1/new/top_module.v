`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/07/16 17:22:33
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
////////////////////////////////////////////////////////////////////////////////

module top_module (
    input wire clk,
    input wire rst,
    input wire frame_sync_n,
    input wire [15:0] vin_xres,
    input wire [15:0] vin_yres,
    input wire [15:0] vout_xres,
    input wire [15:0] vout_yres,
    output wire [15:0] dvp_data,
    output wire dvp_valid,
    output wire dvp_href,
    output wire dvp_vsync
);

// AXI DMA读取器接口信号
wire m_axis_tvalid, m_axis_tready;
wire [15:0] m_axis_tdata;
// FIFO接口信号
wire fifo_write, fifo_read;
wire [15:0] fifo_din, fifo_dout;
wire fifo_empty, fifo_full;
// 视频缩放器接口信号
wire vout_valid, vout_ready;

// 实例化AXI DMA读取器模块
axi_dma_reader axi_dma_reader_inst (
    .clk(clk),
    .rst(rst),
    .m_axis_tready(m_axis_tready),
    .m_axis_tvalid(m_axis_tvalid),
    .m_axis_tdata(m_axis_tdata),
    .fifo_write(fifo_write),
    .fifo_data(fifo_din)
);

// 实例化FIFO视频模块
fifo_video fifo_video_inst (
    .clk(clk),
    .rst(rst),
    .write_en(fifo_write),
    .din(fifo_din),
    .read_en(fifo_read),
    .dout(fifo_dout),
    .empty(fifo_empty),
    .full(fifo_full)
);

// 实例化视频缩放器模块
video_scale_down_bilinear video_scale_down_bilinear_inst (
    .vin_clk(clk),
    .rst_n(~rst), // 复位信号的反相
    .frame_sync_n(frame_sync_n),
    .vin_dat(fifo_dout),
    .vin_valid(!fifo_empty),
    .vin_ready(fifo_read),
    .vout_dat(vout_dat),
    .vout_valid(vout_valid),
    .vout_ready(vout_ready),
    .vin_xres(vin_xres),
    .vin_yres(vin_yres),
    .vout_xres(vout_xres),
    .vout_yres(vout_yres)
);

// 实例化DVP发送器模块
dvp_sender dvp_sender_inst (
    .clk(clk),
    .rst(rst),
    .vin_dat(vout_dat),
    .vin_valid(vout_valid),
    .dvp_data(dvp_data),
    .dvp_valid(dvp_valid),
    .dvp_href(dvp_href),
    .dvp_vsync(dvp_vsync)
);

endmodule