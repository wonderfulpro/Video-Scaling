//Copyright 1986-2017 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2017.4 (win64) Build 2086221 Fri Dec 15 20:55:39 MST 2017
//Date        : Sat Jul 13 17:43:50 2024
//Host        : Wonderful running 64-bit major release  (build 9200)
//Command     : generate_target design_1_wrapper.bd
//Design      : design_1_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module design_1_wrapper
   (m00_axi_aclk_0,
    m00_axi_aresetn_0,
    m00_axi_init_axi_txn_0);
  input m00_axi_aclk_0;
  input m00_axi_aresetn_0;
  input m00_axi_init_axi_txn_0;

  wire m00_axi_aclk_0;
  wire m00_axi_aresetn_0;
  wire m00_axi_init_axi_txn_0;

  design_1 design_1_i
       (.m00_axi_aclk_0(m00_axi_aclk_0),
        .m00_axi_aresetn_0(m00_axi_aresetn_0),
        .m00_axi_init_axi_txn_0(m00_axi_init_axi_txn_0));
endmodule
