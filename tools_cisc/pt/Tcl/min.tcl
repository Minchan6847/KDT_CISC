

#==================================================================================#
# Library Setting
#==================================================================================#


set target_library $LIB_1P05V
set link_path "* $target_library $ADDITIONAL_LINK_LIB_FILES"


#==================================================================================#
# Read
#==================================================================================#


read_parasitics -format SPEF -keep_capacitive_coupling $SPEF_MIN_FILE
#    -keep_capacitive_coupling: Indicates  that  the  cross  capacitors are to be kept in the RC
#                               networks  data  structure.   This  facilitates  the   capacitive
#                               crosstalk  analysis,  but  does not turn it on.

read_sdc -echo $SDC_MIN_FILE


#==================================================================================#
# End
#==================================================================================#



