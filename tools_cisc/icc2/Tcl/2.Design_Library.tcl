#icc2_shell -f Tcl/2.Design_Library.tcl | tee -i MCMM_off/topo/icc2_shell-2.Design_Library.log
#icc2_shell -f Tcl/2.Design_Library.tcl | tee -i MCMM_on/topo/icc2_shell-2.Design_Library.log

#icc2_shell -f Tcl/2.Design_Library.tcl | tee -i MCMM_off/WLM/icc2_shell-2.Design_Library.log
#icc2_shell -f Tcl/2.Design_Library.tcl | tee -i MCMM_on/WLM/icc2_shell-2.Design_Library.log

#==================================================================================#
# MCMM: on/off
# DC mode: topo/WLM
#==================================================================================#

source -echo -verbose ../../tcl/mode_setting.tcl

#==================================================================================#
# Set variables
#==================================================================================#

set STAGE "2.Design_Library"
set PATH_STAGE $MCMM_on_off/$TOPO_WLM/$STAGE

#==================================================================================#
# Procedures
# proc_report_activity
#==================================================================================#

source -echo -verbose scripts/icc2_procs.tcl

#==================================================================================#
# Library(NDM) / tech-only NDM or techrology file
#==================================================================================#

# source rm_setup/common_setup.tcl

set USE_MY_NDM 0

if { $USE_MY_NDM } {
  set REFERENCE_LIBRARY [list \
    saed32nm.ndm \
    sram2rw16x4_tt1p_v125c.ndm]
} else {
  set REFERENCE_LIBRARY [list \
    saed32hvt_dlvl_tt0p_v.ndm \
    saed32hvt_pg_tt_v125c.ndm \
    saed32hvt_tt_v125c.ndm \
    saed32hvt_pg_v125c.ndm \
    saed32hvt_dlvl_v.ndm \
    saed32hvt_ulvl_tt_v.ndm \
    saed32hvt_v125c.ndm \
    saed32hvt_tt0p_v125c.ndm \
    saed32lvt_pg_c.ndm \
    saed32lvt_c.ndm \
    saed32lvt_dlvl_v.ndm \
    saed32lvt_ulvl_v.ndm \
    saed32rvt_pg_c.ndm \
    saed32rvt_c.ndm \
    saed32rvt_dlvl_v.ndm \
    saed32rvt_ulvl_v.ndm \
    sram2rw16x4_tt1p_v125c.ndm]
}

set TECH_ONLY_NDM saed32_1p9m_tech.ndm
set TECH_FILE saed32nm_1p9m_mw.tf

#==================================================================================#
# lappend search_path
#==================================================================================#

if { $USE_MY_NDM } {
  lappend search_path \
    ./ndm
} else {
  lappend search_path \
    ../../lib/stdcell_hvt/ndms \
    ../../lib/stdcell_rvt/ndms \
    ../../lib/stdcell_lvt/ndms
}

lappend search_path \
  ../../lib/sram/ndms \
  ../../tech/milkyway

#==================================================================================#
# create design library
#==================================================================================#

#------- Using technology-only NDM and my or given STD cell NDM -------#

sh pwd
sh rm -rf $MCMM_on_off/$TOPO_WLM/cisc.nlib.bak
sh cp -r $MCMM_on_off/$TOPO_WLM/cisc.nlib $MCMM_on_off/$TOPO_WLM/cisc.nlib.bak
sh rm -rf $MCMM_on_off/$TOPO_WLM/cisc.nlib

create_lib $MCMM_on_off/$TOPO_WLM/cisc.nlib \
  -use_technology_lib $TECH_ONLY_NDM \
  -ref_libs "$TECH_ONLY_NDM $REFERENCE_LIBRARY"

derive_design_level_via_regions

#------- Using .tf file and given STD cell NDM -------#

# create_lib cisc.nlib \
  -technology $TECH_FILE \
  -ref_libs $REFERENCE_LIBRARY

# set_attribute [get_site_defs unit] is_default true
# set_attribute [get_site_defs unit] symmetry Y

# set_attribute [get_layers {M1 M3}] track_offset 0
# set_attribute [get_layers {M2 M4}] track_offset 0

# set_attribute [get_layers {M1 M3}] routing_direction horizontal
# set_attribute [get_layers {M2 M4}] routing_direction vertical

# derive_design_level_via_regions

#==================================================================================#
# Report tech-only NDM
#==================================================================================#

redirect -tee -file $PATH_STAGE/report_lib-parasitic_tech+saed32_1p9m_tech.rpt \
  {report_lib -parasitic_tech saed32_1p9m_tech}

#==================================================================================#
# Read nxtgrd
#==================================================================================#

