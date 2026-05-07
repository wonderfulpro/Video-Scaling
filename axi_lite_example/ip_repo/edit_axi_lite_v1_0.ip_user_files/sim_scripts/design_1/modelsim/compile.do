vlib modelsim_lib/work
vlib modelsim_lib/msim

vlib modelsim_lib/msim/axi_infrastructure_v1_1_0
vlib modelsim_lib/msim/smartconnect_v1_0
vlib modelsim_lib/msim/axi_protocol_checker_v2_0_1
vlib modelsim_lib/msim/xil_defaultlib
vlib modelsim_lib/msim/axi_vip_v1_1_1

vmap axi_infrastructure_v1_1_0 modelsim_lib/msim/axi_infrastructure_v1_1_0
vmap smartconnect_v1_0 modelsim_lib/msim/smartconnect_v1_0
vmap axi_protocol_checker_v2_0_1 modelsim_lib/msim/axi_protocol_checker_v2_0_1
vmap xil_defaultlib modelsim_lib/msim/xil_defaultlib
vmap axi_vip_v1_1_1 modelsim_lib/msim/axi_vip_v1_1_1

vlog -work axi_infrastructure_v1_1_0 -64 -incr "+incdir+../../../../edit_axi_lite_v1_0.srcs/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../edit_axi_lite_v1_0.srcs/sources_1/bd/design_1/ipshared/02c8/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2017.4/data/xilinx_vip/include" "+incdir+../../../../edit_axi_lite_v1_0.srcs/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../edit_axi_lite_v1_0.srcs/sources_1/bd/design_1/ipshared/02c8/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2017.4/data/xilinx_vip/include" \
"../../../../edit_axi_lite_v1_0.srcs/sources_1/bd/design_1/ipshared/ec67/hdl/axi_infrastructure_v1_1_vl_rfs.v" \

vlog -work smartconnect_v1_0 -64 -incr -sv -L smartconnect_v1_0 -L axi_protocol_checker_v2_0_1 -L axi_vip_v1_1_1 -L xilinx_vip "+incdir+../../../../edit_axi_lite_v1_0.srcs/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../edit_axi_lite_v1_0.srcs/sources_1/bd/design_1/ipshared/02c8/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2017.4/data/xilinx_vip/include" "+incdir+../../../../edit_axi_lite_v1_0.srcs/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../edit_axi_lite_v1_0.srcs/sources_1/bd/design_1/ipshared/02c8/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2017.4/data/xilinx_vip/include" \
"../../../../edit_axi_lite_v1_0.srcs/sources_1/bd/design_1/ipshared/02c8/hdl/sc_util_v1_0_vl_rfs.sv" \

vlog -work axi_protocol_checker_v2_0_1 -64 -incr -sv -L smartconnect_v1_0 -L axi_protocol_checker_v2_0_1 -L axi_vip_v1_1_1 -L xilinx_vip "+incdir+../../../../edit_axi_lite_v1_0.srcs/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../edit_axi_lite_v1_0.srcs/sources_1/bd/design_1/ipshared/02c8/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2017.4/data/xilinx_vip/include" "+incdir+../../../../edit_axi_lite_v1_0.srcs/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../edit_axi_lite_v1_0.srcs/sources_1/bd/design_1/ipshared/02c8/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2017.4/data/xilinx_vip/include" \
"../../../../edit_axi_lite_v1_0.srcs/sources_1/bd/design_1/ipshared/3b24/hdl/axi_protocol_checker_v2_0_vl_rfs.sv" \

vlog -work xil_defaultlib -64 -incr -sv -L smartconnect_v1_0 -L axi_protocol_checker_v2_0_1 -L axi_vip_v1_1_1 -L xilinx_vip "+incdir+../../../../edit_axi_lite_v1_0.srcs/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../edit_axi_lite_v1_0.srcs/sources_1/bd/design_1/ipshared/02c8/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2017.4/data/xilinx_vip/include" "+incdir+../../../../edit_axi_lite_v1_0.srcs/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../edit_axi_lite_v1_0.srcs/sources_1/bd/design_1/ipshared/02c8/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2017.4/data/xilinx_vip/include" \
"../../../bd/design_1/ip/design_1_axi_vip_0_0/sim/design_1_axi_vip_0_0_pkg.sv" \

vlog -work axi_vip_v1_1_1 -64 -incr -sv -L smartconnect_v1_0 -L axi_protocol_checker_v2_0_1 -L axi_vip_v1_1_1 -L xilinx_vip "+incdir+../../../../edit_axi_lite_v1_0.srcs/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../edit_axi_lite_v1_0.srcs/sources_1/bd/design_1/ipshared/02c8/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2017.4/data/xilinx_vip/include" "+incdir+../../../../edit_axi_lite_v1_0.srcs/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../edit_axi_lite_v1_0.srcs/sources_1/bd/design_1/ipshared/02c8/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2017.4/data/xilinx_vip/include" \
"../../../../edit_axi_lite_v1_0.srcs/sources_1/bd/design_1/ipshared/a16a/hdl/axi_vip_v1_1_vl_rfs.sv" \

vlog -work xil_defaultlib -64 -incr -sv -L smartconnect_v1_0 -L axi_protocol_checker_v2_0_1 -L axi_vip_v1_1_1 -L xilinx_vip "+incdir+../../../../edit_axi_lite_v1_0.srcs/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../edit_axi_lite_v1_0.srcs/sources_1/bd/design_1/ipshared/02c8/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2017.4/data/xilinx_vip/include" "+incdir+../../../../edit_axi_lite_v1_0.srcs/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../edit_axi_lite_v1_0.srcs/sources_1/bd/design_1/ipshared/02c8/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2017.4/data/xilinx_vip/include" \
"../../../bd/design_1/ip/design_1_axi_vip_0_0/sim/design_1_axi_vip_0_0.sv" \

vlog -work xil_defaultlib -64 -incr "+incdir+../../../../edit_axi_lite_v1_0.srcs/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../edit_axi_lite_v1_0.srcs/sources_1/bd/design_1/ipshared/02c8/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2017.4/data/xilinx_vip/include" "+incdir+../../../../edit_axi_lite_v1_0.srcs/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../edit_axi_lite_v1_0.srcs/sources_1/bd/design_1/ipshared/02c8/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2017.4/data/xilinx_vip/include" \
"../../../bd/design_1/ipshared/69af/hdl/axi_lite_v1_0_M00_AXI.v" \
"../../../bd/design_1/ipshared/69af/hdl/axi_lite_v1_0_S01_AXI.v" \
"../../../bd/design_1/ipshared/69af/hdl/axi_lite_v1_0.v" \
"../../../bd/design_1/ip/design_1_axi_lite_0_0/sim/design_1_axi_lite_0_0.v" \
"../../../bd/design_1/sim/design_1.v" \

vlog -work xil_defaultlib \
"glbl.v"

