#icc2_shell -f Tcl/4.Placement.tcl | tee -i MCMM_off/topo/icc2_shell-4.Placement.log
#icc2_shell -f Tcl/4.Placement.tcl | tee -i MCMM_on/topo/icc2_shell-4.Placement.log

#icc2_shell -f Tcl/4.Placement.tcl | tee -i MCMM_off/WLM/icc2_shell-4.Placement.log
#icc2_shell -f Tcl/4.Placement.tcl | tee -i MCMM_on/WLM/icc2_shell-4.Placement.log

#==================================================================================#
# MCMM: on/off
# DC mode: topo/WLM
#==================================================================================#

source -echo -verbose ../../tcl/mode_setting.tcl

#==================================================================================#
# Set variables
#==================================================================================#

set STAGE "4.Placement"
set PATH_STAGE $MCMM_on_off/$TOPO_WLM/$STAGE

#==================================================================================#
# Procedures
# proc_report / proc_check_post_route
#==================================================================================#

source -echo -verbose scripts/icc2_procs.tcl

#==================================================================================#
# Open block(Floorplan)
#==================================================================================#

open_block $MCMM_on_off/$TOPO_WLM/cisc.nlib:cisc/floorplan

#==================================================================================#
# SVF recording ON
#==================================================================================#

source -echo -verbose Tcl/svf_setting.tcl

#==================================================================================#
# Common Setting
#==================================================================================#

#source -echo ./rm_setup/icc2_pnr_setup.tcl

#==================================================================================#
# Report (Pre-Placement)
# ensure that there are no issues that will prevent "place_opt" from doing its job
#==================================================================================#

proc_report "pre_placement"

#-------- no Ideal net? --------#
redirect -tee -file $PATH_STAGE/pre_placement-get_flat_nets-quiet-filter+is_ideal.rpt \
  {get_flat_nets -quiet -filter is_ideal}

#-------- siganl routing limit --------#
redirect -tee -file $PATH_STAGE/pre_placement-report_ignored_layers.rpt \
  {report_ignored_layers}

#-------- routing_direction --------#
redirect -tee -file $PATH_STAGE/pre_placement-routing_direction.rpt \
  {get_attribute [get_layers "M?"] routing_direction}

#-------- site symmetry --------#
redirect -tee -file $PATH_STAGE/pre_placement-unit_symmetry.rpt \
  {get_attribute [get_site_defs unit] symmetry}

#-------- mulicore run? --------#
redirect -tee -file $PATH_STAGE/pre_placement-report_host_options.rpt \
  {report_host_options}

#-------- scan_chain --------#
get_scan_chain_count
redirect -tee -file $PATH_STAGE/pre_placement-check_scan_chain.rpt \
  {check_scan_chain}

#-------- Analyze high fanout nets --------#
redirect -tee -file $PATH_STAGE/pre_placement-report_net_fanout-high_fanout.rpt \
  {report_net_fanout -high_fanout}
redirect -tee -file $PATH_STAGE/pre_placement-report_net_fanout-threshold+60.rpt \
  {report_net_fanout -threshold 60}
redirect -tee -file $PATH_STAGE/pre_placement-report_net_fanout-threshold+10.rpt \
  {report_net_fanout -threshold 10}

#-------- To see only data-path high-fanout nets, you need to run these commands: --------#
mark_clock_trees

report_net_fanout -threshold 60 [get_flat_nets -filter net_type==signal]
redirect -tee -file $PATH_STAGE/pre_placement-report_net_fanout-threshold+10+(get_flat_nets-filter+net_type==signal).rpt \
  {report_net_fanout -threshold 10 [get_flat_nets -filter net_type==signal]}

mark_clock_trees -clear

#==================================================================================#
# Placement Setting
#==================================================================================#

#-------- Limit LVt cell (25%) --------#
report_multi_vth_constraint
#    Reports percentage vth enable/disable status, low vth percentage limit and cost type.
set_multi_vth_constraint -low_vt_percentage 24.5 -cost cell_count
#    Enable percentage vth flow, set low vth percentage limit and cost type.
report_multi_vth_constraint

