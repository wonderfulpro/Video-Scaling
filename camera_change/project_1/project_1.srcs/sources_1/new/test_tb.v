`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/07/18 13:24:20
// Design Name: 
// Module Name: test_tb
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

module test_tb(
    );
   // Parameters
   localparam integer CLK_PERIOD = 10; // 时钟周期（ns）

   // Testbench signals
   reg clk;
   reg rst;
   reg dvp_pclk;
   reg dvp_href;
   reg dvp_vsync;
   reg [7:0] dvp_data;

   wire fifo_full;
   wire fifo_empty;
   wire [7:0] fifo_out;

   // AXI stream signals
   wire m_axis_tvalid;
   wire [7:0] m_axis_tdata;
   reg m_axis_tready;

   // Instantiate the top module
   top_module uut (
       .clk(clk),
       .rst(rst),
       .dvp_pclk(dvp_pclk),
       .dvp_href(dvp_href),
       .dvp_vsync(dvp_vsync),
       .dvp_data(dvp_data),
       .fifo_full(fifo_full),
       .fifo_empty(fifo_empty),
       .fifo_out(fifo_out)
   );

   // Clock generation
   always begin
       #(CLK_PERIOD/2) clk = ~clk;
   end

   // DVP pixel clock generation
   always begin
       #(CLK_PERIOD) dvp_pclk = ~dvp_pclk;
   end

   // Testbench procedure
   initial begin
       // Initialize signals
       clk = 0;
       rst = 0;
       dvp_pclk = 0;
       dvp_href = 0;
       dvp_vsync = 0;
       dvp_data = 0;
       m_axis_tready = 1;

       // Apply reset
       rst = 1;
       # (CLK_PERIOD * 5);
       rst = 0;

   end

// Generate DVP input signals
       always begin
           dvp_vsync = 1;
           # (CLK_PERIOD * 20);
           dvp_vsync = 0;

            repeat(30) begin
                #10;
           dvp_href = 1;
           repeat (640) begin
               dvp_data = $random % 256;                            // Random pixel data
               # (CLK_PERIOD);
           end
           dvp_href = 0;
            end
        
       end

   // AXI Stream Ready/Valid handshake
   initial begin
       while (1) begin
           # (CLK_PERIOD * 2);
           if (m_axis_tvalid && m_axis_tready) begin
               $display("AXI Stream Data: %h", m_axis_tdata);
           end
       end
   end

endmodule