#icc2_shell -f Tcl/3.Floorplan.tcl | tee -i MCMM_off/topo/icc2_shell-3.Floorplan.log
#icc2_shell -f Tcl/3.Floorplan.tcl | tee -i MCMM_on/topo/icc2_shell-3.Floorplan.log

#icc2_shell -f Tcl/3.Floorplan.tcl | tee -i MCMM_off/WLM/icc2_shell-3.Floorplan.log
#icc2_shell -f Tcl/3.Floorplan.tcl | tee -i MCMM_on/WLM/icc2_shell-3.Floorplan.log

#==================================================================================#
# MCMM: on/off
# DC mode: topo/WLM
#==================================================================================#

source -echo -verbose ../../tcl/mode_setting.tcl

#==================================================================================#
# Set variables
#==================================================================================#

set STAGE "3.Floorplan"
set PATH_STAGE $MCMM_on_off/$TOPO_WLM/$STAGE

#==================================================================================#
# Open block(Desing Library)
#==================================================================================#

open_block $MCMM_on_off/$TOPO_WLM/cisc.nlib:cisc/init_design

#==================================================================================#
# SVF recording ON
#==================================================================================#

source -echo -verbose Tcl/svf_setting.tcl

#==================================================================================#
# Floorplan
#==================================================================================#

#--------- Initial Floorplaning ---------#

# offset: up to 3~5um
#initialize_floorplan \
  -control_type die -shape L -keep_all -side_length {56 42 16 42} -core_offset {5}

# * 0.85
initialize_floorplan \
  -control_type die -shape L -keep_all -side_length {47.6 35.7 13.6 35.7} -core_offset {5}

# * 0.79
#initialize_floorplan \
  -control_type die -shape L -keep_all -side_length {44 33 13 33} -core_offset {5}

#--------- block shaping ---------#

# automatically create (shape) voltage areas
set_shaping_options -guard_band_size 10

#--------- placement(for Non SPG) ---------#

# create_placement -floorplan

#--------- Place the block ports ---------#

source Tcl/3-a.Port_Placement.tcl

#remove_ports -remove_shapes [get_ports *]

# change_selection [get_ports *clk]
# gui_zoom -window [gui_get_current_window -view] -selection

# set_individual_pin_constraints -ports [get_ports *clk] -length 0.1
# place_pins -self

#--------- congestion analysis ---------#

# Examine the congestion map
# set_ignored_layers -max_routing_layer M5

# Examine connectivity using Data Flow Flylines
# set_locked_objects [get_cells -hierarchical -filter "is_hard_macro"]

#--------- PNS ---------#

source -echo Tcl/3-b.PNS.tcl

#==================================================================================#
# Insert Boundary Cells
#==================================================================================#

# 1) Romove previous boundary rules and cells
remove_boundary_cell_rules
remove_cells [get_cells -filter {physical_status == fixed}]

# 2) Set a rule
#set_boundary_cell_rules \
  -left_boundary_cell saed32nm|saed32hvt_tt_v125c/DCAP_HVT \
  -right_boundary_cell saed32nm|saed32hvt_tt_v125c/DCAP_HVT
set_boundary_cell_rules \
  -left_boundary_cell [get_lib_cells DCAP_HVT] \
  -right_boundary_cell [get_lib_cells DCAP_HVT]

# -prefix DCAP_BND

# 3) Insert boundary cells around the core area
compile_advanced_boundary_cells \
  -target_objects [get_core_area]

# 4) Check
report_boundary_cell_rules
check_advanced_boundary_cells

#==================================================================================#
# Add Spare Cells
#==================================================================================#

set_app_options -name place.coarse.enable_spare_cell_placement -value true ;# default: true
#    Enables spare cell placement. When this app option is set to "true",
#    cells that are unconnected will be distributed evenly over the placeable area.
#    When set to false, spare cells are still placed, but not spread out evenly.

#set SPARE_NUM_CELLS [list \
  INVX1_HVT 10 \
  INVX2_HVT 8 \
  INVX4_HVT 4 \
  NBUFFX2_HVT 10 \
  NBUFFX4_HVT 8 \
  NBUFFX8_HVT 4 \
  NAND2X1_HVT 6 \
  NOR2X1_HVT 6 \
  AOI21X1_HVT 4 \
  OAI21X1_HVT 4 \
  NAND3X1_HVT 3 \
  NOR3X1_HVT 3 \
  MUX21X1_HVT 4 \
  AND2X1_HVT 2 \
  OR2X1_HVT 2 \
  INVX2_RVT 4 \
  NBUFFX4_RVT 4]

# half
set SPARE_NUM_CELLS [list \
  INVX1_HVT 5 \
  INVX2_HVT 4 \
  INVX4_HVT 2 \
  NBUFFX2_HVT 5 \
  NBUFFX4_HVT 4 \
  NBUFFX8_HVT 2 \
  NAND2X1_HVT 3 \
  NOR2X1_HVT 3 \
  AOI21X1_HVT 2 \
  OAI21X1_HVT 2 \
  NAND3X1_HVT 2 \
  NOR3X1_HVT 2 \
  MUX21X1_HVT 2 \
  AND2X1_HVT 1 \
  OR2X1_HVT 1 \
  INVX2_RVT 2 \
  NBUFFX4_RVT 2]

add_spare_cells -cell_name SPARE -num_cells $SPARE_NUM_CELLS

set_placement_status legalize_only [get_flat_cells -filter is_spare_cell]

# must explicitly connect P/G pins to supply nets(logical connections, not physical metal routes)
redirect -tee -file $PATH_STAGE/connect_pg_net.rpt \
  {connect_pg_net}

#==================================================================================#
# Write & Save
#==================================================================================#

# Write out the floorplan for ICC II
# Capture all floorplan information for later re-use in ICC II
write_floorplan -force -output $MCMM_on_off/$TOPO_WLM/write_$STAGE/cisc.fp

# Write out floorplan information for DC-G
write_floorplan -force -format icc -output $MCMM_on_off/$TOPO_WLM/write_$STAGE/cisc.fp.dc \
  -net_types {power ground} -include_physical_status {fixed locked}
#write_floorplan -force -format icc -output $MCMM_on_off/$TOPO_WLM/write/cisc.fp.dc \
  -net_types {power ground} -include_physical_status {fixed locked} -exclude {pins}

rename_block -to_block cisc/floorplan
save_block

#==================================================================================#
# SVF recording OFF
#==================================================================================#

set_svf -off

#==================================================================================#
# Exit
#==================================================================================#

#start_gui
exit
