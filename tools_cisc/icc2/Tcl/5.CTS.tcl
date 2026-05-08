#icc2_shell -f Tcl/5.CTS.tcl | tee -i MCMM_off/topo/icc2_shell-5.CTS.log
#icc2_shell -f Tcl/5.CTS.tcl | tee -i MCMM_on/topo/icc2_shell-5.CTS.log

#icc2_shell -f Tcl/5.CTS.tcl | tee -i MCMM_off/WLM/icc2_shell-5.CTS.log
#icc2_shell -f Tcl/5.CTS.tcl | tee -i MCMM_on/WLM/icc2_shell-5.CTS.log

#==================================================================================#
# MCMM: on/off
# DC mode: topo/WLM
#==================================================================================#

source -echo -verbose ../../tcl/mode_setting.tcl

#==================================================================================#
# Set variables
#==================================================================================#

set STAGE "5.CTS"
set PATH_STAGE $MCMM_on_off/$TOPO_WLM/$STAGE

#==================================================================================#
# Procedures
# proc_report / proc_check_post_route
#==================================================================================#

source -echo -verbose scripts/icc2_procs.tcl

#==================================================================================#
# Open block(place_opt)
#==================================================================================#

open_block $MCMM_on_off/$TOPO_WLM/cisc.nlib:cisc/place_opt

#==================================================================================#
# SVF recording ON
#==================================================================================#

source -echo -verbose Tcl/svf_setting.tcl

#==================================================================================#
# Report (Pre-CTS)
# ensure that there are no issues that will prevent "place_opt" from doing its job
#==================================================================================#

proc_report "pre_CTS"

#-------- clocks --------#
current_mode
current_mode func

redirect -tee -file $PATH_STAGE/pre_CTS-report_clocks.rpt \
  {report_clocks}
redirect -tee -file $PATH_STAGE/pre_CTS-report_clocks-skew.rpt \
  {report_clocks -skew}
redirect -tee -file $PATH_STAGE/pre_CTS-report_clocks-groups.rpt \
  {report_clocks -groups}

#report_clock_qor -mode func
#report_clock_qor -mode test

#-------- Ports --------#
report_ports [get_ports clk]

#==================================================================================#
# CTS Setting
#==================================================================================#

#-------- Confirm Limit LVt cell (25%) --------#
report_multi_vth_constraint

#-------- Fanout Constraint --------#
set_app_options -name cts.common.max_fanout -value 40 ;# default: 1000000
#    Fanout constraint for clock tree synthesis.
#    This option sets a fanout constraint for clock tree synthesis in the synthesize_clock_trees command.
#    Clock tree synthesis will ensure that clock tree cells do not drive more than max_fanout cells.

#-------- CTS Setting and NDR rules --------#
source Tcl/5-a.cts_ex_ndr.tcl

#-------- Confirm scenario --------#
get_scenario -filter active&&hold

redirect -tee -file $PATH_STAGE/pre_CTS-report_scenarios.rpt \
  {report_scenarios}

#set_scenario_status test.ff_125c -hold true

#-------- for hold fixing --------#
#      Control what cells are used to fix hold violations
set_lib_cell_purpose -exclude hold [get_lib_cells]
set_lib_cell_purpose -include hold [get_lib_cells "*/NBUFFX2_HVT */NBUFFX4_HVT */NBUFFX8_HVT"]
set_lib_cell_purpose -include hold [get_lib_cells "*/NBUFFX2_RVT */NBUFFX4_RVT */NBUFFX8_RVT"]

suppress_message ATTR-11
redirect -tee -file $PATH_STAGE/pre_CTS-report_lib_cells-NBUFFX.rpt \
  {report_lib_cells -object [get_lib_cells "*/NBUFFX*"] -columns all}
unsuppress_message ATTR-11

#      Control the effort for hold fixing
set_app_options -name clock_opt.hold.effort -value high
#    default: medium
#    In version O-2018.06 and earlier versions,
#    this application option controls the hold fixing effort in clock_opt flows.
#    Starting with version O-2018.06-SP1, this application option has no effect.

#-------- scan chains reordering --------#
#      Enable scan chains reordering to minimize branch crossings.
#      Can reduce hold time violations in te scan chain
#set_app_options -name opt.dft.clock_aware_scan_reorder -value true;# default: false

#-------- CRPR --------#
#      Enable clock reconvergence pessimism removal
set_app_options -name time.remove_clock_reconvergence_pessimism -value true ;# default: false

#-------- Enable GR in CTS of "build_clock" --------#
#      "build_clock" sequence
#      = 1. CTS(cts.compile.* / initial clock tree synthesis or building of the clock trees)
#        2. CTO(cts.optimize.* / clock tree optimization)
#      By default, CTS uses virtual routing, but CTO uses global routing
#      If i enable below app option, GR will also be used during the CTS step
set_app_options -name cts.compile.enable_global_route -value true ;# default: false

