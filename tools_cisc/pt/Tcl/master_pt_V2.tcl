# pt_shell -multi_scenario -f Tcl/pt.tcl | tee -i pt.log
# pt_shell -multi_scenario | tee -i master_pt.log
#    run PrimeTime in distributed  multi-scenario  analysis  (DMSA) mode
#    by invoking pt_shell with the -multi_scenario option.


#==================================================================================#
# Host/Resource Setting
#==================================================================================#


set_host_options -max_cores 8

set_host_options -name my_opts1 -num_processes 1
#set_host_options -name my_opts2 -num_processes 1
#set_host_options -name my_opts3 -num_processes 1
#set_host_options -name my_opts4 -num_processes 1
#set_host_options -name my_opts5 -num_processes 1
#set_host_options -name my_opts6 -num_processes 1

start_hosts

report_host_usage -verbose


#==================================================================================#
# Scenario Setting
# and Constraints, Library, SPEF Setting
#==================================================================================#


source -echo -verbose ../icc2/MCMM_on/topo/write/wscript_PT/top_modified.tcl

current_session -all
report_multi_scenario_design -session

remote_execute {source

#---------- library setting ----------#
current_scenario {func_0p78v func_0p78v_bc}

remote_execute {\
set target_library $LIB_0P78V; \
set link_path "* $target_library $ADDITIONAL_LINK_LIB_FILES"; \
} -verbose

current_scenario {func_0p85v func_0p85v_bc}

remote_execute {\
set target_library $LIB_0P85V; \
set link_path "* $target_library $ADDITIONAL_LINK_LIB_FILES"; \
} -verbose

current_scenario {func_1p05v func_1p05v_bc}

remote_execute {\
set target_library $LIB_1P05V; \
set link_path "* $target_library $ADDITIONAL_LINK_LIB_FILES"; \
} -verbose

#---------- Back Annotation ----------#
current_scenario func_0p78v
remote_execute {read_parasitics -format SPEF -keep_capacitive_coupling $SPEF_MAX_FILE} -verbose
remote_execute {report_annotated_parasitics} -verbose


current_scenario func_1p05v_bc
remote_execute {read_parasitics -format SPEF -keep_capacitive_coupling $SPEF_MIN_FILE} -verbose
remote_execute {report_annotated_parasitics} -verbose

#if {[file exists ./parasitics_command.log]} {
#  sh mv ./parasitics_command.log ./$REPORTS_DIR/$min_max/parasitics_command.log
#}

#==================================================================================#
# Update timing
# with pin slack and arrival info
#==================================================================================#

current_scenario {func_0p78v func_1p05v_bc}
report_multi_scenario_design -session

remote_execute {update_timing -full} -verbose

redirect -tee -file $REPORTS_DIR/$min_max/update_timing-full.rpt \
{update_timing -full}
#    update_timing: Updates timing information on the current design.
#    -full: Indicates  that  the  entire  timing analysis is to be performed
#           from the beginning. The default is  to  perform  an  incremental
#           analysis,  which  updates  only out-of-date information and runs
#           more quickly.

redirect -tee -file $REPORTS_DIR/$min_max/report_disable_timing.rpt \
{report_disable_timing}

remote_execute {report_disable_timing} -verbose


#==================================================================================#
# Sanity Checks
#==================================================================================#


# Ensure design is properly constrained
redirect -tee -file $REPORTS_DIR/$min_max/check_timing-verbose.rpt \
{check_timing -verbose}

redirect -tee -file $REPORTS_DIR/$min_max/report_design.rpt \
{report_design}

remote_execute {report_design} -verbose

#==================================================================================#
# Identify Violations
#==================================================================================#


remote_execute {redirect -tee -file $REPORTS_DIR/report_constraint-all_violators.rpt \
                  {report_constraint -all_violators}}
remote_execute {report_constraint -all_violators} -verbose
remote_execute {report_constraint -all_violators -pba_mode exhaustive} -verbose

current_scenario {func_0p78v}
remote_execute {report_timing -delay_type max -max_paths 20} -verbose
remote_execute {report_timing -delay_type max -max_paths 20 -pba_mode exhaust} -verbose
current_scenario {func_1p05v_bc}
remote_execute {report_timing -delay_type min -max_paths 20 -pba_mode exhaust} -verbose



foreach min_max [list min max] {
  remote_execute {redirect -tee -file $REPORTS_DIR/$min_max/report_constraint-all_violators.rpt \
                  {report_constraint -all_violators}
                 } -scenario $min_max
}
  redirect -tee -file $REPORTS_DIR/$min_max/report_constraint-all_violators-pba_mode+exhaust.rpt \
  {report_constraint -all_violators -pba_mode exhaust}

  redirect -tee -file $REPORTS_DIR/$min_max/report_noise.rpt \
  {report_noise}

  redirect -tee -file $REPORTS_DIR/$min_max/report_timing.rpt \
  {report_timing -delay_type $min_max}
  redirect -tee -file $REPORTS_DIR/$min_max/report_timing-2.rpt \
  {report_timing \
    -delay_type $min_max \
    -max_paths 20 \
    -path_type full_clock_expanded \
    -input_pins \
    -nets \
    -transition_time \
    -capacitance \
    -pba_mode exhaust}

  #report_power

  redirect -tee -file $REPORTS_DIR/$min_max/report_qor.rpt \
  {report_qor}
  redirect -tee -file $REPORTS_DIR/$min_max/report_qor-pba_mode+exhaust.rpt \
  {report_qor -pba_mode exhaust}
  redirect -tee -file $REPORTS_DIR/$min_max/report_qor-summary.rpt \
  {report_qor -summary}
  redirect -tee -file $REPORTS_DIR/$min_max/report_qor-summary-pba_mode+exhaust.rpt \
  {report_qor -summary -pba_mode exhaust}

}


#==================================================================================#
# Report
#==================================================================================#


redirect -tee -file $REPORTS_DIR/$min_max/report_clock-skew-attribute.rpt \
{report_clock -skew -attribute}

redirect -tee -file $REPORTS_DIR/$min_max/report_analysis_coverage.rpt \
{report_analysis_coverage}


#==================================================================================#
# Save Session
#==================================================================================#


if ($ENABLE_SETUP) {
  save_session cisc_max_state
} else {
  save_session cisc_min_state
}


#==================================================================================#
# Exit
#==================================================================================#


#exit


