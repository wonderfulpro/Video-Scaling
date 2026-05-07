vlib work
vlib activehdl

vlib activehdl/xil_defaultlib

vmap xil_defaultlib activehdl/xil_defaultlib

vlog -work xil_defaultlib  -v2k5 \
"../../../bd/design_1/ipshared/74a1/hdl/axi_stream_v1_0_M00_AXIS.v" \
"../../../bd/design_1/ipshared/74a1/hdl/axi_stream_v1_0_S00_AXIS.v" \
"../../../bd/design_1/ipshared/74a1/hdl/axi_stream_v1_0.v" \
"../../../bd/design_1/ip/design_1_axi_stream_0_0/sim/design_1_axi_stream_0_0.v" \
"../../../bd/design_1/ip/design_1_axi_stream_0_1/sim/design_1_axi_stream_0_1.v" \
"../../../bd/design_1/sim/design_1.v" \


vlog -work xil_defaultlib \
"glbl.v"

