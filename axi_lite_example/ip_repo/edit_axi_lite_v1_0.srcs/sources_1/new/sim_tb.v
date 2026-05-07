`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/07/16 16:32:33
// Design Name: 
// Module Name: sim_tb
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


module sim_tb(

    );
reg clk;
reg reset;
reg txn;
    design_1_wrapper design_1_wrapper_u0
   (
    .aclk_0 (clk ) ,
    .m00_axi_aresetn_0 (reset ),
    .m00_axi_init_axi_txn_0 (txn)
    );
    initial begin
         reset=1;
         #10;
         reset=0;
    end
    always  begin
        # 10;
        clk=1;
        txn=1;
        #10;
        clk=0;
    end
endmodule
