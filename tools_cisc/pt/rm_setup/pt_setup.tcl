### pt_setup.tcl file              ###

### Start of PrimeTime Runtime Variables ###

##########################################################################################
# PrimeTime Variables PrimeTime RM script
# Script: pt_setup.tcl
# Version: C-2009.06-SP2 (September. 28, 2009)
# Copyright (C) 2008-2009 Synopsys All rights reserved.
##########################################################################################

source ./rm_setup/common_setup.tcl -echo -verbose

######################################
# Report and Results directories
######################################

#set REPORTS_DIR "reports"
#file mkdir $REPORTS_DIR

######################################
# Library & Design Setup
######################################

### Mode : Generic

set search_path ". $ADDITIONAL_SEARCH_PATH $search_path"
#set target_library $TARGET_LIBRARY_FILES
#set link_path "* $target_library $ADDITIONAL_LINK_LIB_FILES"

# Provide list of  Verilog netlist file. It can be compressed ---example "A.v B.v C.v"

# DESIGN_NAME will be checked for existence from common_setup.tcl
if { [string length $DESIGN_NAME] > 0 } {

} else {
  set DESIGN_NAME "" ;#  The name of the top-level design
}

######################################
# Back Annotation File Section
######################################

#PARASITIC Files --- example "top.sbpf A.sbpf"
#The path (instance name) and name of the parasitic file --- example "top.spef A.spef"
#Each PARASITIC_PATH entry corresponds to the related PARASITIC_FILE for the specific block"
#For a single toplevel PARASITIC file please use the toplevel design name in PARASITIC_PATHS variable."

#set PARASITIC_PATHS ""
#set PARASITIC_FILES "cisc.0p78v cisc.1p05v_bc"

######################################
# Constraint Section Setup
######################################
# Provide one or a list of constraint files.  for example "top.sdc" or "clock.sdc io.sdc te.sdc"

#set CONSTRAINT_FILES "\
cisc_func_0p78v_bc.sdc \
cisc_func_0p85v_bc.sdc \
cisc_func_1p05v_bc.sdc \
cisc_func_0p78v.sdc \
cisc_func_0p85v.sdc \
cisc_func_1p05v.sdc \
"

######################################
# End
######################################

### End of PrimeTime Runtime Variables ###
