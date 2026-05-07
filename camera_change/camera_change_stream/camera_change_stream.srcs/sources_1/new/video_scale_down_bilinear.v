`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/07/24 13:19:52
// Design Name: 
// Module Name: video_scale_down_bilinear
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


module video_scale_down_bilinear(
    input                               vin_clk                    ,
    input                               dvp_scale_pclk             ,
    input                               rst_n                      ,
    input                               frame_sync_n               ,//输入视频帧同步复位，低有效
    input                               dvp_href_scale             ,
    input              [16-1:0]         vin_dat                    ,//输入视频数据
    input                               vin_valid                  ,//输入视频数据有效
    output reg                          vin_ready                  ,//输入准备好
    output             [16-1:0]         vout_dat                   ,//输出视频数据
    output wire        [  15:0]         vout_x                     ,
    output wire        [  15:0]         vout_y                     ,
    output                              vout_valid                 ,//输出视频数据有效
    input                               vout_ready                 ,//输出准备好
    input              [  15:0]         vin_xres                   ,//输入视频水平分辨率
    input              [  15:0]         vin_yres                   ,//输入视频垂直分辨率
    input              [  15:0]         vout_xres                  ,//输出视频水平分辨率
    input              [  15:0]         vout_yres                   //输出视频垂直分辨率
    );

	//wire	[15:0]		vout_x;		//输入视频水平计数
	//wire	[15:0]		vout_y;		//输入视频垂直计数
	wire	[15:0]		coordinate_x;
	wire	[15:0]		coordinate_y;
	wire	[16:0]		coefficient1;
	wire	[16:0]		coefficient2;
	wire	[16:0]		coefficient3;
	wire	[16:0]		coefficient4;
	wire	[15:0]		doutbx;
	wire	[15:0]		doutbx1;
	wire	[15:0]		doutby;
	wire	[15:0]		doutby1;

	///////////////////////////////////////////////////////////////////
	// 输入像素位置计数
	///////////////////////////////////////////////////////////////////
	reg	[15:0]		vin_x			= -1;	//输入视频水平计数
	reg	[15:0]		vin_y			= -1;	//输入视频垂直计数

	always@(posedge	dvp_scale_pclk)
	begin	//输入视频水平计数和垂直计数，按像素个数计数。
	 if (vin_valid == 1 && vout_ready == 1 && dvp_href_scale)begin		//当前输入视频数据有效
			if( vin_x < vin_xres -1 )begin						//vin_xres = 输入视频宽度
				vin_x	<= vin_x + 1;
			end
			else begin
				vin_x		<= 0;
				vin_y		<= vin_y + 1;
				if(vin_y >= vin_yres-1) 
				vin_y<=0;
			end
		end
	end	

	always @(posedge vin_clk or negedge rst_n) begin
	if(!rst_n) begin
		vin_x<=-1;
		vin_y<=-1;
	end //else
	// if(!frame_sync_n) begin
	// 	vin_x<=-1;
	// 	vin_y<=-1;
	// end 
	end


always @(posedge vin_clk or negedge rst_n) begin
	if(!rst_n) 
	vin_ready=0;
	else 
	vin_ready=1;
end


	//计算输出像素值
	bilinear_calculation ins_bilinear_calculation(
		.vin_clk			(vin_clk		),
		.rst_n				(rst_n			),
		.frame_sync_n		(frame_sync_n	),
		.dvp_pclk_scale 	(dvp_scale_pclk ),
		.vin_xres  			(vin_xres  		),
		.vin_x				(vin_x			),
		.vin_y				(vin_y			),
		.vout_x				(vout_x			),
		.vout_y				(vout_y			),
		.coordinate_x		(coordinate_x	),
		.coordinate_y		(coordinate_y	),
		.coefficient1		(coefficient1	),
		.coefficient2		(coefficient2	),
		.coefficient3		(coefficient3	),
		.coefficient4		(coefficient4	),
		.doutbx				(doutbx			),
		.doutbx1			(doutbx1		),
		.doutby				(doutby			),
		.doutby1			(doutby1		),
		.vout_xres			(vout_xres		),
		.vout_yres			(vout_yres		),
		.vout_dat			(vout_dat		),
		.vout_valid			(vout_valid		),
		.vout_ready			(vout_ready		)

	);



	//计算虚拟坐标
	virtual_coordinate ins_virtual_coordinate(
		.vin_clk			(vin_clk		),
		.frame_sync_n		(frame_sync_n	),
		.vin_xres			(vin_xres		),
		.vin_yres			(vin_yres		),
		.vout_xres			(vout_xres		),
		.vout_yres			(vout_yres		),
		.vout_x				(vout_x			),
		.vout_y				(vout_y			),
		.coordinate_x		(coordinate_x	),
		.coordinate_y		(coordinate_y	),
		.coefficient1		(coefficient1	),
		.coefficient2		(coefficient2	),
		.coefficient3		(coefficient3	),
		.coefficient4		(coefficient4	)
	);

	//行缓存
	ram_ctrl ins_ram_ctrl(
		.vin_clk			(vin_clk		),
		.frame_sync_n		(frame_sync_n	),
		.rst				(~rst_n			),
		.vin_dat			(vin_dat		),
		.vin_valid			(vin_valid		),
		.vin_x				(vin_x			),
		.vin_y				(vin_y			),
		.vout_y				(vout_y			),
		.vin_xres 			(vin_xres 		),
		.vin_yres 			(vin_yres 		),
		.coordinate_x		(coordinate_x	),
		.coordinate_y		(coordinate_y	),
		.doutbx				(doutbx			),
		.doutbx1			(doutbx1		),
		.doutby				(doutby			),
		.doutby1			(doutby1		) 
	);

endmodule
