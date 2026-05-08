#icc2_shell -f Tcl/6.Routing.tcl | tee -i MCMM_off/topo/icc2_shell-6.Routing.log
#icc2_shell -f Tcl/6.Routing.tcl | tee -i MCMM_on/topo/icc2_shell-6.Routing.log

#icc2_shell -f Tcl/6.Routing.tcl | tee -i MCMM_off/WLM/icc2_shell-6.Routing.log
#icc2_shell -f Tcl/6.Routing.tcl | tee -i MCMM_on/WLM/icc2_shell-6.Routing.log

#==================================================================================#
# MCMM: on/off
# DC mode: topo/WLM
#==================================================================================#

source -echo -verbose ../../tcl/mode_setting.tcl

#==================================================================================#
# Set variables
#==================================================================================#

set STAGE "6.Routing"
set PATH_STAGE $MCMM_on_off/$TOPO_WLM/$STAGE

#==================================================================================#
# Procedures
# proc_report / proc_check_post_route
#==================================================================================#

source -echo -verbose scripts/icc2_procs.tcl

#==================================================================================#
# Open block(clock_opt)
#==================================================================================#

open_block $MCMM_on_off/$TOPO_WLM/cisc.nlib:cisc/clock_opt

#==================================================================================#
# SVF recording ON
#==================================================================================#

source -echo -verbose Tcl/svf_setting.tcl

#==================================================================================#
# Report (Pre-Routing)
#==================================================================================#

proc_report "pre_Routing"

#==================================================================================#
# Secondary PG Pin Connections
# Secondary PG Pins(e.g. backup power/ground for always-on cells) should be routed first
#==================================================================================#

#      Check the power supplies
redirect -tee -file $PATH_STAGE/pre_Routing-report_power_domains.rpt \
  {report_power_domains}

#      Set application options that are common to all route operations
#set_app_options -list {
#  route.common.number_of_secondary_pg_pin_connections 2
#  route.common.separate_tie_off_from_secondary_pg true }
# 1. default: 0, which means that there is no maximum.
# 2. default: false, tie-off connections and secondary PG power connections are considered the same nets,
#    so non-default routing rules, minimum and maximum layer constraints, and other constraints on the net
#    apply to both tie-off connections and secondary PG power connections
#    ture => only to the secondary PG power connections

#-------- NDRs for Secondary PG Routing --------#
#if {[get_routing_rules -quiet VDDwide] != ""} {remove_routing_rules VDDwide }

#create_routing_rule VDDwide -widths {M1 0.1 M2 0.1 M3 0.1} -taper_distance 0.2

#set_routing_rule [get_nets VDD] -rule VDDwide \
  -min_routing_layer M2 \
  -min_layer_mode allow_pin_connection \
  -max_routing_layer M3

#-------- Secondary PG Routing --------#
#route_group -nets {VDD}

#==================================================================================#
# Routing Setting
# 1. Via and Wire Optimization
# 2. Antenna / Crosstalk
# 3. Apply Routing Guides/Blockages, if needed
# 4. Controlling Scope for Rerouting
# 5. Align ICC II and PrimeTime Settings
# 6. etc. (route.detail.force_max_number_iterations)
#==================================================================================#

source -echo -verbose Tcl/6.Routing-setting.tcl

#-------- Confirm Limit LVt cell (25%) --------#
report_multi_vth_constraint

#==================================================================================#
# CHECK
#==================================================================================#

sh rm -rf $PATH_STAGE/check_design-pre_route_stage.log

#      check for any issues that might cause problems during routing
#      the app option allows for more detailed reporting
set_app_options -name route.common.verbose_level -value 1 ;# default: 0

redirect -tee -file $PATH_STAGE/pre_Routing-check_design-checks+pre_route_stage.rpt \
  {check_design -checks pre_route_stage \
                -ems_database $PATH_STAGE/check_design-pre_route_stage.ems \
                -log_file     $PATH_STAGE/check_design-pre_route_stage.log}

set_app_options -name route.common.verbose_level -value 0

# Examine the EMS messages using the GUI

#==================================================================================#
# Report Scenarios
#==================================================================================#

redirect -tee -file $PATH_STAGE/pre_Routing-report_scenarios.rpt \
  {report_scenarios}

