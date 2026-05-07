`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/07/21 17:03:24
// Design Name: 
// Module Name: fifo_video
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


module fifo_video(
    input  wire                         clk                        ,// 时钟输入
    input  wire                         rst                        ,// 复位输入
    input  wire                         dvp_valid                  ,// DVP数据有效信号
    input  wire        [  15:0]         dvp_data_in                ,// DVP数据输入（8位）
    input  wire                         dvp_pclk                   ,
    input  wire                         dvp_href                   ,
    input  wire                         dvp_vsync                  ,
    output wire                         fifo_full                  ,// FIFO满信号
    output wire                         fifo_empty                 ,// FIFO空信号
    output wire        [  15:0]         fifo_data_out              ,// FIFO数据输出
    output wire                         dvp_pclk_1                 ,
    output wire                         dvp_href_1                 ,
    output wire                         dvp_vsync_1                ,
    input  wire                         fifo_read                   
    );



    // FIFO深度，定义为1024
    parameter FIFO_DEPTH = 1024; 

    // FIFO存储器，存储8位数据，大小为FIFO_DEPTH
    reg [15:0] fifo_mem [0:FIFO_DEPTH-1]; 
    reg  fifo_pclk [0:FIFO_DEPTH-1]; 
    reg  fifo_href [0:FIFO_DEPTH-1]; 
    reg  fifo_vsync [0:FIFO_DEPTH-1]; 
    // 写指针，用于跟踪FIFO写入位置
    reg [15:0] write_ptr = 0; 
    // 读指针，用于跟踪FIFO读取位置
    reg [15:0] read_ptr = 0;  
    // FIFO计数器，记录当前存储的数据量
    reg [15:0] fifo_count = 0; 

    // 将FIFO满信号设置为计数器等于FIFO深度
    assign fifo_full = (fifo_count == FIFO_DEPTH);
    // 将FIFO空信号设置为计数器为0
    assign fifo_empty = (fifo_count == 0);
    // FIFO数据输出连接到读指针指向的存储位置
    assign fifo_data_out = fifo_mem[read_ptr];
assign dvp_pclk_1     =fifo_pclk [read_ptr];
assign dvp_href_1     =fifo_href [read_ptr];
assign dvp_vsync_1    =fifo_vsync[read_ptr];


    // 时钟上升沿或复位信号触发的always块
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // 复位时，重置所有寄存器
            write_ptr <= 0;
            fifo_count <= 0;
        end 
        else begin
            // 写操作
            if (dvp_valid && !fifo_full ) begin
                // 如果DVP数据有效且FIFO未满，写入数据
                fifo_mem[write_ptr] <= dvp_data_in;
                fifo_pclk[write_ptr] <= dvp_pclk;
                fifo_href[write_ptr] <= dvp_href;
                fifo_vsync[write_ptr] <= dvp_vsync;
                // 增加写指针
                write_ptr <= write_ptr + 1;
                // 增加计数器
                fifo_count <= fifo_count + 1;
            end

        end
    end

reg count_en;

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
            if (!fifo_empty && fifo_read && count_en) begin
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
