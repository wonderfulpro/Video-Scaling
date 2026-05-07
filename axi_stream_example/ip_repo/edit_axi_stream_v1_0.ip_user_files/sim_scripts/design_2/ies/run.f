-makelib ies_lib/xil_defaultlib -sv \
  "C:/Xilinx/Vivado/2017.4/data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv" \
-endlib
-makelib ies_lib/xpm \
  "C:/Xilinx/Vivado/2017.4/data/ip/xpm/xpm_VCOMP.vhd" \
-endlib
-makelib ies_lib/axis_infrastructure_v1_1_0 \
  "../../../../edit_axi_stream_v1_0.srcs/sources_1/bd/design_2/ipshared/0ab1/hdl/axis_infrastructure_v1_1_vl_rfs.v" \
-endlib
-makelib ies_lib/axis_protocol_checker_v1_2_1 \
  "../../../../edit_axi_stream_v1_0.srcs/sources_1/bd/design_2/ipshared/2b14/hdl/axis_protocol_checker_v1_2_vl_rfs.v" \
-endlib
-makelib ies_lib/xil_defaultlib -sv \
  "../../../bd/design_2/ip/design_2_axi4stream_vip_0_0/sim/design_2_axi4stream_vip_0_0_pkg.sv" \
-endlib
-makelib ies_lib/axi4stream_vip_v1_1_1 -sv \
  "../../../../edit_axi_stream_v1_0.srcs/sources_1/bd/design_2/ipshared/fb40/hdl/axi4stream_vip_v1_1_vl_rfs.sv" \
-endlib
-makelib ies_lib/xil_defaultlib -sv \
  "../../../bd/design_2/ip/design_2_axi4stream_vip_0_0/sim/design_2_axi4stream_vip_0_0.sv" \
-endlib
-makelib ies_lib/xil_defaultlib \
  "../../../bd/design_2/ipshared/74a1/hdl/axi_stream_v1_0_M00_AXIS.v" \
  "../../../bd/design_2/ipshared/74a1/hdl/axi_stream_v1_0_S00_AXIS.v" \
  "../../../bd/design_2/ipshared/74a1/hdl/axi_stream_v1_0.v" \
  "../../../bd/design_2/ip/design_2_axi_stream_0_0/sim/design_2_axi_stream_0_0.v" \
  "../../../bd/design_2/sim/design_2.v" \
-endlib
-makelib ies_lib/xil_defaultlib \
  glbl.v
-endlib