#==================================================================================#
# Critical Nets Routing
#==================================================================================#

# route_group -nets {crit_net_1 crit_net_2 ...}

#==================================================================================#
# route_auto
#==================================================================================#

redirect -tee -file $PATH_STAGE/route_auto.rpt \
  {route_auto}

#Usage: route_auto    # Perform auto route
#        [-max_detail_route_iterations <int>]
#                               (max number of detailed routing iterations (default 40):
#                                Range: 1 to 1000)
#        [-stop_after_track_assignment (false|true)]
#                               (stop after track assignment (default false))
#        [-save_after_global_route (false|true)]
#                               (save cell after global route (default false))
#        [-save_after_track_assignment (false|true)]
#                               (save cell after track assignment (default false))
#        [-save_after_detail_route (false|true)]
#                               (save cell after detail route (default false))
#        [-save_cell_prefix <string>]
#                               (prefix to use for saving cells (default auto))
#        [-reuse_existing_global_route (false|true)]
#                               (do incremental routing in gr (default false))
#        [-route_nondefault_nets_first (false|true)]
#                               (route non-default rule nets first (default false))

#route_global
#route_track
#route_detail

proc_check_post_route "route_auto"

#==================================================================================#
# Report (Post-route_auto)
#==================================================================================#

proc_report "route_auto"

#==================================================================================#
# Save block
#==================================================================================#

rename_block -to_block cisc/route_auto
save_block

####################################################################################
####################################################################################
####################################################################################

#==================================================================================#
# Post-Route Optimization
#==================================================================================#

#--------------------- Power and CCD ---------------------#
report_app_options route_opt.*

set_app_options -list {
  route_opt.flow.enable_power true
  route_opt.flow.enable_ccd true
  route_opt.flow.enable_clock_power_recovery auto
}
# 1. default: true
#    Specifies whether the route_opt command enables power optimization.
#    By default, power type is determined based on scenario settings as shown in the table below.
#    If this app option is set to false, power optimization will be disabled regardless of scenario settings.
# 2. default: false
#    Specifies whether concurrent clock and data optimization is enabled in the route_opt command.
#    Enabling concurrent clock and data optimization helps setup timing closure.
# 3. default: auto
#    Enables power or area recovery from clock cells and registers
#    during the route_opt command; applies to both the concurrent clock and data (CCD) and non-CCD flows.
#    During power or area recovery, CCD performs clock cell sizing, clock repeater removal, clock repeater sizing and flip-flop sizing.
#    auto: dynamic power recovery / power: dynamic power or leakage power or both recovery
#    area: Area recovery CCD / none: disable power recovery or area recovery CCD
#    details: refer to manual
# 4. default: fusion_adv

#--------------------- Enable StarRC Extraction ---------------------#
#set_app_options -name extract.starrc_mode -value in_design ;# default: fusion_adv

#set_starrc_in_design -config ./Tcl/6-b.starrc_config.txt -validate true
#    Loads and validates a configuration file for running In-Design or fusion extraction with the StarRC engine.

#report_starrc_in_design

#--------------------- Setting for DRC Fixing ---------------------#
# Every route_opt includes and ECO route, to patch up broken connections.
# In some cases, the number of ECO loops might not be sufficient to close DRC violations.

set_app_options -list {
  route.detail.eco_max_number_of_iterations 20
  route.detail.force_max_number_iterations  true
}
# 1. default: -1
#    Controls the number of detail route iterations during the route_eco and route_opt commands.
#    The default is -1, which means that the route_eco and route_opt commands determine the number of iterations
#    (route_opt performs 5 by default).
# 2. default: false
#    Controls whether the maximum number of iterations must be run when DRCs do not converge.

#--------------------- route_opt - 1: Global Rough Fix ---------------------#
redirect -tee -file $PATH_STAGE/route_opt-1.rpt \
  {route_opt}

proc_report "route_opt-1"

