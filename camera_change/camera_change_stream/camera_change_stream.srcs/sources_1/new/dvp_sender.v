`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/07/27 16:23:29
// Design Name: 
// Module Name: dvp_sender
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


module dvp_sender(
    input                               clk                        ,
    input                               rst                        ,
    input                               scale_valid                ,
    input              [  15:0]         scale_data                 ,
    input              [  15:0]         scale_x                    ,
    input              [  15:0]         scale_y                    ,
    input                               dvp_out_tready             ,
    input              [  15:0]         vout_xres                  ,
    input              [  15:0]         vout_yres                  ,

    output reg                          scale_ready                ,
    output reg                          dvp_out_tvalid             ,
    output wire        [  15:0]         dvp_data_out               ,
    output reg                          dvp_pclk_out               ,
    output reg                          dvp_href_out               ,
    output reg                          dvp_vsync_out               

    );

always @(posedge clk or posedge rst) begin
    if(rst) begin
        scale_ready=0;
        dvp_out_tvalid=0;
    end
    else begin 
        scale_ready=1;
        dvp_out_tvalid=1;
    end
end

wire [15:0] dvp_data_fifo;

parameter FIFO_DEPTH = 1024;

// FIFO存储器，存储16位数据，大小为FIFO_DEPTH
reg [15:0] fifo_mem [0:FIFO_DEPTH-1];
reg [15:0] fifo_x [0:FIFO_DEPTH-1];
reg [15:0] fifo_y [0:FIFO_DEPTH-1];
// 写指针，用于跟踪FIFO写入位置
reg [9:0] write_ptr = 0;
// 读指针，用于跟踪FIFO读取位置
reg [9:0] read_ptr = 0;
// FIFO计数器，记录当前存储的数据量
reg [9:0] fifo_count = 0;

// 将FIFO满信号设置为计数器等于FIFO深度
assign fifo_full = (fifo_count == FIFO_DEPTH);
// 将FIFO空信号设置为计数器为0
assign fifo_empty = (fifo_count == 0);
// FIFO数据输出连接到读指针指向的存储位置
assign dvp_data_fifo = fifo_mem[read_ptr+1];
assign dvp_data_out = fifo_mem[read_ptr+1];
wire [15:0] dvp_x_out=fifo_mem[read_ptr];
wire [15:0] dvp_y_out=fifo_mem[read_ptr];

reg clk_1pad;

always @(posedge clk or negedge rst ) begin
	if( rst) 
	clk_1pad<=0;
	else 
	clk_1pad=~clk_1pad;
end

    // 时钟上升沿或复位信号触发的always块
    always @(posedge clk_1pad or posedge rst) begin
        if (rst) begin
            // 复位时，重置所有寄存器
            write_ptr <= 0;
            fifo_count <= 0;
        end 
        else begin
            // 写操作
            if (scale_valid && !fifo_full) begin
                // 如果DVP数据有效且FIFO未满，写入数据
                fifo_mem[write_ptr] <= scale_data; // 存储16位数据
                fifo_x [write_ptr] <=scale_x;
                fifo_y [write_ptr] <=scale_y;
                write_ptr <= write_ptr + 1;
                fifo_count <= fifo_count + 1;
            end
        end
    end

reg count_en;

always @ (posedge clk_1pad or posedge rst ) begin 
    if( rst )
    count_en=0;
    else if(fifo_count>500)
    count_en=1;
end



    always @(posedge clk_1pad or posedge rst) begin
        if (rst) begin
            // 复位时，重置所有寄存器
            read_ptr <= 0;
            fifo_count <= 0;
        end else begin
            // 读操作
            if (!fifo_empty && count_en && dvp_href_out) begin
                // 增加读指针
                read_ptr <= read_ptr + 1;
                // 减少计数器
                fifo_count <= fifo_count - 1;
            end
        end
    end

// 确保写指针和读指针不会超出范围
    always @(*) begin
        if (write_ptr == FIFO_DEPTH) write_ptr = 0;
        if (read_ptr == FIFO_DEPTH) read_ptr = 0;
    end




// 内部信号
reg [31:0] h_count=0;             // 水平计数器
reg [31:0] v_count=0;             // 垂直计数器

// 生成帧时钟 (dvp_pclk_out)

always @(posedge clk_1pad ) begin
    if(count_en)
    dvp_pclk_out=clk_1pad;
end

// 生成行同步信号 (dvp_href_out)
always @(posedge clk_1pad or posedge rst) begin
    if (rst) begin
        dvp_href_out <= 0;
    end else begin
        if(dvp_vsync_out) begin
            h_count<=0;
            dvp_href_out<=0;
        end
        else if(h_count>=vout_xres) begin
            h_count<=0;
            dvp_href_out<=0;
        end
        else if(count_en) begin
            h_count<=h_count+1;
            dvp_href_out<=1;
    end
    end
end

// 生成帧同步信号 (dvp_vsync_out)
always @(posedge clk_1pad or posedge rst) begin
    if (rst) begin
        dvp_vsync_out <= 1;
    end else begin
        if(v_count>=(vout_yres*vout_xres + vout_xres)) begin
            v_count<=0;
            dvp_vsync_out<=1;
        end
        else if(count_en) begin
            v_count<=v_count+1; 
            dvp_vsync_out<=0;
        end
    end
end


endmodule