#-------- Tie-cell --------#
#      Enable tie-cells
set TIE_LIB_CELL_PATTERN_LIST "*/TIE*" ;# A list of TIE lib cell patterns to be included for optimization;
# Example : set TIE_LIB_CELL_PATTERN_LIST "*/TIE* */ttt*"
set_lib_cell_purpose -include optimization [get_lib_cells $TIE_LIB_CELL_PATTERN_LIST]
set_dont_touch [get_lib_cells $TIE_LIB_CELL_PATTERN_LIST] false
#      Limit the fanout of each tie cell to 8
set_app_options -list {opt.tie_cell.max_fanout 8}

#-------- Auto Path group --------#
#      If you want to separate the input/output/inout from the reg2reg paths:
# set_app_options -list {time.enable_io_path_groups true}

#-------- Power --------#
# report_scenarios
#    Enable leakage, dynamic or total power optimization (default mode is none)

# set_app_options -name opt.power.mode -value total
#    There are four modes for power optimization: none, leakage, dynamic and total (leakage + dynamic).
#    Please make sure at least 1 corner is appropriately power enabled (-leakage or -dynamic).
#    Please use opt.power.effort app-option to enable higher effort power optimization flows.
#    !!! This app-option has been "deprecated". Please use place_opt.flow.enable_power <true/false>,
#    !!! clock_opt.flow.enable_power <true/false> or route_opt.flow.enable_power <true/false>.
# report_app_options opt.power.effort

set_app_options -name place_opt.flow.enable_power -value true
# default: true
#    Specifies whether the place_opt command enables power optimization.
#    By default, power type is determined based on scenario settings as shown in the table below.
#    If this app option is set to false, power optimization will be disabled regardless of scenario settings.
#    Leakage-scenario Dynamic-scenario -> FlowType
#    False False -> Area
#    True False -> Leakage
#    False True -> Total
#    True True -> Total

set_app_options -name place.coarse.enhanced_low_power_effort -value medium
# default: true

#    Sets the effort level for "enhanced low power placement" feature.
#    This affects the place_opt and clock_opt commands,
#    as well all versions of create_placement and refine_placement,
#    irrespective of the setting for the app option place.coarse.low_power_placement.

#    Enhanced low power placement reduces net switching power
#    by reducing the wire length of nets with non-zero toggle rate.
#    It can work with either the activities from a SAIF,
#    the user set information (cia set_switching_activity), or the tool's default propagated activities.
#    It is highly recommended to use a SAIF to ensure the feature works on accurate power/activity context.

#-------- LVt swap --------#
##  To enable LVt swap in addition, lvt cells need to be tagged:
#   (Note: LVth swap works on all active scenarios)
# set_threshold_voltage_group_type -type low_vt saed32cell_lvt

#-------- Layer Optimization --------#
# NOTE: enabling layer optimization or especially GR layer binning will increase lab run-time.

#      Layer optimization : true assigns min/max layer constraints for long and timing critical nets
#                           and performs layer promotion and rebuffering of long repeater chains
# set_app_options -name place_opt.flow.optimize_layers -value true

#      For advanced technologies, enable pre-route global route-based layer binning,
#      to improve pre- vs post-route miscorrelation, and reduce buffers/area.
#      If this is enabled, layer optimization, if also enabled, is automatically disabled.
# set_app_options -name opt.common.use_route_aware_estimation -value auto
#      If this is used, make sure the following app options, which are intended to improve
#      pre- to post-route correlation, are reset:
# reset_app_options opt.common.buffer_area_effort
# reset_app_options opt.common.buffering_for_advanced_technology
# reset_app_options opt.common.drc_mode_buffering