#--------------------- route_opt - 2: Timing Refinement (PBA) ---------------------#
set_app_options -list {
  time.pba_optimization_mode                                       exhaustive
  route.detail.eco_route_use_soft_spacing_for_timing_optimization  false
}
# 1. default: none
#    - That is, when you specify none (the default), path-based analysis is not applied.
#    - When you specify path, path-based analysis is applied to the worst GBA path to each endpoint.
#    - When you specify exhaustive, an exhaustive path search algorithm is applied to determine worst pba path to an endpoint.
#    The app-option currently applies for route_opt command with PrimeTime Delay Calculation enabled.
#    This app-option also controls the behavior of report_timing, report_global_timing and report_qor
#    when -pba_mode option is not specifed
# 2. default: true
#    Enables (true) or disables (false) soft-rule-based timing optimization during ECO routing.
#    This option works only if the route.detail.timing_driven application option is set to true.
#    The router creates soft timing rules in order to improve the timing.
#    While this is good during the early stages, this can lead to convergence issues.
#    It is therefore recommended to turn this feature off for the second route_opt.

redirect -tee -file $PATH_STAGE/route_opt-2.rpt \
  {route_opt}

proc_report "route_opt-2"

#--------------------- route_opt - 3: ECO + Size-only Clean-up ---------------------#
set_app_options -list {
  route_opt.flow.enable_ccd false
  route_opt.flow.enable_power true
  route_opt.flow.size_only_mode equal_or_smaller
}
# 3. default: ""
#    Controls whether the route_opt command runs the size-only flow.
#    Specifies whether the route_opt command runs in the size-only flow and avoids inserting any repeaters.
#    equal_or_smaller: Allows resizing a cell to those library cells
#                      that have the same or smaller physical area than the original cell.

redirect -tee -file $PATH_STAGE/route_opt-3.rpt \
  {route_opt}

proc_report "route_opt-3"

#--------------------- (Optionally) CTO ---------------------#
#synthesize_clock_trees -postroute -routed_clock_stage detail_with_signal_routes
#    To opimize clock tree skew/latency (for classic CTS flow only) after route_opt.
#    If CCD is enabled, the command will only fix logical DRCs.

proc_check_post_route "route_opt-3"

#--------------------- Manually DRC Fix ---------------------#
# Verifies and reports routing design rule checking (DRC) violations, net opens,
# antenna rule violations, voltage-area rule violations, and via conversion rates
# GUI DRC analysis / Error browser

#      DRC errors?
# set_app_options -name route.detail.repair_shorts_over_macros_effort_level -value string
# route_detail -incremental true -initial_drc_from_input true
# -coordinates { {11x1 11y1} {urx1 ury1} ...}

#      Shorts? can't be fixed? Try deleting shapes, then run:
# (remove_routes -nets ...) or (remove nets in GUI)
# route_eco -utilize_dangling_wires true -open_net_driven true

#==================================================================================#
# Write
# LEF(tech, STD cell) / netlist / UPF / DEF(floorplan)
# library STD cell spacing rules / SDC / write_script(for PT)
#==================================================================================#

source -echo -verbose Tcl/write_post_Routing.tcl

#==================================================================================#
# Save block
#==================================================================================#

rename_block -to_block cisc/route_opt
save_block

#==================================================================================#
# SVF recording OFF
#==================================================================================#

set_svf -off

#==================================================================================#
# ECO Fusion Workflow
# Blends IC Compiler II, StarRC and PrimeTime in a single, ICCII-native innovation system.
# ICC II PDF p9-48
#==================================================================================#

#----- Set up PrimeTime. Liberty DBs required - add to search path -----#
#lappend search_path "/home/user/Desktop/all_lab_student/lib/dbs_nwell"
#set_pt_options -pt_exec /tools/synopsys/pts/L-2016.06-SP2/bin/pt_shell
#    Error: Please use M-2017.06-SP3-1 and beyond PrimeTime executable. (EOPT-001)

#----- Set up StarRC signoff extraction. -----#
#set_app_options -name extract.starrc_mode -value true
#set_starrc_options -config Tcl/6-b.starrc_config.txt

#eco_opt -types "setup hold" -pba_mode path|exhaustive -physical_mode open_site

#----- Generate timing reports. Do NOT use report_qor/report_timing -----#
#check_pt_qor -pba_mode path|exhaustive
#check_pt_qor -max_paths 5 -to regB

#==================================================================================#
# Exit
#==================================================================================#

exit
