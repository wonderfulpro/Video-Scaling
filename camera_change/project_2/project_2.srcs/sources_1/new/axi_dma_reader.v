`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/07/16 17:23:19
// Design Name: 
// Module Name: axi_dma_reader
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

module axi_dma_reader (
    input wire clk,            // 时钟输入
    input wire rst,            // 复位输入
    input wire m_axis_tready,  // AXI Stream就绪信号
    output wire m_axis_tvalid, // AXI Stream有效信号
    output wire [15:0] m_axis_tdata, // AXI Stream数据
    output wire fifo_write,    // FIFO写使能信号
    output wire [15:0] fifo_data // 写入FIFO的数据
);

// 寄存器，用于模拟数据计数器
reg [15:0] data_counter;

// 当AXI Stream有效且就绪时，触发FIFO写入
assign fifo_write = m_axis_tvalid && m_axis_tready;


////////////////////////////////////////////////////////////////////////////
// FIFO写入数据为数据计数器的值
assign fifo_data = data_counter;
// AXI Stream有效信号始终为高
assign m_axis_tvalid = 1'b1;


//////////////////////////////////////////////////////////////////////////////
// AXI Stream数据为数据计数器的值
assign m_axis_tdata = data_counter;

// 时钟上升沿或复位信号触发的always块
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // 复位时，数据计数器清零
        data_counter <= 0;
    end else if (m_axis_tready) begin
        // 当AXI Stream就绪时，数据计数器递增
        data_counter <= data_counter + 1;
    end
end

endmodule