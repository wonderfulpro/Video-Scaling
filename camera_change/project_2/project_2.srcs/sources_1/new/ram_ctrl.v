module	ram_ctrl(
	input							vin_clk,
	input							frame_sync_n,

	input	[16-1:0]				vin_dat,			//输入视频数据
	input							vin_valid,			//输入视频数据有效
	input	[15:0]					vin_x,
	input	[15:0]					vin_y,

	input	[15:0]					coordinate_x,
	input	[15:0]					coordinate_y,
	output	[15:0]					doutbx,
	output	[15:0]					doutbx1,
	output	[15:0]					doutby,
	output	[15:0]					doutby1
);

wire	odd_valid = (vin_y[0] == 1)?vin_valid:0;
wire	even_valid = (vin_y[0] == 0)?vin_valid:0;

wire	[15:0]		odd;
wire	[15:0]		odd1;
wire	[15:0]		even;
wire	[15:0]		even1;
assign	doutbx	= (coordinate_y[0] == 1)?odd:even;
assign	doutbx1	= (coordinate_y[0] == 1)?odd1:even1;
assign	doutby	= (coordinate_y[0] == 1)?even:odd;
assign	doutby1	= (coordinate_y[0] == 1)?even1:odd1;

line_buf line_odd(
	.clk 		(vin_clk	),
	.reset 		(~frame_sync_n),

	.waddren 	(1			),
	.we 		(odd_valid	),
	.waddr 		(vin_x		),
	.wdata_a 	(vin_dat	),

	
	.raddren 	(1			),
	.re 		(1			),
	.raddr 		(coordinate_x),
	.rdata_b 	(odd		)
);

line_buf line_odd1(
	.clk 		(vin_clk	),
	.reset 		(~frame_sync_n),

	.waddren 	(1			),
	.we 		(odd_valid	),
	.waddr 		(vin_x		),
	.wdata_a 	(vin_dat	),

	
	.raddren 	(1			),
	.re 		(1			),
	.raddr 		(coordinate_x + 1),
	.rdata_b 	(odd1		)
);

line_buf line_even(
	.clk 		(vin_clk	),
	.reset 		(~frame_sync_n),

	.waddren 	(1			),
	.we 		(even_valid	),
	.waddr 		(vin_x		),
	.wdata_a 	(vin_dat	),

	
	.raddren 	(1			),
	.re 		(1			),
	.raddr 		(coordinate_x),
	.rdata_b 	(even		)
);

line_buf line_even1(
	.clk 		(vin_clk	),
	.reset 		(~frame_sync_n),

	.waddren 	(1			),
	.we 		(even_valid	),
	.waddr 		(vin_x		),
	.wdata_a 	(vin_dat	),

	
	.raddren 	(1			),
	.re 		(1			),
	.raddr 		(coordinate_x + 1),
	.rdata_b 	(even1		)
);




endmodule