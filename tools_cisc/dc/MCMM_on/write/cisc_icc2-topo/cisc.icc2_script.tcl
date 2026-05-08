set _DCG_ICC2_DIR_ [file dirname [file normalize [info script]]]



##################################################################
# Read Design
##################################################################
if {[file exists ${_DCG_ICC2_DIR_}/cisc.v]} {
read_verilog ${_DCG_ICC2_DIR_}/cisc.v -top cisc
}



##################################################################
# Read settings
##################################################################
if {[file exists ${_DCG_ICC2_DIR_}/cisc.settings.tcl]} {
source -continue_on_error ${_DCG_ICC2_DIR_}/cisc.settings.tcl 
}



##################################################################
# Read SDC
##################################################################
if {[file exists ${_DCG_ICC2_DIR_}/cisc.MCMM/top.tcl]} {
source -continue_on_error ${_DCG_ICC2_DIR_}/cisc.MCMM/top.tcl 
}



##################################################################
# Read Floorplan
##################################################################
if {[file exists ${_DCG_ICC2_DIR_}/cisc.floorplan/floorplan.tcl]} {
source -continue_on_error ${_DCG_ICC2_DIR_}/cisc.floorplan/floorplan.tcl 
}



##################################################################
# Read scan DEF
##################################################################
if {[file exists ${_DCG_ICC2_DIR_}/cisc.scan.def]} {
read_def ${_DCG_ICC2_DIR_}/cisc.scan.def 
}



##################################################################
# Read the SAIF
##################################################################
set __DCGICC2_CURRENT_SCENARIO__ [current_scenario]
if {[file exists ${_DCG_ICC2_DIR_}/cisc.SAIF/scenario_func_0p78v.saif]} {
current_scenario func_0p78v; read_saif ${_DCG_ICC2_DIR_}/cisc.SAIF/scenario_func_0p78v.saif 
}
if {[file exists ${_DCG_ICC2_DIR_}/cisc.SAIF/scenario_func_0p85v.saif]} {
current_scenario func_0p85v; read_saif ${_DCG_ICC2_DIR_}/cisc.SAIF/scenario_func_0p85v.saif 
}
if {[file exists ${_DCG_ICC2_DIR_}/cisc.SAIF/scenario_func_1p05v.saif]} {
current_scenario func_1p05v; read_saif ${_DCG_ICC2_DIR_}/cisc.SAIF/scenario_func_1p05v.saif 
}
current_scenario ${__DCGICC2_CURRENT_SCENARIO__}



