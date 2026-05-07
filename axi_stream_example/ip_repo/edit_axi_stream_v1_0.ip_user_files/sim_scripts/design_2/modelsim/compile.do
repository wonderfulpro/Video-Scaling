vlib modelsim_lib/work
vlib modelsim_lib/msim

vlib modelsim_lib/msim/xil_defaultlib
vlib modelsim_lib/msim/xpm
vlib modelsim_lib/msim/axis_infrastructure_v1_1_0
vlib modelsim_lib/msim/axis_protocol_checker_v1_2_1
vlib modelsim_lib/msim/axi4stream_vip_v1_1_1

vmap xil_defaultlib modelsim_lib/msim/xil_defaultlib
vmap xpm modelsim_lib/msim/xpm
vmap axis_infrastructure_v1_1_0 modelsim_lib/msim/axis_infrastructure_v1_1_0
vmap axis_protocol_checker_v1_2_1 modelsim_lib/msim/axis_protocol_checker_v1_2_1
vmap axi4stream_vip_v1_1_1 modelsim_lib/msim/axi4stream_vip_v1_1_1

vlog -work xil_defaultlib -64 -incr -sv -L axi4stream_vip_v1_1_1 -L xil_defaultlib -L xilinx_vip "+incdir+../../../../edit_axi_stream_v1_0.srcs/sources_1/bd/design_2/ipshared/0ab1/hdl" "+incdir+C:/Xilinx/Vivado/2017.4/data/xilinx_vip/include" "+incdir+../../../../edit_axi_stream_v1_0.srcs/sources_1/bd/design_2/ipshared/0ab1/hdl" "+incdir+C:/Xilinx/Vivado/2017.4/data/xilinx_vip/include" \
"C:/Xilinx/Vivado/2017.4/data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv" \

vcom -work xpm -64 -93 \
"C:/Xilinx/Vivado/2017.4/data/ip/xpm/xpm_VCOMP.vhd" \

vlog -work axis_infrastructure_v1_1_0 -64 -incr "+incdir+../../../../edit_axi_stream_v1_0.srcs/sources_1/bd/design_2/ipshared/0ab1/hdl" "+incdir+C:/Xilinx/Vivado/2017.4/data/xilinx_vip/include" "+incdir+../../../../edit_axi_stream_v1_0.srcs/sources_1/bd/design_2/ipshared/0ab1/hdl" "+incdir+C:/Xilinx/Vivado/2017.4/data/xilinx_vip/include" \
"../../../../edit_axi_stream_v1_0.srcs/sources_1/bd/design_2/ipshared/0ab1/hdl/axis_infrastructure_v1_1_vl_rfs.v" \

vlog -work axis_protocol_checker_v1_2_1 -64 -incr "+incdir+../../../../edit_axi_stream_v1_0.srcs/sources_1/bd/design_2/ipshared/0ab1/hdl" "+incdir+C:/Xilinx/Vivado/2017.4/data/xilinx_vip/include" "+incdir+../../../../edit_axi_stream_v1_0.srcs/sources_1/bd/design_2/ipshared/0ab1/hdl" "+incdir+C:/Xilinx/Vivado/2017.4/data/xilinx_vip/include" \
"../../../../edit_axi_stream_v1_0.srcs/sources_1/bd/design_2/ipshared/2b14/hdl/axis_protocol_checker_v1_2_vl_rfs.v" \

vlog -work xil_defaultlib -64 -incr -sv -L axi4stream_vip_v1_1_1 -L xil_defaultlib -L xilinx_vip "+incdir+../../../../edit_axi_stream_v1_0.srcs/sources_1/bd/design_2/ipshared/0ab1/hdl" "+incdir+C:/Xilinx/Vivado/2017.4/data/xilinx_vip/include" "+incdir+../../../../edit_axi_stream_v1_0.srcs/sources_1/bd/design_2/ipshared/0ab1/hdl" "+incdir+C:/Xilinx/Vivado/2017.4/data/xilinx_vip/include" \
"../../../bd/design_2/ip/design_2_axi4stream_vip_0_0/sim/design_2_axi4stream_vip_0_0_pkg.sv" \

vlog -work axi4stream_vip_v1_1_1 -64 -incr -sv -L axi4stream_vip_v1_1_1 -L xil_defaultlib -L xilinx_vip "+incdir+../../../../edit_axi_stream_v1_0.srcs/sources_1/bd/design_2/ipshared/0ab1/hdl" "+incdir+C:/Xilinx/Vivado/2017.4/data/xilinx_vip/include" "+incdir+../../../../edit_axi_stream_v1_0.srcs/sources_1/bd/design_2/ipshared/0ab1/hdl" "+incdir+C:/Xilinx/Vivado/2017.4/data/xilinx_vip/include" \
"../../../../edit_axi_stream_v1_0.srcs/sources_1/bd/design_2/ipshared/fb40/hdl/axi4stream_vip_v1_1_vl_rfs.sv" \

vlog -work xil_defaultlib -64 -incr -sv -L axi4stream_vip_v1_1_1 -L xil_defaultlib -L xilinx_vip "+incdir+../../../../edit_axi_stream_v1_0.srcs/sources_1/bd/design_2/ipshared/0ab1/hdl" "+incdir+C:/Xilinx/Vivado/2017.4/data/xilinx_vip/include" "+incdir+../../../../edit_axi_stream_v1_0.srcs/sources_1/bd/design_2/ipshared/0ab1/hdl" "+incdir+C:/Xilinx/Vivado/2017.4/data/xilinx_vip/include" \
"../../../bd/design_2/ip/design_2_axi4stream_vip_0_0/sim/design_2_axi4stream_vip_0_0.sv" \

vlog -work xil_defaultlib -64 -incr "+incdir+../../../../edit_axi_stream_v1_0.srcs/sources_1/bd/design_2/ipshared/0ab1/hdl" "+incdir+C:/Xilinx/Vivado/2017.4/data/xilinx_vip/include" "+incdir+../../../../edit_axi_stream_v1_0.srcs/sources_1/bd/design_2/ipshared/0ab1/hdl" "+incdir+C:/Xilinx/Vivado/2017.4/data/xilinx_vip/include" \
"../../../bd/design_2/ipshared/74a1/hdl/axi_stream_v1_0_M00_AXIS.v" \
"../../../bd/design_2/ipshared/74a1/hdl/axi_stream_v1_0_S00_AXIS.v" \
"../../../bd/design_2/ipshared/74a1/hdl/axi_stream_v1_0.v" \
"../../../bd/design_2/ip/design_2_axi_stream_0_0/sim/design_2_axi_stream_0_0.v" \
"../../../bd/design_2/sim/design_2.v" \

vlog -work xil_defaultlib \
"glbl.v"

