#fm_shell -f Tcl/fm-WLM.tcl | tee -i fm-WLM.log

source ../dc/rm_setup/common_setup.tcl

set search_path "$search_path $ADDITIONAL_SEARCH_PATH"
set target_library "$TARGET_LIBRARY_FILES"
#set link_library "* $TARGET_LIBRARY_FILES"
 
#set Synopsys Auto Setup flow from minimum setup
set synopsys_auto_setup true

read_db -tech "$target_library"

set_svf "../dc/write/cisc-WLM.svf"	;# SVF file

read_verilog -r "../../rtl/cisc/cisc.v"			;# Reference RTL file
set_top "cisc"

read_ddc -i "../dc/mapped/cisc-WLM.ddc"				;# Implementation Gate level file
set_top "cisc"

redirect -tee -file report-WLM/match.rpt {match}
redirect -tee -file report-WLM/verify.rpt {verify}

redirect -tee -file report-WLM/report_guidance-summary.rpt {report_guidance -summary}

exit
