################################################################################
#
# Created by icc2 write_script on Fri May  1 19:08:28 2026
#
################################################################################

################################################################################
#
# Units
# time_unit               : 1e-09
# resistance_unit         : 1000000
# capacitive_load_unit    : 1e-15
# voltage_unit            : 1
# current_unit            : 1e-06
# power_unit              : 1e-12
################################################################################



# SPECIAL inbuilt contraints, controlled using app options:  
group_path -name **in2reg_default** -from [all_inputs] -to [all_registers]
group_path -name **reg2out_default** -from [all_registers] -to [all_outputs]
group_path -name **in2out_default** -from [all_inputs] -to [all_outputs]
# MD5_SIGNATURE: D41D8CD98F00B204E9800998ECF8427E 
