################################################################################
#
# Created by icc2 write_script on Fri May  1 19:05:31 2026
#
################################################################################

################################################################################
#
# Units
# time_unit               : 1e-09
# resistance_unit         : 1000000
# capacitive_load_unit    : 1e-15
# voltage_unit            : 1
# current_unit            : 1e-06
# power_unit              : 1e-12
################################################################################


set_max_lvth_percentage 25
set_budget_options -adjust_latency prects  -top_level
set_app_options -name shell.common.enable_line_editing -value false -quiet
set_app_options -name shell.common.report_default_significant_digits -value 6 \
    -quiet
set_app_options -name lib.setting.enable_process_number_scaling -value false \
    -quiet
set_app_options -as_user_default -name design.high_fanout_net_threshold -value \
    1000 -quiet
set_app_options -name time.convert_constraint_from_bc_wc -value none -quiet
set_app_options -as_user_default -name time.port_slew_lower_threshold_rise \
    -value 20 -quiet
set_app_options -as_user_default -name time.port_slew_lower_threshold_fall \
    -value 20 -quiet
set_app_options -as_user_default -name time.port_slew_upper_threshold_rise \
    -value 80 -quiet
set_app_options -as_user_default -name time.port_slew_upper_threshold_fall \
    -value 80 -quiet
set_app_options -as_user_default -name time.port_input_threshold_rise -value 50 \
    -quiet
set_app_options -as_user_default -name time.port_input_threshold_fall -value 50 \
    -quiet
set_app_options -as_user_default -name time.port_output_threshold_rise -value \
    50 -quiet
set_app_options -as_user_default -name time.port_output_threshold_fall -value \
    50 -quiet
set_app_options -as_user_default -name time.port_slew_derate_from_library \
    -value 1 -quiet
set_app_options -name time.disable_recovery_removal_checks -value true -quiet
set_app_options -name time.use_special_default_path_groups -value false -quiet
set_app_options -name gui.batch_x_display -value default -quiet
set_app_options -block [current_block] -name design.bus_delimiters -value {[]} \
    -quiet
set_app_options -block [current_block] -name time.disable_cond_default_arcs \
    -value false -quiet
set_app_options -block [current_block] -name \
    time.case_analysis_sequential_propagation -value never -quiet
set_app_options -block [current_block] -name \
    time.gclock_source_network_num_master_registers -value 10000000 -quiet
set_app_options -block [current_block] -name time.edge_specific_source_latency \
    -value false -quiet
set_app_options -block [current_block] -name time.clock_gating_propagate_enable \
    -value false -quiet
set_app_options -block [current_block] -name time.enable_clock_to_data_analysis \
    -value false -quiet
set_app_options -block [current_block] -name \
    time.remove_clock_reconvergence_pessimism -value false -quiet
set_app_options -block [current_block] -name time.clock_reconvergence_pessimism \
    -value normal -quiet
set_app_options -block [current_block] -name time.enable_non_sequential_checks \
    -value false -quiet
set_app_options -block [current_block] -name time.crpr_remove_clock_to_data_crp \
    -value false -quiet
set_app_options -block [current_block] -name time.high_fanout_net_threshold \
    -value 1000 -quiet
set_app_options -block [current_block] -name \
    time.high_fanout_net_pin_capacitance -value 1pF -quiet
set_app_options -block [current_block] -name \
    power.default_toggle_rate_reference_clock -value fastest -quiet
set_app_options -block [current_block] -name power.default_static_probability \
    -value 0.5 -quiet
set_app_options -block [current_block] -name power.default_toggle_rate -value \
    0.1 -quiet
set_app_options -block [current_block] -name opt.timing.effort -value low \
    -quiet
set_app_options -block [current_block] -name place_opt.flow.do_spg -value true \
    -quiet
set_app_options -block [current_block] -name place.coarse.icg_auto_bound -value \
    true -quiet
set_app_options -block [current_block] -name \
    place.coarse.enable_enhanced_soft_blockages -value true -quiet
set_app_options -block [current_block] -name place.coarse.channel_detect_mode \
    -value false -quiet
set_app_options -block [current_block] -name \
    plan.mtcmos.treat_voltage_area_as_blockage -value false -quiet

## Encrypted set_app_options
set dirName [file dirname [file normalize [info script]]]
if {[file exists  ${dirName}/top.tcl___synenc_proc_]} {
  redirect /dev/null {source -continue_on_error \
    ${dirName}/top.tcl___synenc_proc_ }
}
set_ignored_layers -min_routing_layer M1 -max_routing_layer M4 \
    -rc_congestion_ignored_layers {M5 M6 M7 M8 M9 MRDL}
set_attribute -objects [get_layers M1] -name routing_direction -value horizontal
set_attribute -objects [get_layers M2] -name routing_direction -value vertical
set_attribute -objects [get_layers M3] -name routing_direction -value horizontal
set_attribute -objects [get_layers M4] -name routing_direction -value vertical
set_attribute -objects [get_layers M5] -name routing_direction -value horizontal
set_attribute -objects [get_layers M6] -name routing_direction -value vertical
set_attribute -objects [get_layers M7] -name routing_direction -value horizontal
set_attribute -objects [get_layers M8] -name routing_direction -value vertical
set_attribute -objects [get_layers M9] -name routing_direction -value horizontal
set_attribute -objects [get_layers MRDL] -name routing_direction -value vertical

# MD5_SIGNATURE: 3A13DD08EC9638DDA31A765A7A271C47 