# for version 2019 or later
# Route Driven Extraction(RDE) computes a statistical model for VR nets based on actual global Routing data
# RDE capture occurs twice in the flow at the beginning of "place_opt" and "clock_opt(final_opto)
# RDE replaces GRLB(Global Route Layer Binning)
set_app_options -name opt.common.enable_rde -value true

#-------- SPG --------#
#      Synopsys physical guidance support
#      If the netlist was synthesized using Design Compiler SPG,
#      then this option should be set to true (not applicable for this lab)
# set_app_options -list {place_opt.flow.do_spg true}
set_app_options -list {place_opt.flow.do_spg true}

#-------- ICG optimization --------#
#      Enable ICG optimization in place_opt
# set_app_options -name place_opt.flow.optimize_icgs -value true

#      If the above option was used, the clocks will be propagated. Therefore,
#      clock reconvergence pessimism removal should be enabled, and clock uncertainty
#      should be reduced by the estimated skew (not done in this lab).
# set_app_options -name time.remove_clock_reconvergence_pessimism -value true

#-------- Auto-Density --------#
#      Auto-density control is true by default (place.coarse.auto_density_control)
#      Based on design characteristics, the following two App options are set automatically:
#      - place.coarse.max_density
#      - place.coarse.congestion_driven_max_util

#-------- for GUI --------#
#      Turn off power grid visibility...
#gui_set_setting -window [gui_get_current_window -types Layout -mru] -setting showRoutedGround -value false
#gui_set_setting -window [gui_get_current_window -types Layout -mru] -setting showRoutedPower -value false
#      Enable VA visibility
#gui_set_setting -window [gui_get_current_window -types Layout -mru] -setting showVoltageArea -value true

#-------- Bound --------#
#      Put the clock controller logic into a bound, right next to the clock ports
#create_bound -name bound_clk -type soft -boundary {{425.561 606.470} {477.082 707.451}} {snps_OCC_controller}

#-------- for DFT --------#
#reset_app_options opt.dft.optimize_scan_chain
#get_app_option_value -name opt.dft.optimize_scan_chain
set_app_options -list {opt.dft.optimize_scan_chain false}

#-------- Fanout Constraint --------#
set_app_options -name opt.common.max_fanout -value 40 ;# default: 40
#    Fanout constraint for data path optimization.
#    This option sets a fanout constraint for optimization of data path cells in place_opt and clock_opt.
#    Optimization will try to ensure that data path cells do not drive more than max_fanout cells.
#    This is a soft constraint.

#-------- report_app_options --------#
#redirect -tee -file $PATH_STAGE/pre_placement-report_app_options.rpt \
  {report_app_options}
report_app_options > $PATH_STAGE/pre_placement-report_app_options.rpt
redirect -tee -file $PATH_STAGE/pre_placement-report_app_options-non_default.rpt \
  {report_app_options -non_default}

#==================================================================================#
# CHECK
#==================================================================================#

sh rm -rf $PATH_STAGE/check_design-pre_placement_stage.log

redirect -tee -file $PATH_STAGE/pre_placement-check_design-checks+pre_placement_stage.rpt \
  {check_design -checks pre_placement_stage \
                -ems_database $PATH_STAGE/check_design-pre_placement_stage.ems \
                -log_file     $PATH_STAGE/check_design-pre_placement_stage.log}
#      Have a look at the EMS messages in the message browser:
#      Window -> Message Browser Window.  File -> Open Message Database -> Open check_design.ems
#      Click on the "+" sign to expand the messages.
#      The TCK messages can be ignored for our purposes
#      (even though TCK-012 does indicate that some ports are not constrained!).

sh rm -rf $PATH_STAGE/check_design-physical_constraints.log

redirect -tee -file $PATH_STAGE/pre_placement-check_design-checks+physical_constraints.rpt \
  {check_design -checks physical_constraints \
                -ems_database $PATH_STAGE/check_design-physical_constraints.ems \
                -log_file     $PATH_STAGE/check_design-physical_constraints.log}
