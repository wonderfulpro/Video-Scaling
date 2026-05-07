`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/07/21 17:15:11
// Design Name: 
// Module Name: dma_storage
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
module dma_storage(
    input                               clk,       // 时钟信号
    input                               rst,       // 复位信号
    input                               s_dma_tvalid, // 源DMA传输有效信号
    input              [  15:0]         s_dma_data, // 源DMA数据
    input                               s_dma_pclk, // 源DMA像素时钟信号
    input                               s_dma_href, // 源DMA水平同步信号
    input                               s_dma_vsync, // 源DMA垂直同步信号
    input                               m_dma_ready, // 目的DMA准备就绪信号
    output reg                          s_dma_tready, // 源DMA传输就绪信号
    output reg                          m_dma_tvalid, // 目的DMA传输有效信号
    output reg         [  15:0]         m_dma_data, // 目的DMA数据
    output reg                          m_dma_pclk, // 目的DMA像素时钟信号
    output reg                          m_dma_href, // 目的DMA水平同步信号
    output reg                          m_dma_vsync // 目的DMA垂直同步信号
);
parameter DEPTH = 10000; // 存储深度

// 内存定义用于数据和附加信号
reg [15:0] mem_data[0:DEPTH-1]; // 数据内存
reg        mem_pclk[0:DEPTH-1]; // pclk内存
reg        mem_href[0:DEPTH-1]; // href内存
reg        mem_vsync[0:DEPTH-1]; // vsync内存

// 指针定义
reg [15:0] wr_ptr; // 写指针
reg [15:0] rd_ptr; // 读指针
reg [15:0] count; // 计数器
parameter countpri=10;

// 新的寄存器用于启用同时读写
reg count_en;

// 状态定义
localparam [1:0] IDLE = 2'b00,
                  WRITE = 2'b01,
                  READ = 2'b10,
                  WRITE_READ = 2'b11; // 新的状态用于同时读写

reg [1:0] state, next_state;

// 状态寄存器
always @(posedge clk or posedge rst) begin
    if (rst) begin
        state <= IDLE;
    end else begin
        state <= next_state;
    end
end

// 状态转换逻辑
always @(*) begin
    case (state)
        IDLE: begin
            if (count_en) begin
                next_state = (s_dma_tvalid && m_dma_ready) ? WRITE_READ :
                             (s_dma_tvalid) ? WRITE :
                             (m_dma_ready) ? READ : IDLE;
            end else begin
                next_state = (s_dma_tvalid && (count < DEPTH+countpri)) ? WRITE :
                             (m_dma_ready && (count > countpri)) ? READ : IDLE;
            end
        end
        WRITE: begin
            if (count_en) begin
                next_state = (s_dma_tvalid && m_dma_ready) ? WRITE_READ : WRITE;
            end else begin
                next_state = (m_dma_ready && (count >= DEPTH+countpri)) ? READ : WRITE;
            end
        end
        READ: begin
            if (count_en) begin
                next_state = (s_dma_tvalid && m_dma_ready) ? WRITE_READ : READ;
            end else begin
                next_state = (s_dma_tvalid && (count <= countpri)) ? WRITE : READ;
            end
        end
        WRITE_READ: begin
            next_state = (s_dma_tvalid && m_dma_ready) ? WRITE_READ : 
                         (s_dma_tvalid) ? WRITE : 
                         (m_dma_ready) ? READ : IDLE;
        end
        default: begin
            next_state = IDLE;
        end
    endcase
end

// 计数器使能逻辑
always @(posedge clk or posedge rst) begin
    if (rst) begin
        count_en <= 0;
    end else if (count > 5000) begin
        count_en <= 1;
    end
end

// 状态输出逻辑与附加信号处理
always @(posedge clk) begin
    if (rst) begin
        s_dma_tready <= 0;
        m_dma_tvalid <= 0;
        m_dma_data <= 0;
        // 重置附加信号寄存器
        m_dma_pclk <= 0;
        m_dma_href <= 0;
        m_dma_vsync <= 0;
        count <= countpri;
        wr_ptr <= 0;
        rd_ptr <= 0;
    end else begin
        case (state)
            IDLE: begin
                s_dma_tready <= (count < DEPTH+countpri);
                m_dma_tvalid <= 0; // 在IDLE状态下没有有效数据
            end
            WRITE: begin
                if (s_dma_tvalid) begin
                    // 写入数据和附加信号
                    mem_data[wr_ptr] <= s_dma_data;
                    mem_pclk[wr_ptr] <= s_dma_pclk;
                    mem_href[wr_ptr] <= s_dma_href;
                    mem_vsync[wr_ptr] <= s_dma_vsync;
                    wr_ptr <= wr_ptr + 1;
                    count <= count + 1;
                    s_dma_tready <= (count < DEPTH+countpri) && s_dma_tvalid;
                end
            end
            READ: begin
                if (m_dma_ready) begin
                    // 读取数据和附加信号
                    m_dma_data <= mem_data[rd_ptr];
                    m_dma_pclk <= mem_pclk[rd_ptr];
                    m_dma_href <= mem_href[rd_ptr];
                    m_dma_vsync <= mem_vsync[rd_ptr];
                    rd_ptr <= rd_ptr + 1;
                    count <= count - 1;
                    m_dma_tvalid <= (count >= countpri) && m_dma_ready; // 确保计数器不变成负数
                end
            end
            WRITE_READ: begin
                if (s_dma_tvalid && m_dma_ready) begin
                    // 同时写入和读取
                    mem_data[wr_ptr] <= s_dma_data;
                    mem_pclk[wr_ptr] <= s_dma_pclk;
                    mem_href[wr_ptr] <= s_dma_href;
                    mem_vsync[wr_ptr] <= s_dma_vsync;
                    wr_ptr <= wr_ptr + 1;
                    s_dma_tready <= (count < DEPTH+countpri) && s_dma_tvalid;
                    m_dma_data <= mem_data[rd_ptr];
                    m_dma_pclk <= mem_pclk[rd_ptr];
                    m_dma_href <= mem_href[rd_ptr];
                    m_dma_vsync <= mem_vsync[rd_ptr];
                    rd_ptr <= rd_ptr + 1;
                    m_dma_tvalid <= (count >= countpri) && m_dma_ready;
                    count <= count; // 计数器保持不变
                end
            end
            default: begin
                // 保持默认值，不改变现有的信号状态
            end
        endcase
    end
end

// 确保写指针和读指针不会超出边界
always @(posedge clk) begin
    if (wr_ptr == DEPTH) wr_ptr = 0;
    if (rd_ptr == DEPTH) rd_ptr = 0;
end

endmodule