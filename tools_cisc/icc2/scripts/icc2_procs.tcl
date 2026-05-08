#==================================================================================#
# Used in 2.Design_Library, 4.Placement, 5.CTS, 6.Routing.tcl and 7.PT_ECO
#==================================================================================#

proc proc_report_activity { var } {
  global MCMM_on_off
  global TOPO_WLM
  global STAGE

  set PATH_REPORTS $MCMM_on_off/$TOPO_WLM/$STAGE/$var

  sh mkdir -p $PATH_REPORTS

  redirect -tee -file $PATH_REPORTS/$var-report_activity.rpt \
    {report_activity -scenarios [all_scenarios] -show_zeros}
  redirect -tee -file $PATH_REPORTS/$var-report_activity-rtl.rpt \
    {report_activity -scenarios [all_scenarios] -show_zeros -rtl}
  redirect -tee -file $PATH_REPORTS/$var-report_activity-verbose.rpt \
    {report_activity -scenarios [all_scenarios] -show_zeros -verbose}
  redirect -tee -file $PATH_REPORTS/$var-report_activity-glich.rpt \
    {report_activity -scenarios [all_scenarios] -show_zeros -glitch}
}

proc proc_report { var } {
  global MCMM_on_off
  global TOPO_WLM
  global STAGE

  set PATH_REPORTS $MCMM_on_off/$TOPO_WLM/$STAGE/$var

  sh mkdir -p $PATH_REPORTS

  #-------- check_mv_design --------#
  # Checks for violations in a multi-voltage design.
  #redirect -tee -file $PATH_REPORTS/$var-check_mv_design.rpt \
    {check_mv_design -max_message_count 1000}
  check_mv_design -max_message_count 1000 > $PATH_REPORTS/$var-check_mv_design.rpt

  #-------- clock qor --------#
  redirect -tee -file $PATH_REPORTS/$var-report_clock_qor-type+structure.rpt \
    {report_clock_qor -type structure}
  redirect -tee -file $PATH_REPORTS/$var-report_clock_qor-type+summary.rpt \
    {report_clock_qor -type summary}

  #-------- rc --------#
  redirect -tee -file $PATH_REPORTS/$var-report_constraint.rpt \
    {report_constraints -scenario [all_scenarios]}
  redirect -tee -file $PATH_REPORTS/$var-report_constraints-all_violators.rpt \
    {report_constraints -all_violators -scenario [all_scenarios]}

  #-------- Design --------#
  redirect -tee -file $PATH_REPORTS/$var-report_design.rpt \
    {report_design -nosplit}
  redirect -tee -file $PATH_REPORTS/$var-report_design-summary.rpt \
    {report_design -summary -nosplit}
  redirect -tee -file $PATH_REPORTS/$var-report_design-netlist.rpt \
    {report_design -netlist -nosplit}
  redirect -tee -file $PATH_REPORTS/$var-report_design-physical.rpt \
    {report_design -physical -nosplit}

  #-------- Net Fanout --------#
  redirect -tee -file $PATH_REPORTS/$var-report_net_fanout-threshold+20.rpt \
    {report_net_fanout -threshold 20}

  #-------- Power --------#
  redirect -tee -file $PATH_REPORTS/$var-report_power.rpt \
    {report_power -scenarios [all_scenarios] -nosplit}
  redirect -tee -file $PATH_REPORTS/$var-report_power-verbose.rpt \
    {report_power -scenarios [all_scenarios] -nosplit -verbose}
  redirect -tee -file $PATH_REPORTS/$var-report_power-glitch.rpt \
    {report_power -scenarios [all_scenarios] -nosplit -glitch}

  #-------- Switching Activity --------#
  proc_report_activity $var

  #-------- QoR --------#
  redirect -tee -file $PATH_REPORTS/$var-report_qor.rpt \
    {report_qor}
  redirect -tee -file $PATH_REPORTS/$var-report_qor-summary.rpt \
    {report_qor -summary}

  #-------- Vth usage rate --------#
  redirect -tee -file $PATH_REPORTS/$var-report_threshold_voltage_groups.rpt \
    {report_threshold_voltage_groups -nosplit}
  redirect -tee -file $PATH_REPORTS/$var-report_threshold_voltage_groups-datapath_cells_only.rpt \
    {report_threshold_voltage_groups -datapath_cells_only -nosplit}
  redirect -tee -file $PATH_REPORTS/$var-report_threshold_voltage_groups-summary.rpt \
    {report_threshold_voltage_groups -summary -nosplit}

  #-------- Timing --------#
  redirect -tee -file $PATH_REPORTS/$var-report_timing-SI-max.rpt \
    {report_timing -transition_time -capacitance -nets -input_pins -attributes \
                   -crosstalk_delta -report_by group -delay_type max}
  redirect -tee -file $PATH_REPORTS/$var-report_timing-SI-min.rpt \
    {report_timing -transition_time -capacitance -nets -input_pins -attributes \
                   -crosstalk_delta -report_by group -delay_type min}

  #-------- Utilization --------#
  redirect -tee -file $PATH_REPORTS/$var-report_utilization.rpt \
    {report_utilization}
}

proc proc_check_post_route { var } {
  global MCMM_on_off
  global TOPO_WLM
  global STAGE

  set PATH_REPORTS $MCMM_on_off/$TOPO_WLM/$STAGE/$var

  sh mkdir -p $PATH_REPORTS

  #--------------------- Check Zroute DRC Violations ---------------------#
  redirect -tee -file $PATH_REPORTS/$var-check_routes.rpt \
    {check_routes}

  #--------------------- Another Check ---------------------#
  redirect -tee -file $PATH_REPORTS/$var-check_lvs.rpt \
    {check_lvs -checks all -open_reporting detailed -check_child_cells true}
  redirect -tee -file $PATH_REPORTS/$var-check_legality.rpt \
    {check_legality}
  redirect -tee -file $PATH_REPORTS/$var-check_pg_connectivity.rpt \
    {check_pg_connectivity}
  redirect -tee -file $PATH_REPORTS/$var-check_pg_drc.rpt \
    {check_pg_drc}
  redirect -tee -file $PATH_REPORTS/$var-check_pg_missing_vias.rpt \
    {check_pg_missing_vias}
}