# read_parasitic_tech -name Cmax -layermap saed32nm_tf_itf_tluplus.map saed32nm_1p9m_Cmax.nxtgrd

#==================================================================================#
# Report placement site and routing layer settings
#==================================================================================#

# report placement site
redirect -tee -file $PATH_STAGE/report_attributes+unit.rpt \
  {report_attributes -application [get_site_defs unit]}

redirect -tee -file $PATH_STAGE/get_attribute+unit+is_default.rpt \
  {get_attribute [get_site_defs unit] is_default}
redirect -tee -file $PATH_STAGE/get_attribute+unit+symmetry.rpt \
  {get_attribute [get_site_defs unit] symmetry}

# report routing layer settings 1
redirect -tee -file $PATH_STAGE/report_attributes+layers+M1,M3-1.rpt \
  {report_attributes -application [get_layers {M1 M3}]}
redirect -tee -file $PATH_STAGE/report_attributes+layers+M2,M4-1.rpt \
  {report_attributes -application [get_layers {M2 M4}]}

redirect -tee -file $PATH_STAGE/get_attribute+M1,M2,M3,M4+routing_direction-1.rpt \
  {get_attribute [get_layers {M1 M2 M3 M4}] routing_direction}

#==================================================================================#
# Source icc2_script
#==================================================================================#

# Read Design(Load the netlist(+link_block))
# Read Settings(place_opt.flow.do_spg -value true, lvt 25% limit, etc.)
# Read SDC
# Read Floorplan
# Read scan DEF(no exist in this project)

source ../dc/$MCMM_on_off/write/cisc_icc2-$TOPO_WLM/cisc.icc2_script.tcl ;# from DC using write_icc2_files

get_blocks cisc

# report routing layer settings 2
redirect -tee -file $PATH_STAGE/report_attributes+layers+M1,M3-2.rpt \
  {report_attributes -application [get_layers {M1 M3}]}
redirect -tee -file $PATH_STAGE/report_attributes+layers+M2,M4-2.rpt \
  {report_attributes -application [get_layers {M2 M4}]}

redirect -tee -file $PATH_STAGE/get_attribute+M1,M2,M3,M4+routing_direction-2.rpt \
  {get_attribute [get_layers {M1 M2 M3 M4}] routing_direction}

#==================================================================================#
# Rename mode/corner
#==================================================================================#

report_scenarios

remove_duplicate_timing_contexts
report_scenarios

write_script -output $MCMM_on_off/$TOPO_WLM/write/wscript_ICC2 -force

remove_scenarios -all
remove_corners -all
remove_modes -all

#---------------- Rename tcl file name ----------------#
# mode_func_1p05v.tcl -> mode_func.tcl
file rename $MCMM_on_off/$TOPO_WLM/write/wscript_ICC2/mode_func_1p05v.tcl \
  $MCMM_on_off/$TOPO_WLM/write/wscript_ICC2/mode_func.tcl

# ex. corner_func_1p05v.tcl -> corner_1p05v.tcl
set cornerFileNames [sh find $MCMM_on_off/$TOPO_WLM/write/wscript_ICC2/ -name "corner_*"]
foreach cornerFileName $cornerFileNames {
  set new_cornerFileName [string map {"func_" ""} $cornerFileName]
  file rename $cornerFileName $new_cornerFileName
}

#---------------- Replace mode/corner name in top.tcl----------------#

# file copy $MCMM_on_off/$TOPO_WLM/write/wscript_ICC2/top.tcl \
  $MCMM_on_off/$TOPO_WLM/write/wscript_ICC2/top.tcl.bak

set infile "$MCMM_on_off/$TOPO_WLM/write/wscript_ICC2/top.tcl"
set outfile "$MCMM_on_off/$TOPO_WLM/write/wscript_ICC2/top_modified.tcl"

# --- read --- #
set fp [open $infile r]
set data [read $fp]
close $fp
################

# [Example]
# mode: func_1p05v -> func
# corner: func_1p05v -> 1p05v
set replace_map {
  "[list func_1p05v]" "[list func]"
  "-mode func_1p05v" "-mode func"
  "current_mode func_1p05v" "current_mode func"

  "[list func_0p78v func_0p78v_bc func_0p85v func_0p85v_bc" "[list 0p78v 0p78v_bc 0p85v 0p85v_bc"
  "func_1p05v func_1p05v_bc]" "1p05v 1p05v_bc]"
  "-corner func_0p78v" "-corner 0p78v"
  "-corner func_0p85v" "-corner 0p85v"
  "-corner func_1p05v" "-corner 1p05v"
  "current_corner func_1p05v" "current_corner 1p05v"
}
set data [string map $replace_map $data]

