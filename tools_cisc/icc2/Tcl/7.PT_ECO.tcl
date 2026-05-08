#icc2_shell -f Tcl/7.PT_ECO.tcl | tee -i MCMM_off/topo/icc2_shell-7.PT_ECO.log
#icc2_shell -f Tcl/7.PT_ECO.tcl | tee -i MCMM_on/topo/icc2_shell-7.PT_ECO.log

#icc2_shell -f Tcl/7.PT_ECO.tcl | tee -i MCMM_off/WLM/icc2_shell-7.PT_ECO.log
#icc2_shell -f Tcl/7.PT_ECO.tcl | tee -i MCMM_on/WLM/icc2_shell-7.PT_ECO.log

#==================================================================================#
# MCMM: on/off
# DC mode: topo/WLM
#==================================================================================#

source -echo -verbose ../../tcl/mode_setting.tcl

#==================================================================================#
# Set variables
#==================================================================================#

set STAGE "7.PT_ECO"
set PATH_STAGE $MCMM_on_off/$TOPO_WLM/$STAGE

#==================================================================================#
# Procedures
# proc_report / proc_check_post_route
#==================================================================================#

source -echo -verbose scripts/icc2_procs.tcl

#==================================================================================#
# Open block(clock_opt)
#==================================================================================#

open_block $MCMM_on_off/$TOPO_WLM/cisc.nlib:cisc/route_opt

#==================================================================================#
# SVF recording ON
#==================================================================================#

source -echo -verbose Tcl/svf_setting.tcl

#==================================================================================#
# Report (Pre-PT_ECO)
#==================================================================================#

proc_report "pre_PT_ECO"

#==================================================================================#
# Routing Setting Confirm
# report_app_options
#==================================================================================#

#-------- Confirm Limit LVt cell (25%) --------#
report_multi_vth_constraint

#redirect -tee -file $PATH_STAGE/pre_PT_ECO-report_app_options.rpt \
  {report_app_options}
report_app_options > $PATH_STAGE/pre_PT_ECO-report_app_options.rpt
redirect -tee -file $PATH_STAGE/pre_PT_ECO-report_app_options-non_default.rpt \
  {report_app_options -non_default}

#==================================================================================#
# Report Scenarios
#==================================================================================#

redirect -tee -file $PATH_STAGE/pre_PT_ECO-report_scenarios.rpt \
  {report_scenarios}

#==================================================================================#
# ECO
#==================================================================================#

# Apply PT physical ECO guidance
source -echo -verbose ../pt/$MCMM_on_off/$TOPO_WLM/6.Routing/pt_eco_script/pt_eco_for_icc2.tcl

# HVT filler
set FILLER_HVT [list \
  SHFILL128_HVT \
  SHFILL64_HVT \
  SHFILL3_HVT \
  SHFILL2_HVT \
  SHFILL1_HVT]
# RVT filler
set FILLER_RVT [list \
  SHFILL128_RVT \
  SHFILL64_RVT \
  SHFILL3_RVT \
  SHFILL2_RVT \
  SHFILL1_RVT]
# LVT filler
set FILLER_LVT [list \
  SHFILL128_LVT \
  SHFILL64_LVT \
  SHFILL3_LVT \
  SHFILL2_LVT \
  SHFILL1_LVT]

set SH_FILLERS [get_lib_cells [concat $FILLER_HVT $FILLER_RVT $FILLER_LVT]]

change_selection [get_cells PhyEco_U1 -hier]

# Legalize ECO cells
place_eco_cells -legalize_only -eco_changed_cells \
  -legalize_mode minimum_physical_impact \
  -displacement_threshold 10 \
  -remove_filler_references $SH_FILLERS

# Set up non-timing-driven ECO routing
set_app_options -list {
  route.global.crosstalk_driven false
  route.track.crosstalk_driven false
  route.global.timing_driven false
  route.track.timing_driven false
  route.detail.timing_driven false
}

# Perform ECO routing
route_eco -reroute modified_nets_first_then_others
#route_detail -incremental true -initial_drc_from_input true

# must explicitly connect P/G pins to supply nets(logical connections, not physical metal routes)
redirect -tee -file $PATH_STAGE/post_PT_ECO-connect_pg_net.rpt \
  {connect_pg_net}

#==================================================================================#
# CHECK
#==================================================================================#

proc_check_post_route "post_PT_ECO"

#==================================================================================#
# Report (Post-PT_ECO)
#==================================================================================#

proc_report "post_PT_ECO"

#==================================================================================#
# Write
# LEF(tech, STD cell) / netlist / UPF / DEF(floorplan)
# library STD cell spacing rules / SDC / write_script(for PT)
#==================================================================================#

source -echo -verbose Tcl/write_post_Routing.tcl

#==================================================================================#
# Save block
#==================================================================================#

rename_block -to_block cisc/PT_ECO
save_block

#==================================================================================#
# SVF recording OFF
#==================================================================================#

set_svf -off

#==================================================================================#
# Exit
#==================================================================================#

exit
