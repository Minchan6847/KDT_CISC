#dc_shell -topo -f Tcl/dc.tcl | tee -i MCMM_off/dc-topo.log
#dc_shell -topo -f Tcl/dc.tcl | tee -i MCMM_on/dc-topo.log

#dc_shell -f Tcl/dc.tcl | tee -i MCMM_off/dc-WLM.log
#dc_shell -f Tcl/dc.tcl | tee -i MCMM_on/dc-WLM.log

#==================================================================================#
# MCMM: on/off
# DC mode: topo/WLM
#==================================================================================#

source -echo -verbose ../../tcl/mode_setting.tcl

#==================================================================================#
# SVF Start
#==================================================================================#

set_svf $MCMM_on_off/write/cisc-$TOPO_WLM.svf

#==================================================================================#
# Read
# RTL, Floorplan, Constraints, SAIF
#==================================================================================#

#---------- RTL ----------#
read_verilog cisc.v
current_design cisc
redirect -tee -file $MCMM_on_off/report-$TOPO_WLM/pre_Compile-link.rpt \
  {link}
redirect -tee -file $MCMM_on_off/report-$TOPO_WLM/pre_Compile-check_design.rpt \
  {check_design}

#---------- read actual floorplan of ICC II ----------#
if { $ENABLE_TOPO == 1 } {
  create_net -power VDD
  create_net -ground VSS
  read_floorplan ../icc2/$MCMM_on_off/$TOPO_WLM/write_3.Floorplan/cisc.fp.dc/floorplan.tcl

  #extract_physical_constraints floorplan.def

  #remove_terminal *
}

if { $ENABLE_MCMM == 1 } {
  remove_scenario -all

  #---------- Create Scenario ----------#
  create_scenario func_0p78v
  set_scenario_options -setup true -hold true -dynamic_power true -leakage_power true
  set_operating_conditions tt0p78v125c -library saed32rvt_tt0p78v125c
  set_tlu_plus_files -max_tluplus $TLUPLUS_MAX_FILE -min_tluplus $TLUPLUS_MIN_FILE -tech2itf_map $MAP_FILE

  create_scenario func_0p85v
  set_scenario_options -setup true -hold true -dynamic_power true -leakage_power true
  set_operating_conditions tt0p85v125c -library saed32rvt_tt0p85v125c
  set_tlu_plus_files -max_tluplus $TLUPLUS_MAX_FILE -min_tluplus $TLUPLUS_MIN_FILE -tech2itf_map $MAP_FILE

  create_scenario func_1p05v
  set_scenario_options -setup true -hold true -dynamic_power true -leakage_power true
  set_operating_conditions tt1p05v125c -library saed32rvt_tt1p05v125c
  set_tlu_plus_files -max_tluplus $TLUPLUS_MAX_FILE -min_tluplus $TLUPLUS_MIN_FILE -tech2itf_map $MAP_FILE

  set_dont_use [get_lib_cells */CGLPPRX2_LVT]
  set_dont_use [get_lib_cells */CGLPPRX8_LVT]

  #---------- Read constraints for each scenario ----------#
  foreach scenario [all_scenarios] {
    current_scenario $scenario

    redirect -tee -file $MCMM_on_off/report-$TOPO_WLM/pre_Compile-source-echo-verbose+cisc.con-$scenario.rpt \
      {source -echo -verbose cisc.con}

    if { $ENABLE_TOPO == 1 } {
      redirect -tee -file $MCMM_on_off/report-$TOPO_WLM/pre_Compile-source-echo-verbose+cisc.pcon-$scenario.rpt \
        {source -echo -verbose cisc.pcon}
    }

    write_script -output $MCMM_on_off/write/cisc-$TOPO_WLM-$scenario.wscr
  }

  #---------- Report ----------#
  foreach scenario [all_scenarios] {
    current_scenario $scenario

    redirect -tee -file $MCMM_on_off/report-$TOPO_WLM/pre_Compile-report_port-verbose-$scenario.rpt \
      {report_port -verbose}
  }
  redirect -tee -file $MCMM_on_off/report-$TOPO_WLM/pre_Compile-report_scenarios.rpt \
    {report_scenarios}
} else { ##### $ENABLE_MCMM == 0 #####

  #---------- Read constraints(not for specified scenario) ----------#
  redirect -tee -file $MCMM_on_off/report-$TOPO_WLM/pre_Compile-source-echo-verbose+cisc.con.rpt \
    {source -echo -verbose cisc.con}

  if { $ENABLE_TOPO == 1 } {
    redirect -tee -file $MCMM_on_off/report-$TOPO_WLM/pre_Compile-source-echo-verbose+cisc.pcon.rpt \
      {source -echo -verbose cisc.pcon}
  }

  write_script -output $MCMM_on_off/write/cisc-$TOPO_WLM.wscr

  redirect -tee -file $MCMM_on_off/report-$TOPO_WLM/pre_Compile-report_port-verbose.rpt \
    {report_port -verbose}
}

