

#==================================================================================#
# Variables Setting
#==================================================================================#


set SPEF_MAX_FILE cisc.0p78v
set SPEF_MIN_FILE cisc.1p05v_bc

set SDC_MAX_FILE cisc_func_0p78v.sdc
set SDC_MIN_FILE cisc_func_1p05v_bc.sdc

set UPF_FILE cisc.upf


#==================================================================================#
# Read
#==================================================================================#


#---------- Netlist ----------#
read_verilog $NETLIST_FILES
current_design $DESIGN_NAME
#link_design -verbose

#---------- UPF ----------#
load_upf -echo $UPF_FILE


#==================================================================================#
# Additional Constraint
#==================================================================================#


set_case_analysis 0 [get_ports reset]


#==================================================================================#
# set_app_var
#==================================================================================#


#---------- load location of parasitics file ----------#
set_app_var read_parasitics_load_locations true
# default: false
#    Specifies  that read_parasitics should load location information
#    during the reading of a parasitics file.

#---------- slacks of all pins ----------#
set_app_var timing_save_pin_arrival_and_slack true
# default: false
#    Specifies whether the slacks of all pins are kept in memory.
#    When set to false (the default), the slacks are preserved only for endpoints of the design.

#---------- Enable PT-SI ----------#
set_app_var si_enable_analysis true
# default: false
#    Enables or disables PrimeTime SI, which performs crosstalk analysis.

#---------- Enable PT-PX ----------#
#set_app_var power_enable_analysis true
# default: false
#    Enables or disables PrimeTime PX, which provides power analysis.


#==================================================================================#
# Configure Physical Information
# needed for ECO along with Voltage Areas
#==================================================================================#


set TECH_LEF_FILES saed32_tech.lef
set LEF_FILES stdcell_rvt.lef
set LIB_SPACING_RULE lib_spacing_rules.tcl.enc.gz
set DESIGN_DEF floorplan.def.gz

set_eco_options -physical_tech_lib_path $TECH_LEF_FILES \
                -physical_lib_path $LEF_FILES \
                -physical_lib_constraint_file $LIB_SPACING_RULE \
                -physical_design_path $DESIGN_DEF \
                -log_file $REPORTS_DIR/lef_def.log
#-physical_constraint_file va.tcl


#==================================================================================#
# End
#==================================================================================#




