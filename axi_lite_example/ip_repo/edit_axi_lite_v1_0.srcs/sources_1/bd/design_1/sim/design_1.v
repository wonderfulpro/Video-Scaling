//Copyright 1986-2017 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2017.4 (win64) Build 2086221 Fri Dec 15 20:55:39 MST 2017
//Date        : Tue Jul 16 16:28:32 2024
//Host        : Wonderful running 64-bit major release  (build 9200)
//Command     : generate_target design_1.bd
//Design      : design_1
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CORE_GENERATION_INFO = "design_1,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=design_1,x_ipVersion=1.00.a,x_ipLanguage=VERILOG,numBlks=2,numReposBlks=2,numNonXlnxBlks=0,numHierBlks=0,maxHierDepth=0,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=0,numPkgbdBlks=0,bdsource=USER,synth_mode=OOC_per_IP}" *) (* HW_HANDOFF = "design_1.hwdef" *) 
module design_1
   (aclk_0,
    m00_axi_aresetn_0,
    m00_axi_init_axi_txn_0);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.ACLK_0 CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.ACLK_0, ASSOCIATED_RESET m00_axi_aresetn_0, CLK_DOMAIN design_1_aclk_0, FREQ_HZ 100000000, PHASE 0.000" *) input aclk_0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.M00_AXI_ARESETN_0 RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.M00_AXI_ARESETN_0, POLARITY ACTIVE_LOW" *) input m00_axi_aresetn_0;
  input m00_axi_init_axi_txn_0;

  wire aclk_0_1;
  wire [31:0]axi_lite_0_M00_AXI_ARADDR;
  wire [2:0]axi_lite_0_M00_AXI_ARPROT;
  wire axi_lite_0_M00_AXI_ARREADY;
  wire axi_lite_0_M00_AXI_ARVALID;
  wire [31:0]axi_lite_0_M00_AXI_AWADDR;
  wire [2:0]axi_lite_0_M00_AXI_AWPROT;
  wire axi_lite_0_M00_AXI_AWREADY;
  wire axi_lite_0_M00_AXI_AWVALID;
  wire axi_lite_0_M00_AXI_BREADY;
  wire [1:0]axi_lite_0_M00_AXI_BRESP;
  wire axi_lite_0_M00_AXI_BVALID;
  wire [31:0]axi_lite_0_M00_AXI_RDATA;
  wire axi_lite_0_M00_AXI_RREADY;
  wire [1:0]axi_lite_0_M00_AXI_RRESP;
  wire axi_lite_0_M00_AXI_RVALID;
  wire [31:0]axi_lite_0_M00_AXI_WDATA;
  wire axi_lite_0_M00_AXI_WREADY;
  wire [3:0]axi_lite_0_M00_AXI_WSTRB;
  wire axi_lite_0_M00_AXI_WVALID;
  wire [31:0]axi_vip_0_M_AXI_ARADDR;
  wire [2:0]axi_vip_0_M_AXI_ARPROT;
  wire axi_vip_0_M_AXI_ARREADY;
  wire axi_vip_0_M_AXI_ARVALID;
  wire [31:0]axi_vip_0_M_AXI_AWADDR;
  wire [2:0]axi_vip_0_M_AXI_AWPROT;
  wire axi_vip_0_M_AXI_AWREADY;
  wire axi_vip_0_M_AXI_AWVALID;
  wire axi_vip_0_M_AXI_BREADY;
  wire [1:0]axi_vip_0_M_AXI_BRESP;
  wire axi_vip_0_M_AXI_BVALID;
  wire [31:0]axi_vip_0_M_AXI_RDATA;
  wire axi_vip_0_M_AXI_RREADY;
  wire [1:0]axi_vip_0_M_AXI_RRESP;
  wire axi_vip_0_M_AXI_RVALID;
  wire [31:0]axi_vip_0_M_AXI_WDATA;
  wire axi_vip_0_M_AXI_WREADY;
  wire [3:0]axi_vip_0_M_AXI_WSTRB;
  wire axi_vip_0_M_AXI_WVALID;
  wire m00_axi_aresetn_0_1;
  wire m00_axi_init_axi_txn_0_1;

  assign aclk_0_1 = aclk_0;
  assign m00_axi_aresetn_0_1 = m00_axi_aresetn_0;
  assign m00_axi_init_axi_txn_0_1 = m00_axi_init_axi_txn_0;
  design_1_axi_lite_0_0 axi_lite_0
       (.m00_axi_aclk(aclk_0_1),
        .m00_axi_araddr(axi_lite_0_M00_AXI_ARADDR),
        .m00_axi_aresetn(m00_axi_aresetn_0_1),
        .m00_axi_arprot(axi_lite_0_M00_AXI_ARPROT),
        .m00_axi_arready(axi_lite_0_M00_AXI_ARREADY),
        .m00_axi_arvalid(axi_lite_0_M00_AXI_ARVALID),
        .m00_axi_awaddr(axi_lite_0_M00_AXI_AWADDR),
        .m00_axi_awprot(axi_lite_0_M00_AXI_AWPROT),
        .m00_axi_awready(axi_lite_0_M00_AXI_AWREADY),
        .m00_axi_awvalid(axi_lite_0_M00_AXI_AWVALID),
        .m00_axi_bready(axi_lite_0_M00_AXI_BREADY),
        .m00_axi_bresp(axi_lite_0_M00_AXI_BRESP),
        .m00_axi_bvalid(axi_lite_0_M00_AXI_BVALID),
        .m00_axi_init_axi_txn(m00_axi_init_axi_txn_0_1),
        .m00_axi_rdata(axi_lite_0_M00_AXI_RDATA),
        .m00_axi_rready(axi_lite_0_M00_AXI_RREADY),
        .m00_axi_rresp(axi_lite_0_M00_AXI_RRESP),
        .m00_axi_rvalid(axi_lite_0_M00_AXI_RVALID),
        .m00_axi_wdata(axi_lite_0_M00_AXI_WDATA),
        .m00_axi_wready(axi_lite_0_M00_AXI_WREADY),
        .m00_axi_wstrb(axi_lite_0_M00_AXI_WSTRB),
        .m00_axi_wvalid(axi_lite_0_M00_AXI_WVALID),
        .s01_axi_aclk(aclk_0_1),
        .s01_axi_araddr(axi_vip_0_M_AXI_ARADDR[3:0]),
        .s01_axi_aresetn(m00_axi_aresetn_0_1),
        .s01_axi_arprot(axi_vip_0_M_AXI_ARPROT),
        .s01_axi_arready(axi_vip_0_M_AXI_ARREADY),
        .s01_axi_arvalid(axi_vip_0_M_AXI_ARVALID),
        .s01_axi_awaddr(axi_vip_0_M_AXI_AWADDR[3:0]),
        .s01_axi_awprot(axi_vip_0_M_AXI_AWPROT),
        .s01_axi_awready(axi_vip_0_M_AXI_AWREADY),
        .s01_axi_awvalid(axi_vip_0_M_AXI_AWVALID),
        .s01_axi_bready(axi_vip_0_M_AXI_BREADY),
        .s01_axi_bresp(axi_vip_0_M_AXI_BRESP),
        .s01_axi_bvalid(axi_vip_0_M_AXI_BVALID),
        .s01_axi_rdata(axi_vip_0_M_AXI_RDATA),
        .s01_axi_rready(axi_vip_0_M_AXI_RREADY),
        .s01_axi_rresp(axi_vip_0_M_AXI_RRESP),
        .s01_axi_rvalid(axi_vip_0_M_AXI_RVALID),
        .s01_axi_wdata(axi_vip_0_M_AXI_WDATA),
        .s01_axi_wready(axi_vip_0_M_AXI_WREADY),
        .s01_axi_wstrb(axi_vip_0_M_AXI_WSTRB),
        .s01_axi_wvalid(axi_vip_0_M_AXI_WVALID));
  design_1_axi_vip_0_0 axi_vip_0
       (.aclk(aclk_0_1),
        .aresetn(1'b1),
        .m_axi_araddr(axi_vip_0_M_AXI_ARADDR),
        .m_axi_arprot(axi_vip_0_M_AXI_ARPROT),
        .m_axi_arready(axi_vip_0_M_AXI_ARREADY),
        .m_axi_arvalid(axi_vip_0_M_AXI_ARVALID),
        .m_axi_awaddr(axi_vip_0_M_AXI_AWADDR),
        .m_axi_awprot(axi_vip_0_M_AXI_AWPROT),
        .m_axi_awready(axi_vip_0_M_AXI_AWREADY),
        .m_axi_awvalid(axi_vip_0_M_AXI_AWVALID),
        .m_axi_bready(axi_vip_0_M_AXI_BREADY),
        .m_axi_bresp(axi_vip_0_M_AXI_BRESP),
        .m_axi_bvalid(axi_vip_0_M_AXI_BVALID),
        .m_axi_rdata(axi_vip_0_M_AXI_RDATA),
        .m_axi_rready(axi_vip_0_M_AXI_RREADY),
        .m_axi_rresp(axi_vip_0_M_AXI_RRESP),
        .m_axi_rvalid(axi_vip_0_M_AXI_RVALID),
        .m_axi_wdata(axi_vip_0_M_AXI_WDATA),
        .m_axi_wready(axi_vip_0_M_AXI_WREADY),
        .m_axi_wstrb(axi_vip_0_M_AXI_WSTRB),
        .m_axi_wvalid(axi_vip_0_M_AXI_WVALID),
        .s_axi_araddr(axi_lite_0_M00_AXI_ARADDR),
        .s_axi_arprot(axi_lite_0_M00_AXI_ARPROT),
        .s_axi_arready(axi_lite_0_M00_AXI_ARREADY),
        .s_axi_arvalid(axi_lite_0_M00_AXI_ARVALID),
        .s_axi_awaddr(axi_lite_0_M00_AXI_AWADDR),
        .s_axi_awprot(axi_lite_0_M00_AXI_AWPROT),
        .s_axi_awready(axi_lite_0_M00_AXI_AWREADY),
        .s_axi_awvalid(axi_lite_0_M00_AXI_AWVALID),
        .s_axi_bready(axi_lite_0_M00_AXI_BREADY),
        .s_axi_bresp(axi_lite_0_M00_AXI_BRESP),
        .s_axi_bvalid(axi_lite_0_M00_AXI_BVALID),
        .s_axi_rdata(axi_lite_0_M00_AXI_RDATA),
        .s_axi_rready(axi_lite_0_M00_AXI_RREADY),
        .s_axi_rresp(axi_lite_0_M00_AXI_RRESP),
        .s_axi_rvalid(axi_lite_0_M00_AXI_RVALID),
        .s_axi_wdata(axi_lite_0_M00_AXI_WDATA),
        .s_axi_wready(axi_lite_0_M00_AXI_WREADY),
        .s_axi_wstrb(axi_lite_0_M00_AXI_WSTRB),
        .s_axi_wvalid(axi_lite_0_M00_AXI_WVALID));
endmodule
