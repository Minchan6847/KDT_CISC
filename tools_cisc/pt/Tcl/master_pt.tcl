# pt_shell -multi_scenario -f Tcl/master_pt.tcl | tee -i master_pt.log
# pt_shell -multi_scenario | tee -i master_pt.log
#    run PrimeTime in distributed  multi-scenario  analysis  (DMSA) mode
#    by invoking pt_shell with the -multi_scenario option.

#==================================================================================#
# REPORTS_DIR variable: Specify the directory for saving reports
#==================================================================================#

# set REPORTS_DIR "MCMM_on/topo/6.Routing/"
# or
# set REPORTS_DIR "MCMM_on/topo/7.PT_ECO/"
source -echo -verbose Tcl/reports_dir_setting/reports_dir_setting.tcl

#==================================================================================#
# Host/Resource Setting
#==================================================================================#

set_host_options -max_cores 8

set_host_options -name my_opts1 -num_processes 1
set_host_options -name my_opts2 -num_processes 1
#set_host_options -name my_opts3 -num_processes 1
#set_host_options -name my_opts4 -num_processes 1
#set_host_options -name my_opts5 -num_processes 1
#set_host_options -name my_opts6 -num_processes 1

start_hosts

report_host_usage -verbose

#==================================================================================#
# Scenario Setting
#==================================================================================#

create_scenario -image $REPORTS_DIR/session/cisc_max_state -name max
create_scenario -image $REPORTS_DIR/session/cisc_min_state -name min

current_session -all
report_multi_scenario_design -session

#==================================================================================#
# Report
#==================================================================================#

#pt_shell> printvar *pba*
#pba_aocvm_only_mode  = "false"
#pba_derate_list      = ""
#pba_derate_only_mode = "false"
#pba_enable_path_based_physical_exclusivity = "false"
#pba_enable_xtalk_delay_ocv_pessimism_reduction = "false"
#pba_exhaustive_endpoint_path_limit = "25000"
#pba_path_mode_enumerate_by_gba_slack = "true"
#pba_path_mode_sort_by_gba_slack = "false"
#pba_path_recalculation_limit_compatibility = "true"
#pba_recalculate_full_path = "false"

proc report_pre_post_ECO { var } {
  global REPORTS_DIR

  redirect -tee -file $REPORTS_DIR/DMSA/$var-report_constraint-all_violators.rpt \
    {report_constraint -all_violators -nosplit}
  redirect -tee -file $REPORTS_DIR/DMSA/$var-report_constraint-all_violators-pba_mode+exhaustive.rpt \
    {report_constraint -all_violators -pba_mode exhaustive -nosplit}

  redirect -tee -file $REPORTS_DIR/DMSA/$var-report_noise.rpt \
    {report_noise}

  redirect -tee -file $REPORTS_DIR/DMSA/$var-report_timing-SI-delay_type+max.rpt \
    {report_timing -crosstalk_delta -transition_time -delay_type max}
  redirect -tee -file $REPORTS_DIR/DMSA/$var-report_timing-SI-delay_type+max-pba_mode+exhaustive.rpt \
    {report_timing -crosstalk_delta -transition_time -delay_type max -slack_lesser_than 10 \
                   -pba_mode exhaustive}

  redirect -tee -file $REPORTS_DIR/DMSA/$var-report_timing-SI-delay_type+min.rpt \
    {report_timing -crosstalk_delta -transition_time -delay_type min}
  redirect -tee -file $REPORTS_DIR/DMSA/$var-report_timing-SI-delay_type+min-pba_mode+exhaustive.rpt \
    {report_timing -crosstalk_delta -transition_time -delay_type min -slack_lesser_than 10 \
                   -pba_mode exhaustive}

  redirect -tee -file $REPORTS_DIR/DMSA/$var-report_global_timing.rpt \
    {report_global_timing}
  redirect -tee -file $REPORTS_DIR/DMSA/$var-report_global_timing-pba_mode+exhaustive.rpt \
    {report_global_timing -pba_mode exhaustive}

  redirect -tee -file $REPORTS_DIR/DMSA/$var-report_analysis_coverage.rpt \
    {report_analysis_coverage}

  #redirect -tee -file $REPORTS_DIR/DMSA/$var-report_power.rpt \
  {report_power}
}

report_pre_post_ECO pre_ECO

#==================================================================================#
# Pysically Aware ECO in PT
#==================================================================================#

set eco_report_unfixed_reason_max_endpoints 100

remote_execute {report_eco_options} -verbose