#-------- local skew optimization --------#
# - Timing aware clustering
# - Automatic derivation of target skew
# - Local skew optimization during CTO
# When using CCD, local skew CTS and CTO are enabled by default
# below both default: false
set_app_options -list {
  cts.compile.enable_local_skew true
  cts.optimize.enable_local_skew true
}

#-------- CCD and Boundary Registers --------#
#set_app_options -name ccd.optimize_boundary_timing -value false;# default: true
#set_app_options -name ccd.ignore_ports_for_boundary_identification -value {}
#    honored only when the ccd.optimize_boundary_timing application option is false.

#-------- Restricting the Amount of CCD Skewing --------#
#      By default, CCD skews as much as needed to meet the timing
#set_app_options -name ccd.max_prepone -value #;# default: auto
#set_app_options -name ccd.max_postpone -value #;# default: auto

#-------- Skipping Path Groups during CCD --------#
#      - Configure CCD to skip the clock pins that belong to particular path groups
#        during clock latency adjustment.(only honored during "final_opto")
#      - Datapath optimization will still be performed on these path groups.
#set_app_options -name ccd.skip_path_groups \
                -value { pathegroup1 {scenarioA pathgroup2} }

#!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!#
#-------- Hold Criticality during CCD --------#
#      - set the effort level to control hold degradation during ccd setup optimization.
#      - Higher effort level will result in better hold timing during CCD optimization
#        but setup timing improvement during CCD can reduce.
#ccd.hold_control_effort low;# default: low
#!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!#

#-------- etc --------#
#set_app_options -list { \
  cts.common.enable_dirty_design_mode false \
  cts.compile.fix_clock_tree_sinks false \
  clock_opt.place.effort medium \
  clock_opt.place.congestion_effort medium \
  cts.compile.enable_cell_relocation all \
  opt.common.allow_physical_feedthrough false \
}

#-------- IO latency update --------#
#foreach_in_collection mode [all_modes] { \
   current_mode $mode \
   set_latency_adjustment_options -exclude_clocks "*";# Limiting auto-latency update \
   set_latency_adjustment_options -reference_clock PCI_CLK -clocks_to_update v_PCI_CLK \
}

#-------- Layer Optimization --------#
# for version 2019 or later
# Route Driven Extraction(RDE) computes a statistical model for VR nets based on actual global Routing data
# RDE capture occurs twice in the flow at the beginning of "place_opt" and "clock_opt(final_opto)
# RDE replaces GRLB(Global Route Layer Binning)
set_app_options -name opt.common.enable_rde -value true

#-------- for GUI --------#
#      Turn off power grid visibility...
#gui_set_setting -window [gui_get_current_window -types Layout -mru] -setting showRoutedGround -value false
#gui_set_setting -window [gui_get_current_window -types Layout -mru] -setting showRoutedPower -value false
#      Enable VA visibility
#gui_set_setting -window [gui_get_current_window -types Layout -mru] -setting showVoltageArea -value true

#-------- for DFT --------#
#reset_app_options opt.dft.optimize_scan_chain
#get_app_option_value -name opt.dft.optimize_scan_chain
set_app_options -list {opt.dft.optimize_scan_chain false}

#-------- enable CCD --------#
#source scripts/margins_for_ccd.tcl
set_app_options -name clock_opt.flow.enable_ccd -value true ;# default: true

#-------- Pre-Existing Clock Buffers Are Removed --------#
set_app_options -name cts.compile.remove_existing_clock_trees -value true ;# default: true

#-------- report_app_options --------#
#redirect -tee -file $PATH_STAGE/pre_CTS-report_app_options.rpt \
  {report_app_options}
report_app_options > $PATH_STAGE/pre_CTS-report_app_options.rpt
redirect -tee -file $PATH_STAGE/pre_CTS-report_app_options-non_default.rpt \
  {report_app_options -non_default}

#==================================================================================#
# CHECK
#==================================================================================#

sh rm -rf $PATH_STAGE/check_design-pre_clock_tree_stage.log

redirect -tee -file $PATH_STAGE/pre_CTS-check_design-checks+pre_clock_tree_stage.rpt \
  {check_design -checks pre_clock_tree_stage \
                -ems_database $PATH_STAGE/check_design-pre_clock_tree_stage.ems \
                -log_file     $PATH_STAGE/check_design-pre_clock_tree_stage.log}

#==================================================================================#
# Report Scenarios
#==================================================================================#

redirect -tee -file $PATH_STAGE/pre_CTS-report_scenarios.rpt \
  {report_scenarios}

