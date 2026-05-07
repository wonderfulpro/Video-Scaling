`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/07/24 13:25:38
// Design Name: 
// Module Name: bilinear_calculation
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


module bilinear_calculation(
	input 				vin_clk,
	input				rst_n,
	input				frame_sync_n,
	input  				dvp_pclk_scale,
	input 	[15:0] 		vin_xres,

	input	[15:0]		vin_x,
	input	[15:0]		vin_y,
	output	reg	[15:0]	vout_x,	
	output	reg	[15:0]	vout_y,	

	input	[15:0]		coordinate_x,
	input	[15:0]		coordinate_y,
	input	[16:0]		coefficient1,
	input	[16:0]		coefficient2,
	input	[16:0]		coefficient3,
	input	[16:0]		coefficient4,
	input	[15:0]		doutbx,
	input	[15:0]		doutbx1,
	input	[15:0]		doutby,
	input	[15:0]		doutby1,

	input	[15:0]		vout_xres,			//输出视频水平分辨率
	input	[15:0]		vout_yres,			//输出视频垂直分辨率
	output	reg	[15:0]	vout_dat,
	output	reg			vout_valid,
	input               vout_ready
);
wire [47:0]	vin_r1 = coefficient1*coefficient3*doutbx[15:11];
wire [47:0]	vin_r2 = coefficient2*coefficient3*doutbx1[15:11];
wire [47:0]	vin_r3 = coefficient1*coefficient4*doutby[15:11];
wire [47:0]	vin_r4 = coefficient2*coefficient4*doutby1[15:11];

wire [47:0]	vin_g1 = coefficient1*coefficient3*doutbx[10:5];
wire [47:0]	vin_g2 = coefficient2*coefficient3*doutbx1[10:5];
wire [47:0]	vin_g3 = coefficient1*coefficient4*doutby[10:5];
wire [47:0]	vin_g4 = coefficient2*coefficient4*doutby1[10:5];

wire [47:0]	vin_b1 = coefficient1*coefficient3*doutbx[4:0];
wire [47:0]	vin_b2 = coefficient2*coefficient3*doutbx1[4:0];
wire [47:0]	vin_b3 = coefficient1*coefficient4*doutby[4:0];
wire [47:0]	vin_b4 = coefficient2*coefficient4*doutby1[4:0];

wire [47:0] reg_r = vin_r1 + vin_r2 + vin_r3 + vin_r4;
wire [47:0] reg_g = vin_g1 + vin_g2 + vin_g3 + vin_g4;
wire [47:0] reg_b = vin_b1 + vin_b2 + vin_b3 + vin_b4;


reg href_en;
reg [17:0] pclk_count;


always @(posedge vin_x or negedge rst_n or negedge vin_x) begin
	if(!rst_n) begin
		href_en=0;
		pclk_count=0;
	end
	else begin
		if(pclk_count> 2*vin_xres ) begin
			pclk_count<=pclk_count;
			href_en=1;
		end
		else begin
			pclk_count<=pclk_count+1;
			href_en<=0;
		end
	end

end


always@(posedge vin_clk)begin
	if(  ~rst_n)begin
		vout_valid <= 0;
		vout_dat <= 16'hFF00;
	end
	else begin
		//if((coordinate_x + 1 <= vin_x && coordinate_y + 1 <= vin_y) || (coordinate_y +2 <= vin_y))begin
			if(href_en) begin
			vout_valid <= 1;
			if(vout_ready)
			vout_dat <= {reg_r[36:32],	reg_g[37:32],reg_b[36:32]};
			end
		//end
		else begin
			vout_valid <= 0;
			vout_dat <= 16'hFF00;
		end
	end
end


reg clk_1pad;

always @(posedge vin_clk or negedge rst_n ) begin
	if(! rst_n) 
	clk_1pad<=0;
	else 
	clk_1pad=~clk_1pad;
end


always@(posedge clk_1pad or negedge rst_n)begin
	if(!rst_n)begin
		vout_x <= 0;
		vout_y <= 0;
	end
	else if (vout_valid && vout_ready)begin		//当前输入视频数据有效
		if( vout_x < vout_xres -1 )begin						//vin_xres = 输入视频宽度
			vout_x	<= vout_x + 1;
		end
		else begin
			vout_x		<= 0;
			vout_y		<= vout_y + 1;
			if(vout_y >= vout_yres-1) 
			vout_y<=0;
		end
	end
end
endmodule