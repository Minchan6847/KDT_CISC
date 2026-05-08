# pt_shell -multi_scenario -f Tcl/pt.tcl | tee -i pt.log
#    run PrimeTime in distributed  multi-scenario  analysis  (DMSA) mode
#    by invoking pt_shell with the -multi_scenario option.

#==================================================================================#
# Physically Aware ECO in PT
#==================================================================================#

# pt_shell -f Tcl/pt.tcl | tee -i reports/pt-max.log
# pt_shell -f Tcl/pt.tcl | tee -i reports/pt-min.log

#==================================================================================#
# min_max variable: Select Setup or Hold Analysis
# REPORTS_DIR variable: Specify the directory for saving reports
#==================================================================================#

# Set min_max variable to "max" or "min" to select the scenario and constraints for setup or hold analysis, respectively.
source -echo -verbose Tcl/min_max_setting/min_max_setting.tcl

# set REPORTS_DIR "MCMM_on/topo/6.Routing/"
# or
# set REPORTS_DIR "MCMM_on/topo/7.PT_ECO/"
source -echo -verbose Tcl/reports_dir_setting/reports_dir_setting.tcl

#==================================================================================#
# Global Options Setting
#==================================================================================#

set sh_source_emits_line_numbers E
set sh_continue_on_error true

# Allow source to use search_path
set sh_source_uses_search_path true

set report_default_significant_digits 6

#==================================================================================#
# Variables Setting
#==================================================================================#

set NETLIST_FILES "cisc.v"

set SPEF_MAX_FILE cisc.0p78v
set SPEF_MIN_FILE cisc.1p05v_bc

set SDC_MAX_FILE cisc_func_0p78v.sdc
set SDC_MIN_FILE cisc_func_1p05v_bc.sdc

set UPF_FILE cisc.upf

#==================================================================================#
# Library Setting
#==================================================================================#

if { $ENABLE_SETUP } {
  set TARGET_LIBRARY_FILES $LIB_0P78V
} else {
  set TARGET_LIBRARY_FILES $LIB_1P05V
}

set target_library $TARGET_LIBRARY_FILES
set link_path "* $target_library $ADDITIONAL_LINK_LIB_FILES"

#==================================================================================#
# Read
#==================================================================================#

# ---------- Netlist ----------#
read_verilog $NETLIST_FILES
current_design $DESIGN_NAME
# link_design -verbose

# ---------- Back Annotation ----------#
set_app_var read_parasitics_load_locations true
# default: false
#    Specifies  that read_parasitics should load location information
#    during the reading of a parasitics file.

if { $ENABLE_SETUP } {
  read_parasitics -format SPEF -keep_capacitive_coupling $SPEF_MAX_FILE
} else {
  read_parasitics -format SPEF -keep_capacitive_coupling $SPEF_MIN_FILE
}
#    -keep_capacitive_coupling: Indicates  that  the  cross  capacitors are to be kept in the RC
#                               networks  data  structure.   This  facilitates  the   capacitive
#                               crosstalk  analysis,  but  does not turn it on.

redirect -tee -file $REPORTS_DIR/$min_max/report_annotated_parasitics.rpt \
  {report_annotated_parasitics}
if { [file exists ./parasitics_command.log] } {
  sh mv ./parasitics_command.log ./$REPORTS_DIR/$min_max/parasitics_command.log
}

# ---------- UPF ----------#
load_upf -echo $UPF_FILE

# ---------- Constraints ----------#
if { $ENABLE_SETUP } {
  read_sdc -echo $SDC_MAX_FILE
} else {
  read_sdc -echo $SDC_MIN_FILE
}

# ---------- set_dont_touch ----------#
# source -echo -verbose ../icc2/MCMM_on/topo/write/wscript_PT/design.tcl

# Clock Tree Synthesis
# set_propagated_clock [all_clocks]

set_case_analysis 0 [get_ports reset]

#==================================================================================#
# Update timing
# with pin slack and arrival info
#==================================================================================#

set_app_var timing_save_pin_arrival_and_slack true
# default: false
#    Specifies whether the slacks of all pins are kept in memory.
#    When set to false (the default), the slacks are preserved only for endpoints of the design.

set_app_var si_enable_analysis true
# default: false
#    Enables or disables PrimeTime SI, which performs crosstalk analysis.

# set_app_var power_enable_analysis true
# default: false
#    Enables or disables PrimeTime PX, which provides power analysis.

