vlib modelsim_lib/work
vlib modelsim_lib/msim

vlib modelsim_lib/msim/xil_defaultlib

vmap xil_defaultlib modelsim_lib/msim/xil_defaultlib

vlog -work xil_defaultlib -64 -incr \
"../../../bd/design_1/ipshared/74a1/hdl/axi_stream_v1_0_M00_AXIS.v" \
"../../../bd/design_1/ipshared/74a1/hdl/axi_stream_v1_0_S00_AXIS.v" \
"../../../bd/design_1/ipshared/74a1/hdl/axi_stream_v1_0.v" \
"../../../bd/design_1/ip/design_1_axi_stream_0_0/sim/design_1_axi_stream_0_0.v" \
"../../../bd/design_1/ip/design_1_axi_stream_0_1/sim/design_1_axi_stream_0_1.v" \
"../../../bd/design_1/sim/design_1.v" \


vlog -work xil_defaultlib \
"glbl.v"