# regsub -all {OLD_STRING} $data {NEW_STRING} new_data
# regsub -all {\mfunc_([0-9]+p[0-9]+v_[A-Za-z0-9_]+)\M} $data {\1} data

# --- write --- #
set fp [open $outfile w]
puts $fp $data
close $fp
#################

#---------------- Source top_modified.tcl----------------#
source -echo -verbose $MCMM_on_off/$TOPO_WLM/write/wscript_ICC2/top_modified.tcl

redirect -tee -file $PATH_STAGE/report_scenarios.rpt \
  {report_scenarios}

#==================================================================================#
# Read SAIF
#==================================================================================#

set_app_options -name power.enable_activity_persistency -value on
# default: lazy
#    The app option determines whether 'open_block/save_block' will read/write power analysis side files or not.
#    Possible values for this app option are: "off" | "lazy" | "on". Value "lazy" and "on" is exactly same.
#    Power analysis side files contains two files:
#    activity_data.misc containing switching activity data and common_data.misc.
#    common_data.misc contains data for commands:
#    set_threshold_voltage_group_type, set_power_clock_scaling and set_power_derate.

set_app_options -name power.propagation_effort -value high
# default: medium
#    Specifies the effort level to be used during the propagation of switching activity.
#    On higher effort levels, the tool uses more randomly generated switching activities
#    to propagate the switching activity.

proc_report_activity "pre_Reset_Activity"

reset_switching_activity -scenarios [all_scenarios]
#    Resets switching activity information on nets, pins, ports, and cells in the current design

proc_report_activity "post_Reset_Activity"

foreach scenario [list func_0p78v func_0p85v func_1p05v] {
  redirect -tee -file $PATH_STAGE/read_saif-$scenario.rpt \
    {read_saif ../vcs/$MCMM_on_off/$TOPO_WLM/post_dc_$scenario/activity_from_fsdb-post_dc_$scenario.saif \
             -strip_path cisc_tb/U0 -ignore_name_mapping -report -scenarios [list $scenario ${scenario}_bc]}
  # scenario-specific
  #    Reads a Switching Activity Interchange Format (SAIF) file and annotates
  #    switching activity information on the nets, pins, and ports in the current design.
  #    -ignore_name_mapping:
  #    Reads a SAIF file generated from the current design where no name mapping needs to be performed.
  #    For example, when reading a gate level SAIF file generated from the same netlist.
  #    This allows the existing name mapping database to be preserved but not used for the read_saif command.
  #    -report:
  #    When specified, the command generates a summary which indicates number of objects present
  #    in saif file which were found in the design and also number of objects present in design
  #    which were found in the saif file.
}

proc_report_activity "post_Read_SAIF"

redirect -tee -file $PATH_STAGE/propagate_switching_activity.rpt \
  {propagate_switching_activity -scenarios [all_scenarios]}
# Use this command to force propagation of the power switching activity information.
# During the propagation of the switching activity, the information annotated using the read_saif,
# set_switching_activity commands is used to estimate the activity on unannotated nets.
# All commands that need switching activity information on all design objects use the switching activity
# propagation mechanism automatically.

proc_report_activity "post_Propagate_Activity"

#==================================================================================#
# Load the netlist and link
#==================================================================================#

# Load UPF: skip

# read_verilog -top cisc ../dc/mapped/cisc-topo.v
# link_block

# get_blocks cisc

redirect -tee -file $PATH_STAGE/report_design_mismatch-verbose.rpt \
  {report_design_mismatch -verbose}
redirect -tee -file $PATH_STAGE/get_cells-hierarchical-filter+is_unbound.rpt \
  {get_cells -hierarchical -filter is_unbound}

#==================================================================================#
# Load floorplan
#==================================================================================#

# Load scan DEF, Define voltage area(s): skip
# skip, already included in cisc_icc2-topo/cisc.floorplan/floorplan.tcl

redirect -tee -file $PATH_STAGE/connect_pg_net.rpt \
  {connect_pg_net} ;# must explicitly connect P/G pins to supply nets(logical connections, not physical metal routes)
redirect -tee -file $PATH_STAGE/check_mv_design.rpt \
  {check_mv_design}

#==================================================================================#
# Apply routing layer settings (signal routing: M1 ~ M4)
#==================================================================================#

# skip, already included in cisc_icc2-topo/cisc.floorplan/floorplan.tcl

# report_ignored_layers
# set_ignored_layers -max_routing_layer M4 -min_routing_layer M1
redirect -tee -file $PATH_STAGE/report_ignored_layers \
  {report_ignored_layers}

#==================================================================================#
# Save the block
#==================================================================================#

rename_block -to_block cisc/init_design
save_block

#==================================================================================#
# Exit
#==================================================================================#

exit