#==================================================================================#
# clock_opt
#==================================================================================#

# clock_opt    # clock-opt Optimization
#       [-list_only]           (List sub-steps of clock_opt flow [ build_clock route_clock final_opto ])
#       [-from ]               (Run subset of clock_opt flow starting with specified step)
#       [-to ]                 (Run subset of clock_opt flow ending with specified step)

#clock_opt

#=================== to route_clock ===================#
redirect -tee -file $PATH_STAGE/clock_opt-to+route_clock.rpt \
  {clock_opt -to route_clock}

proc_report "to_route_clock"

#return

#report_clock_timing -type skew -modes func -corners ss_125c

#=================== Post-CTS Optimization ===================#
redirect -tee -file $PATH_STAGE/clock_opt-from+final_opto.rpt \
  {clock_opt -from final_opto}

#    clock-net focused routing, to reconnect any register clock pins that may have been disconnected by optimization
#    but, vertsion 2019 or later, don't need to do below command?
#route_group -all_clock_nets

proc_report "from_final_opto"

#============ improve skew further post-route to help timing? ============#
#synthesize_clock_trees -postroute

#report_qor -summary
#report_clock_timing -type skew -modes func -corners ss_125c

#==================================================================================#
# Report (Post-place_opt)
#==================================================================================#

#-------- for checking congestion in GUI --------#
#route_global -effort_level minimum -congestion_map_only true
#      analyze congestion map. Channel issues?
#route_global -effort_level low -congestion_map_only true
#route_global -effort_level medium -congestion_map_only true
#route_global -effort_level high -congestion_map_only true

#-------- clocks --------#
current_mode
current_mode func

redirect -tee -file $PATH_STAGE/post_CTS-report_clocks.rpt \
  {report_clocks}
redirect -tee -file $PATH_STAGE/post_CTS-report_clocks-skew.rpt \
  {report_clocks -skew}
redirect -tee -file $PATH_STAGE/post_CTS-report_clocks-groups.rpt \
  {report_clocks -groups}

#-------- report_clock_qor --------#
redirect -tee -file $PATH_STAGE/post_CTS-report_clock_qor.rpt \
  {report_clock_qor}
redirect -tee -file $PATH_STAGE/post_CTS-report_clock_qor-type+area.rpt \
  {report_clock_qor -type area}
redirect -tee -file $PATH_STAGE/post_CTS-report_clock_qor-type+local_skew.rpt \
  {report_clock_qor -type local_skew}
#report_clock_qor -mode func -corner ss_125c
report_clock_qor -type robustness -mode func -corner 0p78v -robustness_corner 1p05v
report_clock_qor -type robustness -mode func -corner 0p78v -robustness_corner 0p78v_bc
report_clock_qor -type robustness -mode func -corner 0p78v_bc -robustness_corner 1p05v_bc
report_clock_qor -type robustness -mode func -corner 1p05v -robustness_corner 1p05v_bc

#-------- report_clock_timing --------#
report_clock_timing -type skew
report_clock_timing -type skew -verbose
report_clock_timing -type skew -hold
report_clock_timing -type skew -hold -verbose
report_clock_timing -type interclock_skew
report_clock_timing -type interclock_skew -verbose
report_clock_timing -type interclock_skew -hold
report_clock_timing -type interclock_skew -hold -verbose

#-------- report_timing --------#
redirect -tee -file $PATH_STAGE/post_CTS-report_timing.rpt \
  {report_timing}
redirect -tee -file $PATH_STAGE/post_CTS-report_timing-report_by+scenario.rpt \
  {report_timing -report_by scenario}
redirect -tee -file $PATH_STAGE/post_CTS-report_timing-report_by+group.rpt \
  {report_timing -report_by group}
redirect -tee -file $PATH_STAGE/post_CTS-report_timing-report_by+scenario-delay_type+min.rpt \
  {report_timing -report_by scenario -delay_type min}

#-------- use GUI --------#
#      You may want to look at the worst paths in the GUI using
#      Window -> Timing Analysis Window
#      If the timing is not up-to date, click on the "update" button.
#      Select the red bin on the left.
#      Select the worst path at the bottom, right click and select "Inspect Worst Paths"
#      In the PathInspector view, select the data path then look at the Layout in the GUI

#      You might want to add keepout margins to all the hard macros
#      (thy were removed intentionally to make things more interesting!)
#      After you apply them, make sure you turn on keepout visibility to
#      see them (View Settings->Cell->Keepout Margin
# source scripts/keepouts.tcl

#==================================================================================#
# Save block
#==================================================================================#

rename_block -to_block cisc/clock_opt
save_block

#==================================================================================#
# SVF recording OFF
#==================================================================================#

set_svf -off

#==================================================================================#
# Exit
#==================================================================================#

exit
