`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/07/21 17:49:29
// Design Name: 
// Module Name: sim_tb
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


module sim_tb(

    );
  reg clk;
   reg rst;
   reg dvp_pclk;
   reg dvp_href;
   reg dvp_vsync;
   reg [15:0] dvp_data;
   wire [15:0] dvp_data_out;
   wire dvp_pclk_out;
   wire dvp_href_out;
   wire dvp_vsync_out;
   reg [15:0] vin_xres=1920;
   reg [15:0] vin_yres=1080;
   reg [15:0] vout_xres=1280;
   reg [15:0] vout_yres=720;
   reg dvp_in_tvalid;
   wire dvp_in_tready;
   wire dvp_out_tvalid;
   reg dvp_out_tready;

 top_module top_module(
    .clk                               (clk                       ),// 时钟输入
    .rst                               (rst                       ),// 复位输入
    .dvp_pclk                          (dvp_pclk                  ),// DVP像素时钟
    .dvp_href                          (dvp_href                  ),// DVP水平参考信号
    .dvp_vsync                         (dvp_vsync                 ),// DVP垂直同步信号
    .dvp_data                          (dvp_data                  ),// DVP数据输入（8位）
    .dvp_in_tvalid                     (dvp_in_tvalid             ),
    .vin_xres                          (vin_xres                  ),//输入分辨率
    .vin_yres                          (vin_yres                  ),//输入分辨率
    .vout_xres                         (vout_xres                 ),//输出分辨率
    .vout_yres                         (vout_yres                 ),//输出分辨率
    .dvp_out_tready                    (dvp_out_tready            ),
    .dvp_in_tready                     (dvp_in_tready             ),
    .dvp_data_out                      (dvp_data_out              ),//输出数据
    .dvp_pclk_out                      (dvp_pclk_out              ),//输出像素时钟
    .dvp_href_out                      (dvp_href_out              ),//输出的DVP水平参考信号
    .dvp_vsync_out                     (dvp_vsync_out             ),// DVP垂直同步信号
    .dvp_out_tvalid                    (dvp_out_tvalid            ) 
    );

     initial begin
       // Initialize signals
       clk = 0;
       rst = 0;
       dvp_pclk = 0;
       dvp_href = 0;
       dvp_vsync = 0;
       dvp_data = 0;
       dvp_in_tvalid=1;
       dvp_out_tready=1;

       rst = 1;
    #100;
       rst = 0;

   end

always begin 
clk=0;
#5;
clk=1;
#5;
end

reg clk_en=0;
reg [8:0] clk_count=0;

always @(posedge clk ) begin
  if(clk_count>100) begin
    clk_count<=clk_count;
    clk_en=1;
  end
  else begin 
    clk_count<=clk_count+1;
    clk_en=0;
  end
end


reg [15:0]a=1;

always @ (posedge clk) begin
  if(clk_en) begin
    dvp_vsync=1;
    #40;
    dvp_vsync=0;
    #20;
      repeat(1080) begin
        dvp_href=1;
          repeat(1920) begin
            dvp_pclk=1;
            dvp_data=a;

            #10;
            dvp_pclk=0;
            #10;
          end

            a=a+1;
            if(a>=1921) 
            a=1;
          


       dvp_href=0;
        #20;
      end

  end
end

endmodule
