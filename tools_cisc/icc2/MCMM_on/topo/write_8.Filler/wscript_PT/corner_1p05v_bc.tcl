################################################################################
#
# Created by icc2 write_script on Fri May  1 19:10:24 2026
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


set_load -pin_load 2.66978 [get_ports {mem_data_in[7]}]
set_load -pin_load 2.66978 [get_ports {mem_data_in[6]}]
set_load -pin_load 2.66978 [get_ports {mem_data_in[5]}]
set_load -pin_load 2.66978 [get_ports {mem_data_in[4]}]
set_load -pin_load 2.66978 [get_ports {mem_data_in[3]}]
set_load -pin_load 2.66978 [get_ports {mem_data_in[2]}]
set_load -pin_load 2.66978 [get_ports {mem_data_in[1]}]
set_load -pin_load 2.66978 [get_ports {mem_data_in[0]}]
set_load -pin_load 2.66978 [get_ports {mem_data_out[7]}]
set_load -pin_load 2.66978 [get_ports {mem_data_out[6]}]
set_load -pin_load 2.66978 [get_ports {mem_data_out[5]}]
set_load -pin_load 2.66978 [get_ports {mem_data_out[4]}]
set_load -pin_load 2.66978 [get_ports {mem_data_out[3]}]
set_load -pin_load 2.66978 [get_ports {mem_data_out[2]}]
set_load -pin_load 2.66978 [get_ports {mem_data_out[1]}]
set_load -pin_load 2.66978 [get_ports {mem_data_out[0]}]
set_load -pin_load 2.66978 [get_ports {mem_data1[7]}]
set_load -pin_load 2.66978 [get_ports {mem_data1[6]}]
set_load -pin_load 2.66978 [get_ports {mem_data1[5]}]
set_load -pin_load 2.66978 [get_ports {mem_data1[4]}]
set_load -pin_load 2.66978 [get_ports {mem_data1[3]}]
set_load -pin_load 2.66978 [get_ports {mem_data1[2]}]
set_load -pin_load 2.66978 [get_ports {mem_data1[1]}]
set_load -pin_load 2.66978 [get_ports {mem_data1[0]}]
set_load -pin_load 2.66978 [get_ports {mem_data2[7]}]
set_load -pin_load 2.66978 [get_ports {mem_data2[6]}]
set_load -pin_load 2.66978 [get_ports {mem_data2[5]}]
set_load -pin_load 2.66978 [get_ports {mem_data2[4]}]
set_load -pin_load 2.66978 [get_ports {mem_data2[3]}]
set_load -pin_load 2.66978 [get_ports {mem_data2[2]}]
set_load -pin_load 2.66978 [get_ports {mem_data2[1]}]
set_load -pin_load 2.66978 [get_ports {mem_data2[0]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/corner_1p05v_bc.tcl, \
#   line 54
set_operating_conditions -library saed32rvt_tt1p05v125c -analysis_type \
    on_chip_variation tt1p05v125c
# Warning: Libcell power domain derates are skipped!

### Populated from ICC2 Corner-Specific POCV Corner Sigma Settings ###
set timing_pocvm_corner_sigma 3 
# MD5_SIGNATURE: 735699EF78E7DAAEB80D3482F3EAB9E2 