#---------- NBUFFX*_*VT(buffer), INVX*_*VT(inverter) ----------#
set ECO_BUF_LIST_HVT [list \
  NBUFFX2_HVT NBUFFX4_HVT NBUFFX8_HVT NBUFFX16_HVT NBUFFX32_HVT \
  INVX0_HVT INVX1_HVT INVX2_HVT INVX4_HVT INVX8_HVT INVX16_HVT INVX32_HVT]
set ECO_BUF_LIST_RVT [list \
  NBUFFX2_RVT NBUFFX4_RVT NBUFFX8_RVT NBUFFX16_RVT NBUFFX32_RVT \
  INVX0_RVT INVX1_RVT INVX2_RVT INVX4_RVT INVX8_RVT INVX16_RVT INVX32_RVT]
set ECO_BUF_LIST_LVT [list \
  NBUFFX2_LVT NBUFFX4_LVT NBUFFX8_LVT NBUFFX16_LVT NBUFFX32_LVT \
  INVX0_LVT INVX1_LVT INVX2_LVT INVX4_LVT INVX8_LVT INVX16_LVT INVX32_LVT]

#---------- IBUFFX*_*VT(inverter) ----------#
set ECO_IBUFF_LIST_HVT [list \
  IBUFFX2_HVT IBUFFX4_HVT IBUFFX8_HVT IBUFFX16_HVT IBUFFX32_HVT]
set ECO_IBUFF_LIST_RVT [list \
  IBUFFX2_RVT IBUFFX4_RVT IBUFFX8_RVT IBUFFX16_RVT IBUFFX32_RVT]
set ECO_IBUFF_LIST_LVT [list \
  IBUFFX2_LVT IBUFFX4_LVT IBUFFX8_LVT IBUFFX16_LVT IBUFFX32_LVT]

#---------- ECO_BUF_LIST ----------#
set ECO_BUF_LIST [concat \
  $ECO_BUF_LIST_HVT \
  $ECO_BUF_LIST_RVT \
  $ECO_BUF_LIST_LVT]
#set ECO_BUF_LIST [concat $ECO_BUF_LIST_HVT \
                         $ECO_BUF_LIST_RVT \
                         $ECO_BUF_LIST_LVT] \
                         $ECO_IBUFF_LIST_HVT \
                         $ECO_IBUFF_LIST_RVT \
                         $ECO_IBUFF_LIST_LVT]

redirect -tee -file $REPORTS_DIR/DMSA/fix_eco_drc.rpt \
  {fix_eco_drc -type max_cap -physical_mode open_site -buffer_list $ECO_BUF_LIST -verbose}
redirect -tee -file $REPORTS_DIR/DMSA/fix_eco_timing.rpt \
  {fix_eco_timing -type setup -physical_mode open_site -buffer_list $ECO_BUF_LIST -pba_mode exhaustive -verbose}

report_pre_post_ECO post_ECO

#==================================================================================#
# Write changes
#==================================================================================#

remote_execute {write_changes -format icctcl  -output pt_eco_for_icc.tcl} -verbose
remote_execute {write_changes -format icc2tcl -output pt_eco_for_icc2.tcl} -verbose
#    write_changes: Outputs netlist changes that have been recorded during this session.

# check identical
#sh diff -s max/pt_eco_for_icc.tcl min/pt_eco_for_icc.tcl
#sh diff -s max/pt_eco_for_icc2.tcl min/pt_eco_for_icc2.tcl

# Initialize a pt_eco_script folder
sh rm -rf $REPORTS_DIR/pt_eco_script

# if the two files are identical, copy one of them to the REPORTS_DIR for record
proc compare_copy { file } {
  global REPORTS_DIR

  # Check if both files exist
  if { [file exists max/$file] && [file exists min/$file] } {
    # Compare the two files using md5sum
    set var [expr { [lindex [exec md5sum max/$file] 0] == [lindex [exec md5sum min/$file] 0] }]

    if { $var } {
      echo "The two files are identical."

      sh mkdir -p $REPORTS_DIR/pt_eco_script

      # Copy one of the files to the REPORTS_DIR
      sh cp max/$file $REPORTS_DIR/pt_eco_script/$file

      echo "Completed copying max/$file to $REPORTS_DIR/pt_eco_script."
    } else {
      echo "The two files are different!!!!"
    }

    return
  } else {
    echo "One or both of the files max/$file and min/$file do not exist. Cannot compare and copy."
    return
  }
}

set file "pt_eco_for_icc.tcl"
compare_copy $file

set file "pt_eco_for_icc2.tcl"
compare_copy $file

#==================================================================================#
# Exit
#==================================================================================#

exit
