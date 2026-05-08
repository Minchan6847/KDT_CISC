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



