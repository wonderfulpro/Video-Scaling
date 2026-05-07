`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/07/15 15:55:11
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

reg                                     clk                        ;
reg                                     reset                      ;
//     design_1_wrapper design_1_wrapper_u0
//    (
//     .m00_axis_aclk_0                   (clk                       ),
//     .m00_axis_aresetn_0                (reset                     ) 
//     );

design_2_wrapper design_2_wrapper_u0 
   (
    .aclk_0 (clk),
    .aresetn_0 (reset)
    );
    initial begin
        #10;
        reset=0;
        #10
        reset=1;
    end
    always  begin
        #10;
        clk=1;
        #10;
        clk=0;
    end
endmodule