redirect -tee -file $REPORTS_DIR/$min_max/update_timing-full.rpt \
  {update_timing -full}
#    update_timing: Updates timing information on the current design.
#    -full: Indicates  that  the  entire  timing analysis is to be performed
#           from the beginning. The default is  to  perform  an  incremental
#           analysis,  which  updates  only out-of-date information and runs
#           more quickly.

redirect -tee -file $REPORTS_DIR/$min_max/report_disable_timing.rpt \
  {report_disable_timing}

#==================================================================================#
# Configure Physical Information
# needed for ECO along with Voltage Areas
#==================================================================================#

# set TECH_LEF_FILES saed32_tech.lef
# set TECH_LEF_FILES /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/lef/saed32_tech.lef
set TECH_LEF_FILES ../$DESIGN_REF_DATA_PATH/lef/saed32_tech.lef

#set LEF_FILES [list \
  ../../../lib/stdcell_hvt/lef/saed32nm_hvt_1p9m.lef \
  ../../../lib/stdcell_rvt/lef/saed32nm_rvt_1p9m.lef \
  ../../../lib/stdcell_lvt/lef/saed32nm_lvt_1p9m.lef]
#set LEF_FILES [list \
  /home/user/Desktop/all_lab_student/lib/stdcell_hvt/lef/saed32nm_hvt_1p9m.lef \
  /home/user/Desktop/all_lab_student/lib/stdcell_rvt/lef/saed32nm_rvt_1p9m.lef \
  /home/user/Desktop/all_lab_student/lib/stdcell_lvt/lef/saed32nm_lvt_1p9m.lef]
#set LEF_FILES [list \
  ../../icc2/MCMM_on/topo/write/lef/stdcell-saed32hvt_dlvl_tt0p_v.lef \
  ../../icc2/MCMM_on/topo/write/lef/stdcell-saed32hvt_dlvl_v.lef \
  ../../icc2/MCMM_on/topo/write/lef/stdcell-saed32hvt_pg_tt_v125c.lef \
  ../../icc2/MCMM_on/topo/write/lef/stdcell-saed32hvt_pg_v125c.lef \
  ../../icc2/MCMM_on/topo/write/lef/stdcell-saed32hvt_tt0p_v125c.lef \
  ../../icc2/MCMM_on/topo/write/lef/stdcell-saed32hvt_tt_v125c.lef \
  ../../icc2/MCMM_on/topo/write/lef/stdcell-saed32hvt_ulvl_tt_v.lef \
  ../../icc2/MCMM_on/topo/write/lef/stdcell-saed32hvt_v125c.lef \
  ../../icc2/MCMM_on/topo/write/lef/stdcell-saed32lvt_c.lef \
  ../../icc2/MCMM_on/topo/write/lef/stdcell-saed32lvt_dlvl_v.lef \
  ../../icc2/MCMM_on/topo/write/lef/stdcell-saed32lvt_pg_c.lef \
  ../../icc2/MCMM_on/topo/write/lef/stdcell-saed32lvt_ulvl_v.lef \
  ../../icc2/MCMM_on/topo/write/lef/stdcell-saed32rvt_c.lef \
  ../../icc2/MCMM_on/topo/write/lef/stdcell-saed32rvt_dlvl_v.lef \
  ../../icc2/MCMM_on/topo/write/lef/stdcell-saed32rvt_pg_c.lef \
  ../../icc2/MCMM_on/topo/write/lef/stdcell-saed32rvt_ulvl_v.lef \
  ../../icc2/MCMM_on/topo/write/lef/stdcell-sram2rw16x4_tt1p_v125c.lef]
set LEF_FILES ../$DESIGN_REF_DATA_PATH/lef/stdcell-saed32nm.lef

set LIB_SPACING_RULE ../$DESIGN_REF_DATA_PATH/lib_spacing_rules.tcl.enc.gz
# set LIB_SPACING_RULE /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/lib_spacing_rules.tcl.enc.gz

set DESIGN_DEF ../$DESIGN_REF_DATA_PATH/cisc_fp_dir/floorplan.def.gz
# set DESIGN_DEF /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/cisc_fp_dir/floorplan.def.gz

set_eco_options -physical_tech_lib_path $TECH_LEF_FILES \
  -physical_lib_path $LEF_FILES \
  -physical_design_path $DESIGN_DEF \
  -physical_lib_constraint_file $LIB_SPACING_RULE \
  -log_file ./lef_def.log
