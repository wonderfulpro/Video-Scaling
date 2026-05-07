`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/07/13 17:57:20
// Design Name: 
// Module Name: try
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


module try(

    );
    reg                                     clk,reset,txn              ;
    design_1_wrapper design_1_wrapper_u0
   (
    .m00_axi_aclk_0                    (clk                       ),
    .m00_axi_aresetn_0                 (reset                     ),
    .m00_axi_init_axi_txn_0            (txn                       ) 
    );

    initial begin
        reset=0;
        txn=3;
        #100;
        reset=1;
        #1000;
        txn=1;
    end
    always  begin
        clk=0;
        #10;
        clk=1;
        #10;
    end
endmodule
