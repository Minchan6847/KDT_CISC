################################################################################
#
# Created by icc2 write_script on Fri May  1 19:05:31 2026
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
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_0p78v.tcl, \
#   line 19
set_operating_conditions -library saed32rvt_tt0p78v125c -analysis_type \
    on_chip_variation tt0p78v125c
set_scaling_lib_group -all
set_parasitic_parameters -early_spec saed32nm_1p9m_Cmax -late_spec \
    saed32nm_1p9m_Cmax
# MD5_SIGNATURE: 2FF3CFC347174C98AEF6A68E8BBA90F4 