#      The DCHK-104 message shows that there are no PG shapes on M9 and MRDL, which is OK since
#        the design only uses layers M1-M8.
#      The DCHK-105 show some warnings about techfile data. You can disregard these.

#==================================================================================#
# Report Scenarios
#==================================================================================#

redirect -tee -file $PATH_STAGE/pre_placement-report_scenarios.rpt \
  {report_scenarios}

#==================================================================================#
# place_opt
#==================================================================================#

# place_opt
#       [-list_only]
#       [-from <startStage>] (<startStage> = "initial_place | initial_drc | initial_opto | final_place | final_opto")
#       [-to <endStage>] (<endStage> = "initial_place | initial_drc | initial_opto | final_place | final_opto")

place_opt

# proc _run_place_opt_phase {phase} { redirect -tee place_opt.$phase.log { place_opt -from $phase -to $phase } }
# _run_place_opt_phase initial_place
# _run_place_opt_phase initial_drc
# _run_place_opt_phase initial_opto
# _run_place_opt_phase final_place
# _run_place_opt_phase final_opto

#==================================================================================#
# Report (Post-place_opt)
#==================================================================================#

proc_report "post_place_opt"

#-------- Legality --------#
redirect -tee -file $PATH_STAGE/post_place_opt-check_legality.rpt \
  {check_legality} ;# Checks the legality of the current placement.

#-------- QoR for placement(hard macro, std cell) --------#
#change_selection [get_flat_cells snps_OCC_controller/*]
redirect -tee -file $PATH_STAGE/post_place_opt-report_placement.rpt \
  {report_placement -verbose high -hard_macro_route_over -thin_channel_area}

#-------- for checking congestion in GUI --------#
#route_global -effort_level minimum -congestion_map_only true
#      analyze congestion map. Channel issues?
#route_global -effort_level low -congestion_map_only true
#route_global -effort_level medium -congestion_map_only true
route_global -effort_level high -congestion_map_only true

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

rename_block -to_block cisc/place_opt
save_block

#==================================================================================#
# refine_placement
#==================================================================================#

# refine_placement
#    [-effort very_low | medium | high]
#    [-congestion_effort low | medium | high]
#    [-perturbation_level low | medium | high]
#    [-coordinates bbox ]
#    Performs incremental placement with congestion optimization

#==================================================================================#
# refine_opt Setting
#==================================================================================#

#      Enable leakage optimization, then run refine_opt to reduce leakage power!
# set_app_options ...
#      Enable layer optimization
# set_app_options -name refine_opt.flow.optimize_layers -value true

#==================================================================================#
# refine_opt
#==================================================================================#

# refine_opt
#       [-list_only]
#       [-from <startStage>] (<startStage> = "initial_path_opt | inc_place | inc_opto | final_path_opt")
#       [-to <endStage>] (<endStage> = "initial_path_opt | inc_place | inc_opto | final_path_opt")
#       [-end_points <pins/ports>]

#==================================================================================#
# Report (Post-refine_opt)
#==================================================================================#

#proc_report "post_refine_opt"

#      after refine_opt:
#write_script -force
#      look at wscript/design.tcl.  Any net layer promotions?

# save_block -as refine_opt

#report_utilization
#report_utilization -of_objects [get_voltage_areas PD_RISC_CORE]
#      As you will see above, when using -of_objects, the exlusion list is {}
#      Therefore, create a new "dflt" (to mimic the default) util config with the correct exclusion list
#create_utilization_configuration dflt -exclude {hard_macros macro_keepouts soft_macros io_cells hard_blockages}
#report_utilization -config dflt -of_objects [get_voltage_areas PD_RISC_CORE]

#      When comparing different reports, pay attention to the capacity_type, which could be core_area,
#      boundary, site_array or site_row.

#==================================================================================#
# Save block
#==================================================================================#

#rename_block -to_block cisc/refine_opt
#save_block

#==================================================================================#
# SVF recording OFF
#==================================================================================#

set_svf -off

#==================================================================================#
# Exit
#==================================================================================#

exit
