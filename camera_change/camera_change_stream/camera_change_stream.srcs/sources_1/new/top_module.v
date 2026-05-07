`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/07/21 16:45:43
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


module top_module(
    input  wire                         clk                        ,// 时钟输入
    input  wire                         rst                        ,// 复位输入
    input  wire                         dvp_pclk                   ,// DVP像素时钟
    input  wire                         dvp_href                   ,// DVP水平参考信号
    input  wire                         dvp_vsync                  ,// DVP垂直同步信号
    input  wire        [  15:0]         dvp_data                   ,// DVP数据输入（8位）
    input  wire                         dvp_in_tvalid              ,//输入dvp的valid
    input  wire        [  15:0]         vin_xres                   ,//输入分辨率
    input  wire        [  15:0]         vin_yres                   ,//输入分辨率
    input  wire        [  15:0]         vout_xres                  ,//输出分辨率
    input  wire        [  15:0]         vout_yres                  ,//输出分辨率
    input  wire                         dvp_out_tready             ,//输出dvp的ready
    output wire                         dvp_in_tready              ,//输入dvp的ready
    output wire        [  15:0]         dvp_data_out               ,//输出数据
    output wire                         dvp_pclk_out               ,//输出像素时钟
    output wire                         dvp_href_out               ,//输出的DVP水平参考信号
    output wire                         dvp_vsync_out              ,// DVP垂直同步信号
    output wire                         dvp_out_tvalid              //输出dvp的valid
    );


wire                                    fifo_full                  ;// FIFO满信号
wire                                    fifo_empty                 ;//空
wire                                    fifo_valid                 ;// FIFO有效信号
wire                   [  15:0]         fifo_data_in               ;// FIFO数据
wire                   [  15:0]         fifo_data_out              ;// FIFO数据
wire                                    fifo_read                  ;// FIFO读信号

// 实例化DVP接收器模块
dvp_receiver dvp_receiver_inst (
    .clk                               (clk                       ),
    .rst                               (rst                       ),
    .dvp_pclk                          (dvp_pclk                  ),
    .dvp_href                          (dvp_href                  ),
    .dvp_vsync                         (dvp_vsync                 ),
    .dvp_data                          (dvp_data                  ),
    .dvp_in_tvalid                     (dvp_in_tvalid             ),
    .fifo_full                         (fifo_full                 ),
    .dvp_in_tready                     (dvp_in_tready             ),
    .fifo_valid                        (fifo_valid                ),// FIFO有效信号
    .fifo_data                         (fifo_data_in              ) // FIFO数据

);

wire                                    dvp_pclk_1                 ;
wire                                    dvp_href_1                 ;
wire                                    dvp_vsync_1                ;

// 实例化视频FIFO模块
fifo_video fifo_video_inst (
    .clk                               (clk                       ),
    .rst                               (rst                       ),
    .dvp_valid                         (fifo_valid                ),// DVP有效信号
    .dvp_data_in                       (fifo_data_in              ),// DVP数据
    .dvp_pclk                          (dvp_pclk                  ),
    .dvp_href                          (dvp_href                  ),
    .dvp_vsync                         (dvp_vsync                 ),
    .fifo_full                         (fifo_full                 ),// FIFO满信号
    .fifo_empty                        (fifo_empty                ),// FIFO空信号
    .fifo_data_out                     (fifo_data_out             ),// FIFO数据输出
    .dvp_pclk_1                        (dvp_pclk_1                ),
    .dvp_href_1                        (dvp_href_1                ),
    .dvp_vsync_1                       (dvp_vsync_1               ),
    .fifo_read                         (fifo_read                 ) // FIFO读信号
);

wire                                    m_axis_tvalid              ;
wire                   [  15:0]         m_axis_tdata=fifo_data_out ;// AXI流传输数据
wire                                    m_axis_tready              ;
wire                                    dvp_pclk_2                 ;
wire                                    dvp_href_2                 ;
wire                                    dvp_vsync_2                ;

// 实例化AXI流传输主模块
axi_stream_master axi_stream_master_inst (
    .clk                               (clk                       ),
    .rst                               (rst                       ),
    .fifo_empty                        (fifo_empty                ),// FIFO空信号
    .fifo_data_out                     (fifo_data_out             ),// FIFO数据输出
    .dvp_pclk_1                        (dvp_pclk_1                ),
    .dvp_href_1                        (dvp_href_1                ),
    .dvp_vsync_1                       (dvp_vsync_1               ),
    .dvp_href                          (dvp_href                  ),
    .fifo_read                         (fifo_read                 ),// FIFO读信号
    .m_axis_tvalid                     (m_axis_tvalid             ),// AXI流传输有效信号
    .m_axis_tdata                      (m_axis_tdata              ),// AXI流传输数据
    .dvp_pclk_2                        (dvp_pclk_2                ),
    .dvp_href_2                        (dvp_href_2                ),
    .dvp_vsync_2                       (dvp_vsync_2               ),
    .m_axis_tready                     (m_axis_tready             ) // AXI流传输就绪信号
);

wire                                    s_axi_tvalid               ;
wire                   [  15:0]         s_axi_data                 ;
wire                                    s_axi_tready               ;
wire                                    dvp_pclk_in                ;
wire                                    dvp_href_in                ;
wire                                    dvp_vsync_in               ;

dma_storage dma_storage_uut(
    .clk                               (clk                       ),
    .rst                               (rst                       ),
    .s_dma_tvalid                      (m_axis_tvalid             ),
    .s_dma_data                        (m_axis_tdata              ),
    .s_dma_pclk                        (dvp_pclk_2                ),
    .s_dma_href                        (dvp_href_2                ),
    .s_dma_vsync                       (dvp_vsync_2               ),
    .m_dma_ready                       (s_axi_tready              ),
    .s_dma_tready                      (m_axis_tready             ),
    .m_dma_tvalid                      (s_axi_tvalid              ),
    .m_dma_data                        (s_axi_data                ),
    .m_dma_pclk                        (dvp_pclk_in               ),
    .m_dma_href                        (dvp_href_in               ),
    .m_dma_vsync                       (dvp_vsync_in              ) 
);

// FIFO接口信号
wire                                    fifo_change_write, fifo_change_read;
wire                   [  15:0]         fifo_change_data_in,fifo_change_data_out;
wire                                    fifo_change_empty, fifo_change_full;


// 实例化AXI DMA读取器模块
axi_dma_reader axi_dma_reader_inst (
    .clk                               (clk                       ),
    .rst                               (rst                       ),
    .s_axi_tvalid                      (s_axi_tvalid              ),
    .fifo_change_full                  (fifo_change_full          ),
    .s_axi_tready                      (s_axi_tready              ),
    .s_axi_data                        (s_axi_data                ),
    .fifo_change_write                 (fifo_change_write         ),
    .fifo_change_data_in               (fifo_change_data_in       )
);

wire                                    dvp_pclk_3                 ;
wire                                    dvp_href_3                 ;
wire                                    dvp_vsync_3                ;

wire count_en;

fifo_change fifo_change_inst(
    .clk                               (clk                       ),
    .rst                               (rst                       ),
    .fifo_change_write                 (fifo_change_write         ),
    .fifo_change_data_in               (fifo_change_data_in       ),
    .dvp_pclk_in                       (dvp_pclk_in               ),
    .dvp_href_in                       (dvp_href_in               ),
    .dvp_vsync_in                      (dvp_vsync_in              ),
    .fifo_change_read                  (fifo_change_read          ),
    .fifo_change_data_out              (fifo_change_data_out      ),
    .dvp_pclk_3                        (dvp_pclk_3                ),
    .dvp_href_3                        (dvp_href_3                ),
    .dvp_vsync_3                       (dvp_vsync_3               ),
    .fifo_change_empty                 (fifo_change_empty         ),
    .fifo_change_full                  (fifo_change_full          ),
    .count_en                          (count_en                  ) 
);

wire [15:0] scale_data;
wire [15:0] scale_x;
wire [15:0] scale_y;

wire scale_valid;
wire scale_ready;

video_scale_down_bilinear video_scale_down_bilinear_inst
(
    .vin_clk                           (clk                       ),
    .dvp_scale_pclk                    (dvp_pclk_3                ),
    .rst_n                             (!rst                      ),
    .frame_sync_n                      (!dvp_vsync_3              ),//输入视频帧同步复位，低有效
    .dvp_href_scale                    (dvp_href_3                ),
    .vin_dat                           (fifo_change_data_out      ),//输入视频数据
    .vin_valid                         (count_en                  ),//输入视频数据有效
    .vin_ready                         (fifo_change_read          ),//输入准备好
    .vout_dat                          (scale_data                ),//输出视频数据
    .vout_x                            (scale_x                   ),
    .vout_y                            (scale_y                   ),
    .vout_valid                        (scale_valid               ),//输出视频数据有效
    .vout_ready                        (scale_ready               ),//输出准备好
    .vin_xres                          (vin_xres                  ),//输入视频水平分辨率
    .vin_yres                          (vin_yres                  ),//输入视频垂直分辨率
    .vout_xres                         (vout_xres                 ),//输出视频水平分辨率
    .vout_yres                         (vout_yres                 ) //输出视频垂直分辨率
    );

dvp_sender dvp_sender_inst
(
    .clk                               (clk                       ),
    .rst                               (rst                       ),
    .scale_valid                       (scale_valid               ),
    .scale_data                        (scale_data                ),
    .scale_x                           (scale_x                   ), 
    .scale_y                           (scale_y                   ), 
    .dvp_out_tready                    (dvp_out_tready            ),
    .vout_xres                         (vout_xres                 ),
    .vout_yres                         (vout_yres                 ),
    .scale_ready                       (scale_ready               ),
    .dvp_out_tvalid                    (dvp_out_tvalid            ),
    .dvp_data_out                      (dvp_data_out              ),
    .dvp_pclk_out                      (dvp_pclk_out              ),
    .dvp_href_out                      (dvp_href_out              ),
    .dvp_vsync_out                     (dvp_vsync_out             ) 

);



endmodule