# -log_file $REPORTS_DIR/$min_max/lef_def.log

# -physical_constraint_file va.tcl

report_eco_options

#==================================================================================#
# Sanity Checks
#==================================================================================#

# Ensure design is properly constrained
redirect -tee -file $REPORTS_DIR/$min_max/check_timing-verbose.rpt \
  {check_timing -verbose}

redirect -tee -file $REPORTS_DIR/$min_max/report_design.rpt \
  {report_design}

#==================================================================================#
# Identify Violations
#==================================================================================#

redirect -tee -file $REPORTS_DIR/$min_max/report_constraint-all_violators.rpt \
  {report_constraint -all_violators -nosplit}
redirect -tee -file $REPORTS_DIR/$min_max/report_constraint-all_violators-pba_mode+exhaustive.rpt \
  {report_constraint -all_violators -pba_mode exhaustive -nosplit}

redirect -tee -file $REPORTS_DIR/$min_max/report_noise.rpt \
  {report_noise}

redirect -tee -file $REPORTS_DIR/$min_max/report_timing.rpt \
  {report_timing -delay_type $min_max}
redirect -tee -file $REPORTS_DIR/$min_max/report_timing-SI.rpt \
  {report_timing -crosstalk_delta -transition_time -delay_type $min_max}
redirect -tee -file $REPORTS_DIR/$min_max/report_timing-2.rpt \
  {report_timing \
    -crosstalk_delta \
    -transition_time \
    -delay_type $min_max \
    -max_paths 20 \
    -path_type full_clock_expanded \
    -input_pins \
    -nets \
    -transition_time \
    -capacitance \
    -slack_lesser_than 10 \
    -pba_mode exhaustive}

# report_power

redirect -tee -file $REPORTS_DIR/$min_max/report_qor.rpt \
  {report_qor}
redirect -tee -file $REPORTS_DIR/$min_max/report_qor-pba_mode+exhaustive.rpt \
  {report_qor -pba_mode exhaustive}
redirect -tee -file $REPORTS_DIR/$min_max/report_qor-summary.rpt \
  {report_qor -summary}
redirect -tee -file $REPORTS_DIR/$min_max/report_qor-summary-pba_mode+exhaustive.rpt \
  {report_qor -summary -pba_mode exhaustive}

redirect -tee -file $REPORTS_DIR/$min_max/report_global_timing.rpt \
  {report_global_timing}
redirect -tee -file $REPORTS_DIR/$min_max/report_global_timing-pba_mode+exhaustive.rpt \
  {report_global_timing -pba_mode exhaustive}

#==================================================================================#
# Set Scenario and Constraints
#==================================================================================#

# source -echo -verbose ../icc2/MCMM_on/topo/write/wscript_PT/top_modified.tcl

#==================================================================================#
# Report
#==================================================================================#

redirect -tee -file $REPORTS_DIR/$min_max/report_clock-skew-attribute.rpt \
  {report_clock -skew -attribute}

redirect -tee -file $REPORTS_DIR/$min_max/report_analysis_coverage.rpt \
  {report_analysis_coverage}

redirect -tee -file $REPORTS_DIR/$min_max/report_reference.rpt \
  {report_reference}

#==================================================================================#
# Write SDF for VCS simulation
#==================================================================================#

set timing_reduce_parallel_cell_arcs false ;# default: true
#    Enables merging parallel cell arcs to reduce the memory footprint.
#    Multiple parallel cell arcs of the same sense can exist between the same pair of pins.
#    When you set this variable to false, each parallel cell arc might have a different delay.

#remove_case_analysis -all
write_sdf -version 2.1 -significant_digits 6 \
  $REPORTS_DIR/sdf/cisc-$min_max-2.1.sdf
write_sdf -version 3.0 -significant_digits 6 \
  $REPORTS_DIR/sdf/cisc-$min_max-3.0.sdf
#    write_sdf: Writes the Standard Delay Format (SDF) file
#set_case_analysis 0 [get_ports reset]

#==================================================================================#
# Save Session
#==================================================================================#

if { $ENABLE_SETUP } {
  save_session $REPORTS_DIR/session/cisc_max_state
} else {
  save_session $REPORTS_DIR/session/cisc_min_state
}

#==================================================================================#
# Exit
#==================================================================================#

exit
