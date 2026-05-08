#==================================================================================#
# Routing Setting 1
# Via and Wire Optimization
#==================================================================================#

# Remove pre-route extraction-based attributes on nets before route_auto
remove_route_aware_estimation
# Prepares the block for final routing when preroute optimization has been run
# with global-route-based RC estimation.
# The global-route-based estimation information is set on nets in the block
# when the opt.common.use_route_aware_estimation application option is true during preroute optimization.

#--------------------- Via Optimization  ---------------------#
# VO: Replaces single-cut vias with multiple-cut via arrays or another single-cut via
#     with a better contact code(done for DFM and Reliability)

###### Option 1. Post-Route Via Opto Setting ######
set_app_options -list {
  route.common.post_detail_route_redundant_via_insertion medium
}
# 1. default: off
#    If the value is set to low, medium, or high, the tool performs redundant via insertion
#    after each detail routing change, including initial detail routing, ECO routing, and incremental routing

###### Option 2. Setting for Small Geometries ######
# In smaller geometries (< 20nm), it is recommended to reserve space and run standalone "add_redundant_vias"
# after detail route changes. (to improve DRC convergence and minimize overall runtime)

#set_app_options -list {
#  route.common.post_detail_route_redundant_via_insertion off
#  route.common.concurrent_redundant_via_mode             reserve_space
#  route.common.eco_route_concurrent_redundant_via_mode   reserve_space
#}
# 1. default: off
# 2. default: off
# 3. default: off

#route_auto
#route_detail -incremental true
#add_redundant_vias
#...
#route_opt
#add_redundant_vias

###### Custom "Via Mapping" Table ######
source -echo -verbose Tcl/6-a.redundant_via_rules.tcl

#--------------------- Wire and Via Optimization ---------------------#
# is recommended when adding redundant vias.

set_app_options -list {
  route.detail.optimize_wire_via_effort_level high
}
# 1. default: low
#    Attempts to make long straight traces and reduce the need for vias.
#    (using small jogs in non-preferred direction)

#==================================================================================#
# Routing Setting 2
# Antenna / Crosstalk
#==================================================================================#

#--------------------- Concurrent Antenna Fixting ---------------------#
source -echo ../../tech/milkyway/saed32nm_ant_1p9m.tcl
report_app_options route.detail.*antenna* ;# app options that control how antenna violations are handled

# The following antenna options are the DEFAULT settings.
# Diode insertion is disabled, by default. (Usually performed during the final block preparation phase.)
set_app_options -list {
  route.detail.antenna true
  route.detail.antenna_fixing_preference hop_layers
  route.detail.hop_layers_to_fix_antenna true
}
# 1. default: true
#    Enables (true) or disables (false) antenna analysis.
# 2. default: hop_layers
#    Specifies the preferred technique used to fix antenna violations: layer hopping or diode insertion.
# 3. default: true
#    Controls whether the router performs layer hopping to fix antenna violations.

#--------------------- Timing Driven Routing ---------------------#
set_app_options -list {
  route.global.timing_driven true
  route.track.timing_driven true
  route.detail.timing_driven true
  route.global.timing_driven_effort_level high
}
# 1. default: false
# 2. default: false
# 3. default: false
# 4. default: high
#    The effort levels trade off between timing QoR and DRC convergence,
#    with the high effort level emphasizing timing QoR
#    and the low effort level emphasizing DRC convergence(is more congestion-driven).

#--------------------- Crosstalk Prevention ---------------------#
#      Since we enabled timing driven routing, we enable SI as well so the router knows about the delta delays
set_app_options -list {
  time.si_enable_analysis true
  time.enable_si_timing_windows true
  route.common.threshold_noise_ratio 0.25
}
# 1. default: false
#    Enables crosstalk analysis during timing analysis.
#    Enable crosstalk delta delay, which affects setup and hold timing.
#    Affects timing of the net, and therefore affects timing driven routing.
# 2. default: true
#    Enables timing window analysis during crosstalk analysis for detail-routed design.
#    Why use?
# 3. default: 0.35
#    Specifies the static noise threshold as a ratio of the voltage.
#    Used to identify nets with static noise violations.
#    Used by the router to determine the crosstalk criticality of a net.

# Current recommendation: Enable crosstalk only during track assignment
# Enabling crosstalk during global routing has shown mixed results.
set_app_options -list {
  route.global.crosstalk_driven false
  route.track.crosstalk_driven true
}
# 1. default: false
#    Enables (true) or disables (false) crosstalk-driven global routing.
# 2. default: false
#    Enables (true) or disables (false) crosstalk-driven track assignment.

#--------------------- get_app_options *noise* ---------------------#
#set_app_options -list {
#  route.common.threshold_noise_ratio
#  route_opt.flow.enable_noise_closure
#  time.si_filter_accum_aggr_noise_peak_ratio     #
#  time.si_filter_per_aggr_noise_peak_ratio       #
#  time.si_xtalk_composite_aggr_noise_peak_ratio  #
#}
# 1. default: 0.35
#    This application option specifies the static noise threshold as a ratio of the voltage.
#    This is used by the router to determine the crosstalk criticality of a net.
# 2.
# 3. default: 0.03
#    Specifies the threshold for the accumulated voltage bumps introduced by aggressors at a victim node,
#    divided by VDD, below which aggressor nets can be filtered out.
# 4. default: 0.01
#    Specifies the threshold for the voltage bump introduced by an aggressor at a victim node,
#    divided by VDD, below which the aggressor net can be filtered out.
# 5. default: 0.01
#    Control the composite aggressor selection in crosstalk analysis.

#==================================================================================#
# Routing Setting 3
# Apply Routing Guides/Blockages, if needed
#==================================================================================#

#create_routing_blockage ...

#==================================================================================#
# Routing Setting 4
# Controlling Scope for Rerouting
#==================================================================================#

#set_attribute "net1 net2" physical_status locked

#==================================================================================#
# Routing Setting 5
# Align ICC II and PrimeTime Settings
# ICC II PDF p9-44
#==================================================================================#

#----- Align ICC II and PT timing analysis -----#
set_app_options -list {
  time.enable_ccs_rcv_cap                 true
  time.delay_calc_waveform_analysis_mode  full_design
  time.awp_compatibility_mode             false
  time.use_pt_delay                       true
}
# 1. default: false
#    Enables Synopsys Composite Current-Source (CCS) receiver model during timing analysis.
# 2. default: disabled
#    Controls usage of CCS-based waveform analysis for uncoupled and signal integrity calculation.
# 3. default: false
#    Enables the advanced waveform propagation (AWP) analysis engine.
# 4. default: false
#    Enables PrimeTime Delay Calculation during timing analysis.

#==================================================================================#
# Routing Setting 6
# etc.
#==================================================================================#

#--------------------- route.detail.force_max_number_iterations ---------------------#
set_app_options -list {
  route.detail.force_max_number_iterations false
}
# 1. default: false
#    Controls whether the maximum number of iterations must be run when DRCs do not converge.

#==================================================================================#
# Routing Setting Confirm
# report_app_options
#==================================================================================#

#redirect -tee -file $MCMM_on_off/$TOPO_WLM/$STAGE/pre_Routing-report_app_options.rpt \
  {report_app_options}
report_app_options > $MCMM_on_off/$TOPO_WLM/$STAGE/pre_Routing-report_app_options.rpt
redirect -tee -file $MCMM_on_off/$TOPO_WLM/$STAGE/pre_Routing-report_app_options-non_default.rpt \
  {report_app_options -non_default}