#---------- check_timing ----------#
redirect -tee -file $MCMM_on_off/report-$TOPO_WLM/pre_Compile-check_timing.rpt \
  {check_timing}

#---------- Report Power/SAIF ----------#
proc report_power_saif { var } {
  global MCMM_on_off
  global TOPO_WLM

  sh mkdir -p $MCMM_on_off/report-$TOPO_WLM/$var

  foreach scenario [all_scenarios] {
    current_scenario $scenario

    #---- Report Power ----#
    # scenario-specific
    redirect -tee -file $MCMM_on_off/report-$TOPO_WLM/$var/$var-report_power-hierarchy-$scenario.rpt \
      {report_power -nosplit -analysis_effort high -hierarchy}
    redirect -tee -file $MCMM_on_off/report-$TOPO_WLM/$var/$var-report_power-verbose-$scenario.rpt \
      {report_power -nosplit -analysis_effort high -verbose}
    #    Calculates  and  reports dynamic and static power for the design or instance.

    #---- Report SAIF ----#
    # scenario-specific
    redirect -tee -file $MCMM_on_off/report-$TOPO_WLM/$var/$var-report_saif-$scenario.rpt \
      {report_saif -missing -hier}
    redirect -tee -file $MCMM_on_off/report-$TOPO_WLM/$var/$var-report_saif-rtl-$scenario.rpt \
      {report_saif -missing -hier -rtl_saif}
    #    Reports  the statistics of switching activity annotation, on the
    #    current design or instance.
  }
}

#---------- Read SAIF ----------#
foreach scenario [all_scenarios] {
  current_scenario $scenario

  # scenario-specific
  redirect -tee -file $MCMM_on_off/report-$TOPO_WLM/pre_Compile-read_saif-$scenario.rpt \
    {read_saif -input ../vcs/$MCMM_on_off/$TOPO_WLM/rtl/activity_from_fsdb-rtl.saif \
               -instance_name cisc_tb/U0 -verbose}
  # The read_saif command reads a SAIF file, and  annotates  the  switching
  # activity  attributes,  toggle_rate  and  static_probability  for  nets,
  # ports, and pins of the current design.  The report_power  command  uses
  # this  information  to  calculate dynamic power values.
}

#---- Report Power/SAIF ----#
report_power_saif "pre_Compile"

#==================================================================================#
# Report(Pre-Compile)
#==================================================================================#

if { $ENABLE_TOPO == 1 } {
  redirect -tee -file $MCMM_on_off/report-$TOPO_WLM/pre_Compile-report_physical_constraints.rpt \
    {report_physical_constraints}
}
redirect -tee -file $MCMM_on_off/report-$TOPO_WLM/pre_Compile-report_clock-skew-attributes.rpt \
  {report_clock -skew -attributes}
redirect -tee -file $MCMM_on_off/report-$TOPO_WLM/pre_Compile-report_timing_requirements.rpt \
  {report_timing_requirements}
redirect -tee -file $MCMM_on_off/report-$TOPO_WLM/pre_Compile-report_auto_ungroup.rpt \
  {report_auto_ungroup}
redirect -tee -file $MCMM_on_off/report-$TOPO_WLM/pre_Compile-report_interclock_relation.rpt \
  {report_interclock_relation}
redirect -tee -file $MCMM_on_off/report-$TOPO_WLM/pre_Compile-report_ideal_network.rpt \
  {report_ideal_network}

redirect -tee -file $MCMM_on_off/report-$TOPO_WLM/pre_Compile-list_libs.rpt \
  {list_libs}

#==================================================================================#
# Compile Setting
#==================================================================================#

