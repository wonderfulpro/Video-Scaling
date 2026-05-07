`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/07/24 13:28:18
// Design Name: 
// Module Name: ram_ctrl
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


module	ram_ctrl(
    input                               vin_clk                    ,
    input                               frame_sync_n               ,
	input 								rst						   ,

    input              [16-1:0]         vin_dat                    ,//输入视频数据
    input                               vin_valid                  ,//输入视频数据有效
    input              [  15:0]         vin_x                      ,
    input              [  15:0]         vin_y                      ,
	input 			   [  15:0] 		vout_y					   ,
    input              [  15:0]         vin_xres                   ,
    input              [  15:0]         vin_yres                   ,

    input              [  15:0]         coordinate_x               ,
    input              [  15:0]         coordinate_y               ,
    output     reg     [  15:0]         doutbx                     ,
    output     reg     [  15:0]         doutbx1                    ,
    output     reg     [  15:0]         doutby                     ,
    output     reg     [  15:0]         doutby1                     
);


wire	[15:0]		ram_1 ;
wire	[15:0]		ram_2 ;
wire	[15:0]		ram_3 ;
wire	[15:0]		ram_4 ;
wire	[15:0]		ram_5 ;
wire	[15:0]		ram_6 ;


reg [1:0] ram_select; // 用于选择当前激活的RAM对
reg ram_en=0;

always @(vin_y or posedge rst) begin
	if(rst) 
	ram_select=2;
	else begin
		if(ram_select>=2) begin
			ram_select<=0;
		end
		else begin
    		ram_select <= ram_select + 1; // 切换到下一对RAM
			if(ram_select>=1) begin
				ram_en=1;
			end
			end
	end
end

reg [5:0] select_en;

always @(negedge vin_clk) begin
    case(ram_select)
        2'b00: begin
			select_en=6'b000011;
        end
        2'b01: begin
			select_en=6'b001100;
        end
        2'b10: begin
			select_en=6'b110000;
        end
        default: begin
           
        end
    endcase
end

wire [15:0] coordinate_x_1;
assign coordinate_x_1=(coordinate_x+1 >= vin_xres) ? vin_xres-1:coordinate_x+1;

reg [1:0] ram_read;

always @(vout_y or posedge rst ) begin
	if( rst) 
	ram_read=0;
	else begin
		if(ram_read>=2) begin
			ram_read<=0;
		end
		else begin
			ram_read<=ram_read+1;
		end
	end
end

reg [5:0] read_en=6'b111111;


line_buf line_ram1(
	.clk 		(vin_clk	),
	.reset 		(rst        ),

	.we			(select_en[0]),
	.waddren 	(1			),
	.waddr 		(vin_x		),
	.wdata_a 	(vin_dat	),

	.raddren	(1			),
	.re			(read_en[0] ),
	.raddr 		(coordinate_x),
	.rdata_b 	(ram_1		)
);

line_buf line_ram2(
	.clk 		(vin_clk	),
	.reset 		(rst        ),

	.we			(select_en[1]),
	.waddren 	(1			),
	.waddr 		(vin_x		),
	.wdata_a 	(vin_dat	),

	.raddren	(1			),
	.re			(read_en[1] ),
	.raddr 		(coordinate_x_1),
	.rdata_b 	(ram_2		)
);

line_buf line_ram3(
	.clk 		(vin_clk	),
	.reset 		(rst        ),

	.we			(select_en[2]),
	.waddren 	(1			),
	.waddr 		(vin_x		),
	.wdata_a 	(vin_dat	),

	.raddren	(1			),
	.re			(read_en[2] ),
	.raddr 		(coordinate_x),
	.rdata_b 	(ram_3		)
);

line_buf line_ram4(
	.clk 		(vin_clk	),
	.reset 		(rst        ),

	.we			(select_en[3]),
	.waddren 	(1			),
	.waddr 		(vin_x		),
	.wdata_a 	(vin_dat	),

	.raddren	(1			),
	.re			(read_en[3] ),
	.raddr 		(coordinate_x_1),
	.rdata_b 	(ram_4		)
);

line_buf line_ram5(
	.clk 		(vin_clk	),
	.reset 		(rst        ),

	.we			(select_en[4]),
	.waddren 	(1			),
	.waddr 		(vin_x		),
	.wdata_a 	(vin_dat	),

	.raddren	(1			),
	.re			(read_en[4] ),
	.raddr 		(coordinate_x),
	.rdata_b 	(ram_5		)
);

line_buf line_ram6(
	.clk 		(vin_clk	),
	.reset 		(rst        ),

	.we			(select_en[5]),
	.waddren 	(1			),
	.waddr 		(vin_x		),
	.wdata_a 	(vin_dat	),

	.raddren	(1			),
	.re			(read_en[5] ),
	.raddr 		(coordinate_x_1),
	.rdata_b 	(ram_6		)
);

reg vlk_1pad;

always @(negedge vin_clk or posedge rst) begin
	if(rst) 
	vlk_1pad=1;
	else
	vlk_1pad=~vlk_1pad;
end


always @(posedge vlk_1pad ) begin
	if(coordinate_y< vin_yres-1 ) begin
		case (ram_read)
			2'b00: begin
				doutbx  =ram_1;
				doutbx1 =ram_2;
				doutby  =ram_3;
				doutby1 =ram_4;	
			end 
			2'b01: begin
				doutbx  =ram_3;
				doutbx1 =ram_4;
				doutby  =ram_5;
				doutby1 =ram_6;	
			end 
			2'b10: begin
				doutbx  =ram_5;
				doutbx1 =ram_6;
				doutby  =ram_1;
				doutby1 =ram_2;	
			end 
		endcase
	end
	else begin
		case (ram_select)
			2'b00: begin
				doutbx  =ram_3;
				doutbx1 =ram_4;
				doutby  =ram_3;
				doutby1 =ram_4;	
			end 
			2'b01: begin
				doutbx  =ram_5;
				doutbx1 =ram_6;
				doutby  =ram_5;
				doutby1 =ram_6;	
			end 
			2'b10: begin
				doutbx  =ram_1;
				doutbx1 =ram_2;
				doutby  =ram_1;
				doutby1 =ram_2;	
			end 
		endcase
	end

end


endmodule