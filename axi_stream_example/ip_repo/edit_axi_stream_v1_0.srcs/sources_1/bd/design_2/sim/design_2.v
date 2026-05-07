//Copyright 1986-2017 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2017.4 (win64) Build 2086221 Fri Dec 15 20:55:39 MST 2017
//Date        : Tue Jul 16 16:12:47 2024
//Host        : Wonderful running 64-bit major release  (build 9200)
//Command     : generate_target design_2.bd
//Design      : design_2
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CORE_GENERATION_INFO = "design_2,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=design_2,x_ipVersion=1.00.a,x_ipLanguage=VERILOG,numBlks=2,numReposBlks=2,numNonXlnxBlks=0,numHierBlks=0,maxHierDepth=0,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=0,numPkgbdBlks=0,bdsource=USER,synth_mode=OOC_per_IP}" *) (* HW_HANDOFF = "design_2.hwdef" *) 
module design_2
   (aclk_0,
    aresetn_0);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.ACLK_0 CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.ACLK_0, ASSOCIATED_RESET aresetn_0, CLK_DOMAIN design_2_aclk_0, FREQ_HZ 100000000, PHASE 0.000" *) input aclk_0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.ARESETN_0 RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.ARESETN_0, POLARITY ACTIVE_LOW" *) input aresetn_0;

  wire aclk_0_1;
  wire aresetn_0_1;
  wire [31:0]axi4stream_vip_0_M_AXIS_TDATA;
  wire [0:0]axi4stream_vip_0_M_AXIS_TLAST;
  wire axi4stream_vip_0_M_AXIS_TREADY;
  wire [3:0]axi4stream_vip_0_M_AXIS_TSTRB;
  wire [0:0]axi4stream_vip_0_M_AXIS_TVALID;

  assign aclk_0_1 = aclk_0;
  assign aresetn_0_1 = aresetn_0;
  design_2_axi4stream_vip_0_0 axi4stream_vip_0
       (.aclk(aclk_0_1),
        .aresetn(aresetn_0_1),
        .m_axis_tdata(axi4stream_vip_0_M_AXIS_TDATA),
        .m_axis_tlast(axi4stream_vip_0_M_AXIS_TLAST),
        .m_axis_tready(axi4stream_vip_0_M_AXIS_TREADY),
        .m_axis_tstrb(axi4stream_vip_0_M_AXIS_TSTRB),
        .m_axis_tvalid(axi4stream_vip_0_M_AXIS_TVALID));
  design_2_axi_stream_0_0 axi_stream_0
       (.m00_axis_aclk(aclk_0_1),
        .m00_axis_aresetn(aresetn_0_1),
        .m00_axis_tready(1'b1),
        .s00_axis_aclk(aclk_0_1),
        .s00_axis_aresetn(aresetn_0_1),
        .s00_axis_tdata(axi4stream_vip_0_M_AXIS_TDATA),
        .s00_axis_tlast(axi4stream_vip_0_M_AXIS_TLAST),
        .s00_axis_tready(axi4stream_vip_0_M_AXIS_TREADY),
        .s00_axis_tstrb(axi4stream_vip_0_M_AXIS_TSTRB),
        .s00_axis_tvalid(axi4stream_vip_0_M_AXIS_TVALID));
endmodule