if { $ENABLE_MCMM == 1 } {
  foreach scenario [all_scenarios] {
    current_scenario $scenario

    group_path -weight 1 -critical_range 0.00 -name INPUTS -from [all_inputs]
    group_path -weight 1 -critical_range 0.00 -name OUTPUTS -to [all_outputs]
    group_path -weight 1 -critical_range 0.00 -name COMBO -from [all_inputs] -to [all_outputs]
    group_path -weight 5 -critical_range 0.14 -name CLK
    group_path -weight 5 -critical_range 0.14 -name P_CLK
    group_path -weight 5 -critical_range 0.14 -name N_CLK

    redirect -tee -file $MCMM_on_off/report-$TOPO_WLM/pre_Compile-report_path_group-$scenario.rpt \
      {report_path_group}
  }
} else { ##### $ENABLE_MCMM == 0 #####
  group_path -weight 1 -critical_range 0.00 -name INPUTS -from [all_inputs]
  group_path -weight 1 -critical_range 0.00 -name OUTPUTS -to [all_outputs]
  group_path -weight 1 -critical_range 0.00 -name COMBO -from [all_inputs] -to [all_outputs]
  group_path -weight 5 -critical_range 0.14 -name CLK
  group_path -weight 5 -critical_range 0.14 -name P_CLK
  group_path -weight 5 -critical_range 0.14 -name N_CLK

  redirect -tee -file $MCMM_on_off/report-$TOPO_WLM/pre_Compile-report_path_group.rpt \
    {report_path_group}

  if { $ENABLE_TOPO == 1 } {
    set_power_prediction true
    #    Sets  the  power  prediction  mode  for  compile_ultra  or
    #    compile_ultra -incremental.  This  command  is  supported  only  in
    #    topographical mode.
  }
}

if { $ENABLE_TOPO == 1 } {
  set power_low_power_placement true
  # default: false in Design Compiler non-topographical  mode  and  Design  Compiler topographical mode.
  #    Enables  low-power  placement during compile, which places cells
  #    closer together when they have high switching activity.
}

# This command has no dependency on scenario-specific information.
set_auto_disable_drc_nets -on_clock_network true
#    -on_clock_network true:
#    Disables or enables DRC on clock networks in the current design.
#    When set to true,  DRC  is  disabled  on  clock  networks.
#    The default  is  false.
#    It  is recommended that you use this option instead of the -clock option.

#set_scan_configuration -exclude_elements [current_design]
#-exclude_elements: Specifies the list or collection of design objects to exclude from scan chain insertion.
#                   I can specify leaf cells, hierarchical cells, designs, or scan segment names.

#==================================================================================#
# Save ddc(unmapped)
#==================================================================================#

write_file -hierarchy -format ddc -output $MCMM_on_off/unmapped/cisc-$TOPO_WLM.ddc

#==================================================================================#
# Multi-core Setting
#==================================================================================#

#rc is alias of "report_constraint -all_violators"
#rt is alias of "report_timing"

#---------- multi-core optimization ----------#
set_host_options -max_cores 16
redirect -tee -file $MCMM_on_off/report-$TOPO_WLM/pre_Compile-report_host_options.rpt \
  {report_host_options}

#==================================================================================#
# Procedure for Post-Compile
#==================================================================================#

proc report_post_Compile { var } {
  global MCMM_on_off
  global TOPO_WLM
  global ENABLE_TOPO
  global ENABLE_MCMM

  sh mkdir -p $MCMM_on_off/report-$TOPO_WLM/$var

  redirect -tee -file $MCMM_on_off/report-$TOPO_WLM/$var/$var-report_qor.rpt \
    {report_qor}

  if { $ENABLE_TOPO == 1 } {
    redirect -tee -file $MCMM_on_off/report-$TOPO_WLM/$var/$var-report_qor-summary.rpt \
      {report_qor -summary}
    redirect -tee -file $MCMM_on_off/report-$TOPO_WLM/$var/$var-report_congestion.rpt \
      {report_congestion}
  }

  if { $ENABLE_MCMM == 1 } {
    redirect -tee -file $MCMM_on_off/report-$TOPO_WLM/$var/$var-rc.rpt \
      {report_constraint -all_violators -scenarios [all_scenarios]}
    redirect -tee -file $MCMM_on_off/report-$TOPO_WLM/$var/$var-rt.rpt \
      {rt -scenarios [all_scenarios]}
    redirect -tee -file $MCMM_on_off/report-$TOPO_WLM/$var/$var-rt-delay_type+min.rpt \
      {rt -delay_type min -scenarios [all_scenarios]}
  } else { ##### $ENABLE_MCMM == 0 #####
    redirect -tee -file $MCMM_on_off/report-$TOPO_WLM/$var/$var-rc.rpt \
      {report_constraint -all_violators}
    redirect -tee -file $MCMM_on_off/report-$TOPO_WLM/$var/$var-rt.rpt \
      {rt}
    redirect -tee -file $MCMM_on_off/report-$TOPO_WLM/$var/$var-rt-delay_type+min.rpt \
      {rt -delay_type min}
  }

  redirect -tee -file $MCMM_on_off/report-$TOPO_WLM/$var/$var-report_threshold_voltage_group.rpt \
    {report_threshold_voltage_group}

  redirect -tee -file $MCMM_on_off/report-$TOPO_WLM/$var/$var-check_design.rpt \
    {check_design}
  redirect -tee -file $MCMM_on_off/report-$TOPO_WLM/$var/$var-report_resources.rpt \
    {report_resources}
  redirect -tee -file $MCMM_on_off/report-$TOPO_WLM/$var/$var-report_area-postOpto.rpt \
    {report_area}
}

