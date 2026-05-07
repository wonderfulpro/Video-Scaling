//Copyright 1986-2017 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2017.4 (win64) Build 2086221 Fri Dec 15 20:55:39 MST 2017
//Date        : Mon Jul 15 13:56:43 2024
//Host        : Wonderful running 64-bit major release  (build 9200)
//Command     : generate_target design_1.bd
//Design      : design_1
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CORE_GENERATION_INFO = "design_1,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=design_1,x_ipVersion=1.00.a,x_ipLanguage=VERILOG,numBlks=2,numReposBlks=2,numNonXlnxBlks=0,numHierBlks=0,maxHierDepth=0,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=0,numPkgbdBlks=0,bdsource=USER,synth_mode=OOC_per_IP}" *) (* HW_HANDOFF = "design_1.hwdef" *) 
module design_1
   (m00_axis_aclk_0,
    m00_axis_aresetn_0);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.M00_AXIS_ACLK_0 CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.M00_AXIS_ACLK_0, ASSOCIATED_RESET m00_axis_aresetn_0, CLK_DOMAIN design_1_m00_axis_aclk_0, FREQ_HZ 100000000, PHASE 0.000" *) input m00_axis_aclk_0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.M00_AXIS_ARESETN_0 RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.M00_AXIS_ARESETN_0, POLARITY ACTIVE_LOW" *) input m00_axis_aresetn_0;

  wire [31:0]axi_stream_0_M00_AXIS_TDATA;
  wire axi_stream_0_M00_AXIS_TLAST;
  wire axi_stream_0_M00_AXIS_TREADY;
  wire [3:0]axi_stream_0_M00_AXIS_TSTRB;
  wire axi_stream_0_M00_AXIS_TVALID;
  wire [31:0]axi_stream_1_M00_AXIS_TDATA;
  wire axi_stream_1_M00_AXIS_TLAST;
  wire axi_stream_1_M00_AXIS_TREADY;
  wire [3:0]axi_stream_1_M00_AXIS_TSTRB;
  wire axi_stream_1_M00_AXIS_TVALID;
  wire m00_axis_aclk_0_1;
  wire m00_axis_aresetn_0_1;

  assign m00_axis_aclk_0_1 = m00_axis_aclk_0;
  assign m00_axis_aresetn_0_1 = m00_axis_aresetn_0;
  design_1_axi_stream_0_0 axi_stream_0
       (.m00_axis_aclk(m00_axis_aclk_0_1),
        .m00_axis_aresetn(m00_axis_aresetn_0_1),
        .m00_axis_tdata(axi_stream_0_M00_AXIS_TDATA),
        .m00_axis_tlast(axi_stream_0_M00_AXIS_TLAST),
        .m00_axis_tready(axi_stream_0_M00_AXIS_TREADY),
        .m00_axis_tstrb(axi_stream_0_M00_AXIS_TSTRB),
        .m00_axis_tvalid(axi_stream_0_M00_AXIS_TVALID),
        .s00_axis_aclk(m00_axis_aclk_0_1),
        .s00_axis_aresetn(m00_axis_aresetn_0_1),
        .s00_axis_tdata(axi_stream_1_M00_AXIS_TDATA),
        .s00_axis_tlast(axi_stream_1_M00_AXIS_TLAST),
        .s00_axis_tready(axi_stream_1_M00_AXIS_TREADY),
        .s00_axis_tstrb(axi_stream_1_M00_AXIS_TSTRB),
        .s00_axis_tvalid(axi_stream_1_M00_AXIS_TVALID));
  design_1_axi_stream_0_1 axi_stream_1
       (.m00_axis_aclk(m00_axis_aclk_0_1),
        .m00_axis_aresetn(m00_axis_aresetn_0_1),
        .m00_axis_tdata(axi_stream_1_M00_AXIS_TDATA),
        .m00_axis_tlast(axi_stream_1_M00_AXIS_TLAST),
        .m00_axis_tready(axi_stream_1_M00_AXIS_TREADY),
        .m00_axis_tstrb(axi_stream_1_M00_AXIS_TSTRB),
        .m00_axis_tvalid(axi_stream_1_M00_AXIS_TVALID),
        .s00_axis_aclk(m00_axis_aclk_0_1),
        .s00_axis_aresetn(m00_axis_aresetn_0_1),
        .s00_axis_tdata(axi_stream_0_M00_AXIS_TDATA),
        .s00_axis_tlast(axi_stream_0_M00_AXIS_TLAST),
        .s00_axis_tready(axi_stream_0_M00_AXIS_TREADY),
        .s00_axis_tstrb(axi_stream_0_M00_AXIS_TSTRB),
        .s00_axis_tvalid(axi_stream_0_M00_AXIS_TVALID));
endmodule
