`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/07/22 15:31:34
// Design Name: 
// Module Name: fifo_change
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


module fifo_change(
    input  wire                         clk                        ,// 时钟输入
    input  wire                         rst                        ,// 复位输入
    input  wire                         fifo_change_write          ,// 写使能
    input  wire        [  15:0]         fifo_change_data_in        ,// 数据输入
    input  wire                         dvp_pclk_in                ,
    input  wire                         dvp_href_in                ,
    input  wire                         dvp_vsync_in               ,
    input  wire                         fifo_change_read           ,// 读使能
    output wire        [  15:0]         fifo_change_data_out       ,// 数据输出
    output wire                         dvp_pclk_3                 ,
    output wire                         dvp_href_3                 ,
    output wire                         dvp_vsync_3                ,
    output wire                         fifo_change_empty          ,// FIFO空信号
    output wire                         fifo_change_full           ,// FIFO满信号
    output reg                          count_en                    
);




    // FIFO深度
parameter FIFO_DEPTH = 1024;

// FIFO存储器，存储16位数据，大小为FIFO_DEPTH
reg [15:0] fifo_mem [0:FIFO_DEPTH-1];
    reg  fifo_pclk [0:FIFO_DEPTH-1]; 
    reg  fifo_href [0:FIFO_DEPTH-1]; 
    reg  fifo_vsync [0:FIFO_DEPTH-1]; 
// 写指针，用于跟踪FIFO写入位置
reg [9:0] write_ptr = 0;
// 读指针，用于跟踪FIFO读取位置
reg [9:0] read_ptr = 0;
// FIFO计数器，记录当前存储的数据量
reg [9:0] fifo_count = 0;

// 将FIFO满信号设置为计数器等于FIFO深度
assign fifo_change_full = (fifo_count == FIFO_DEPTH);
// 将FIFO空信号设置为计数器为0
assign fifo_change_empty = (fifo_count == 0);
// FIFO数据输出连接到读指针指向的存储位置
assign fifo_change_data_out = fifo_mem[read_ptr];
assign dvp_pclk_3     =fifo_pclk [read_ptr];
assign dvp_href_3     =fifo_href [read_ptr];
assign dvp_vsync_3    =fifo_vsync[read_ptr];

    // 时钟上升沿或复位信号触发的always块
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // 复位时，重置所有寄存器
            write_ptr <= 0;
            fifo_count <= 0;
        end 
        else begin
            // 写操作
            if (fifo_change_write && !fifo_change_full) begin
                // 如果DVP数据有效且FIFO未满，写入数据
                fifo_mem[write_ptr] <= fifo_change_data_in; // 存储16位数据
                fifo_pclk[write_ptr] <= dvp_pclk_in;
                fifo_href[write_ptr] <= dvp_href_in;
                fifo_vsync[write_ptr] <= dvp_vsync_in;
                write_ptr <= write_ptr + 1;
                fifo_count <= fifo_count + 1;
            end
        end
    end


always @ (posedge clk or posedge rst ) begin 
    if( rst )
    count_en=0;
    else if(fifo_count>500)
    count_en=1;
end



    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // 复位时，重置所有寄存器
            read_ptr <= 0;
            fifo_count <= 0;
        end else begin
            // 读操作
            if (!fifo_change_empty && fifo_change_read && count_en) begin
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


endmodule