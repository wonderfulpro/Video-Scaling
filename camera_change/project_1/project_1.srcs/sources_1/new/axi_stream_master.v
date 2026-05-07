`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/07/16 16:54:25
// Design Name: 
// Module Name: axi_stream_master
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


module axi_stream_master (
    input  wire                         clk                        ,// 时钟输入
    input  wire                         rst                        ,// 复位输入
    input  wire                         fifo_empty                 ,// FIFO空信号
    input  wire        [   7:0]         fifo_out                   ,// FIFO数据输出
    input  wire                         dvp_vsync                  ,//DVP垂直同步信号
    output wire                         fifo_read                  ,// FIFO读使能信号
    output wire                         m_axis_tvalid              ,// AXI Stream有效信号
    output wire        [   7:0]         m_axis_tdata               ,// AXI Stream数据
    input  wire                         m_axis_tready               // AXI Stream就绪信号
);

// 寄存器，用于存储FIFO读使能状态
reg fifo_read_reg;
// 寄存器，用于存储AXI Stream有效信号状态
reg m_axis_tvalid_reg;

// 将FIFO读使能信号输出连接到寄存器
assign fifo_read = fifo_read_reg;
// 将AXI Stream有效信号输出连接到寄存器
assign m_axis_tvalid = m_axis_tvalid_reg;
// 将AXI Stream数据输出直接连接到FIFO数据输出
assign m_axis_tdata = fifo_out;

reg dvp_vsync_n;
always @(negedge dvp_vsync or posedge rst) begin
    if(rst) 
        dvp_vsync_n=0;
    else 
        dvp_vsync_n=1;
    

end


// 时钟上升沿或复位信号触发的always块
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // 复位时，清零所有寄存器
        fifo_read_reg <= 0;
        m_axis_tvalid_reg <= 0;
    end else begin
        // 当FIFO不为空且AXI Stream就绪时，启动FIFO读和设置AXI Stream有效信号
        if (!fifo_empty && m_axis_tready  ) begin
            m_axis_tvalid_reg <= 1;
            if(dvp_vsync_n)
            fifo_read_reg <= 1;
        end else begin
            // 否则，清除FIFO读使能和AXI Stream有效信号
            fifo_read_reg <= 0;
            m_axis_tvalid_reg <= 0;
        end
    end
end

endmodule
