vlib work
vlib activehdl

vlib activehdl/xil_defaultlib
vlib activehdl/xpm
vlib activehdl/axis_infrastructure_v1_1_0
vlib activehdl/axis_protocol_checker_v1_2_1
vlib activehdl/axi4stream_vip_v1_1_1

vmap xil_defaultlib activehdl/xil_defaultlib
vmap xpm activehdl/xpm
vmap axis_infrastructure_v1_1_0 activehdl/axis_infrastructure_v1_1_0
vmap axis_protocol_checker_v1_2_1 activehdl/axis_protocol_checker_v1_2_1
vmap axi4stream_vip_v1_1_1 activehdl/axi4stream_vip_v1_1_1

vlog -work xil_defaultlib  -sv2k12 "+incdir+../../../../edit_axi_stream_v1_0.srcs/sources_1/bd/design_2/ipshared/0ab1/hdl" "+incdir+C:/Xilinx/Vivado/2017.4/data/xilinx_vip/include" "+incdir+../../../../edit_axi_stream_v1_0.srcs/sources_1/bd/design_2/ipshared/0ab1/hdl" "+incdir+C:/Xilinx/Vivado/2017.4/data/xilinx_vip/include" \
"C:/Xilinx/Vivado/2017.4/data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv" \

vcom -work xpm -93 \
"C:/Xilinx/Vivado/2017.4/data/ip/xpm/xpm_VCOMP.vhd" \

vlog -work axis_infrastructure_v1_1_0  -v2k5 "+incdir+../../../../edit_axi_stream_v1_0.srcs/sources_1/bd/design_2/ipshared/0ab1/hdl" "+incdir+C:/Xilinx/Vivado/2017.4/data/xilinx_vip/include" "+incdir+../../../../edit_axi_stream_v1_0.srcs/sources_1/bd/design_2/ipshared/0ab1/hdl" "+incdir+C:/Xilinx/Vivado/2017.4/data/xilinx_vip/include" \
"../../../../edit_axi_stream_v1_0.srcs/sources_1/bd/design_2/ipshared/0ab1/hdl/axis_infrastructure_v1_1_vl_rfs.v" \

vlog -work axis_protocol_checker_v1_2_1  -v2k5 "+incdir+../../../../edit_axi_stream_v1_0.srcs/sources_1/bd/design_2/ipshared/0ab1/hdl" "+incdir+C:/Xilinx/Vivado/2017.4/data/xilinx_vip/include" "+incdir+../../../../edit_axi_stream_v1_0.srcs/sources_1/bd/design_2/ipshared/0ab1/hdl" "+incdir+C:/Xilinx/Vivado/2017.4/data/xilinx_vip/include" \
"../../../../edit_axi_stream_v1_0.srcs/sources_1/bd/design_2/ipshared/2b14/hdl/axis_protocol_checker_v1_2_vl_rfs.v" \

vlog -work xil_defaultlib  -sv2k12 "+incdir+../../../../edit_axi_stream_v1_0.srcs/sources_1/bd/design_2/ipshared/0ab1/hdl" "+incdir+C:/Xilinx/Vivado/2017.4/data/xilinx_vip/include" "+incdir+../../../../edit_axi_stream_v1_0.srcs/sources_1/bd/design_2/ipshared/0ab1/hdl" "+incdir+C:/Xilinx/Vivado/2017.4/data/xilinx_vip/include" \
"../../../bd/design_2/ip/design_2_axi4stream_vip_0_0/sim/design_2_axi4stream_vip_0_0_pkg.sv" \

vlog -work axi4stream_vip_v1_1_1  -sv2k12 "+incdir+../../../../edit_axi_stream_v1_0.srcs/sources_1/bd/design_2/ipshared/0ab1/hdl" "+incdir+C:/Xilinx/Vivado/2017.4/data/xilinx_vip/include" "+incdir+../../../../edit_axi_stream_v1_0.srcs/sources_1/bd/design_2/ipshared/0ab1/hdl" "+incdir+C:/Xilinx/Vivado/2017.4/data/xilinx_vip/include" \
"../../../../edit_axi_stream_v1_0.srcs/sources_1/bd/design_2/ipshared/fb40/hdl/axi4stream_vip_v1_1_vl_rfs.sv" \

vlog -work xil_defaultlib  -sv2k12 "+incdir+../../../../edit_axi_stream_v1_0.srcs/sources_1/bd/design_2/ipshared/0ab1/hdl" "+incdir+C:/Xilinx/Vivado/2017.4/data/xilinx_vip/include" "+incdir+../../../../edit_axi_stream_v1_0.srcs/sources_1/bd/design_2/ipshared/0ab1/hdl" "+incdir+C:/Xilinx/Vivado/2017.4/data/xilinx_vip/include" \
"../../../bd/design_2/ip/design_2_axi4stream_vip_0_0/sim/design_2_axi4stream_vip_0_0.sv" \

vlog -work xil_defaultlib  -v2k5 "+incdir+../../../../edit_axi_stream_v1_0.srcs/sources_1/bd/design_2/ipshared/0ab1/hdl" "+incdir+C:/Xilinx/Vivado/2017.4/data/xilinx_vip/include" "+incdir+../../../../edit_axi_stream_v1_0.srcs/sources_1/bd/design_2/ipshared/0ab1/hdl" "+incdir+C:/Xilinx/Vivado/2017.4/data/xilinx_vip/include" \
"../../../bd/design_2/ipshared/74a1/hdl/axi_stream_v1_0_M00_AXIS.v" \
"../../../bd/design_2/ipshared/74a1/hdl/axi_stream_v1_0_S00_AXIS.v" \
"../../../bd/design_2/ipshared/74a1/hdl/axi_stream_v1_0.v" \
"../../../bd/design_2/ip/design_2_axi_stream_0_0/sim/design_2_axi_stream_0_0.v" \
"../../../bd/design_2/sim/design_2.v" \

vlog -work xil_defaultlib \
"glbl.v"

