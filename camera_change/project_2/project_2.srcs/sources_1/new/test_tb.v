`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/07/18 14:14:33
// Design Name: 
// Module Name: test_tb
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


module test_tb(

    );
    // 输入信号
    reg clk;
    reg rst;
    reg frame_sync_n;
    reg [15:0] vin_xres;
    reg [15:0] vin_yres;
    reg [15:0] vout_xres;
    reg [15:0] vout_yres;

    // DVP输出信号
    wire [15:0] dvp_data;
    wire dvp_valid;
    wire dvp_href;
    wire dvp_vsync;

    // 实例化顶层模块
    top_level_module uut (
        .clk(clk),
        .rst(rst),
        .frame_sync_n(frame_sync_n),
        .vin_xres(vin_xres),
        .vin_yres(vin_yres),
        .vout_xres(vout_xres),
        .vout_yres(vout_yres),
        .dvp_data(dvp_data),
        .dvp_valid(dvp_valid),
        .dvp_href(dvp_href),
        .dvp_vsync(dvp_vsync)
    );

    // 时钟生成
    always #5 clk = ~clk; // 100MHz时钟周期为10ns

    initial begin
        // 初始化输入信号
        clk = 0;
        rst = 1;
        frame_sync_n = 1;
        vin_xres = 640; // 输入分辨率 640x480
        vin_yres = 480;
        vout_xres = 320; // 输出分辨率 320x240
        vout_yres = 240;

        // 复位
        #20 rst = 0;

        // 模拟帧同步信号
        #100 frame_sync_n = 0; // 帧开始
        #20 frame_sync_n = 1;  // 帧结束

        // 运行一段时间
        #10000;

        // 结束仿真
       // $stop;
    end

    // 监控DVP输出信号
    // initial begin
    //     $monitor("Time: %0t | DVP Data: %h | Valid: %b | HREF: %b | VSYNC: %b", $time, dvp_data, dvp_valid, dvp_href, dvp_vsync);
    // end
endmodule