#==================================================================================#
# Compile 1
#==================================================================================#

#---------- Compile ----------#
if { $ENABLE_TOPO == 1 } {
  redirect -tee -file $MCMM_on_off/report-$TOPO_WLM/compile_ultra-spg-retime-1.rpt \
    {compile_ultra -spg -retime}
} else {
  redirect -tee -file $MCMM_on_off/report-$TOPO_WLM/compile_ultra-retime-1.rpt \
    {compile_ultra -retime}
}

#---------- Report ----------#
report_post_Compile "compile-1"

#---- Report Power/SAIF ----#
report_power_saif "compile-1"

#return

#==================================================================================#
# Compile 2
#==================================================================================#

if { $ENABLE_TOPO == 0 } {
  #---------- Setting ----------#
  #group_path -weight 2 -critical_range 0.14 -name OUTPUTS
  #group_path -weight 2 -critical_range 0.14 -name P_CLK
  #group_path -weight 2 -critical_range 0.14 -name N_CLK
  #redirect -tee -file $MCMM_on_off/report-$TOPO_WLM/compile-2-report_path_group.rpt \
{report_path_group}

  #---------- Compile  ----------#
  if { $ENABLE_TOPO == 1 } {
    redirect -tee -file $MCMM_on_off/report-$TOPO_WLM/compile_ultra-spg-retime-2.rpt \
      {compile_ultra -spg -retime -incremental}
  } else {
    redirect -tee -file $MCMM_on_off/report-$TOPO_WLM/compile_ultra-retime-2.rpt \
      {compile_ultra -retime -incremental}
  }

  #---------- Report ----------#
  report_post_Compile "compile-2"

  #---- Report Power/SAIF ----#
  report_power_saif "compile-2"
}

#==================================================================================#
# Compile 3
#==================================================================================#

#---------- Setting ----------#
#group_path -weight 5 -critical_range 0.14 -name P_CLK
#group_path -weight 5 -critical_range 0.14 -name N_CLK
#redirect -tee -file $MCMM_on_off/report-$TOPO_WLM/compile-3-report_path_group.rpt \
#{report_path_group}

#---------- Compile  ----------#
#if {$ENABLE_TOPO == 1} {
#  redirect -tee -file $MCMM_on_off/report-$TOPO_WLM/compile_ultra-spg-retime-3.rpt \
#  {compile_ultra -spg -retime -incremental}
#} else {
#  redirect -tee -file $MCMM_on_off/report-$TOPO_WLM/compile_ultra-spg-retime-3.rpt \
#  {compile_ultra -retime -incremental}
#}

#---------- Report ----------#
#report_post_Compile 3

#==================================================================================#
# Compile for Area Optimization
#==================================================================================#

redirect -tee -file $MCMM_on_off/report-$TOPO_WLM/postcompile-report_area-preOpto.rpt \
  {report_area}

#---------- Compile  ----------#
redirect -tee -file $MCMM_on_off/report-$TOPO_WLM/optimize_netlist-area.rpt \
  {optimize_netlist -area}

#---------- Report ----------#
report_post_Compile "compile-area"

#---- Report Power/SAIF ----#
report_power_saif "compile-area"

#list_licenses
#report_hierarchy -noleaf
#get_cells -hierarchical R_*

#==================================================================================#
# Report(Post-Compile)
#==================================================================================#

printvar register_replication_naming_style
filter_collection [all_registers] "full_name =~ *_rep*"

#==================================================================================#
# Write
#==================================================================================#

write_file -hierarchy -format ddc -output $MCMM_on_off/mapped/cisc-$TOPO_WLM.ddc
write_file -hierarchy -format verilog -output $MCMM_on_off/mapped/cisc-$TOPO_WLM.v

foreach scenario [all_scenarios] {
  current_scenario $scenario

  write_sdc $MCMM_on_off/write/sdc/cisc-$TOPO_WLM-$scenario.sdc
  write_sdf -version 2.1 -significant_digits 6 \
    $MCMM_on_off/write/sdf/cisc-$TOPO_WLM-$scenario-2.1.sdf
}

write_icc2_files -output $MCMM_on_off/write/cisc_icc2-$TOPO_WLM -force

#==================================================================================#
# SVF Stop
#==================================================================================#

set_svf off

#==================================================================================#
# Exit
#==================================================================================#

exit
