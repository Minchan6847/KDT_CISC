#fm_shell -f Tcl/fm.tcl | tee -i MCMM_off/topo/fm_shell.log
#fm_shell -f Tcl/fm.tcl | tee -i MCMM_on/topo/fm_shell.log

#fm_shell -f Tcl/fm.tcl | tee -i MCMM_off/WLM/fm_shell.log
#fm_shell -f Tcl/fm.tcl | tee -i MCMM_on/WLM/fm_shell.log

#==================================================================================#
# MCMM: on/off
# DC mode: topo/WLM
#==================================================================================#

source -echo -verbose ../../tcl/mode_setting.tcl

#==================================================================================#
# Setting
#==================================================================================#

source ../dc/rm_setup/common_setup.tcl

set search_path "$search_path $ADDITIONAL_SEARCH_PATH"
set target_library "$TARGET_LIBRARY_FILES"
#set link_library "* $TARGET_LIBRARY_FILES"

#set Synopsys Auto Setup flow from minimum setup
set synopsys_auto_setup true

#==================================================================================#
# Comparison target
#==================================================================================#

source -echo -verbose Tcl/comparison_target/comparison_target.tcl

#==================================================================================#
# Run FM
#==================================================================================#

read_db -tech "$target_library"

set_svf $SVF_FILES

# Reference RTL file
read_verilog -r "../../rtl/cisc/cisc.v"
set_top "cisc"

if { [string match "*.v" $IMPLEMENTATION_FILE] } {
  read_verilog -i -netlist $IMPLEMENTATION_FILE
  set_top "cisc"
} elseif { [string match "*.ddc" $IMPLEMENTATION_FILE] } {
  read_ddc -i $IMPLEMENTATION_FILE
  set_top "cisc"
} else {
  echo "Unsupported implementation file format: $IMPLEMENTATION_FILE"
  exit 1 ;# Exit with an error code
}

sh mkdir -p $REPORTS_DIR

redirect -tee -file $REPORTS_DIR/match.rpt \
  {match}
redirect -tee -file $REPORTS_DIR/verify.rpt \
  {verify}

redirect -tee -file $REPORTS_DIR/report_guidance-summary.rpt \
  {report_guidance -summary}

#==================================================================================#
# Exit
#==================================================================================#

exit 0
