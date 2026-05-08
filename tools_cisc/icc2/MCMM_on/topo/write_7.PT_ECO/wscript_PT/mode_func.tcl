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


# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/mode_func.tcl, \
#   line 45; \
#   /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p78v.tcl, \
#   line 19; \
#   /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p78v.tcl, \
#   line 21; \
#   /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p78v_bc.tcl, \
#   line 19; \
#   /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p78v_bc.tcl, \
#   line 21; \
#   /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p85v.tcl, \
#   line 19; \
#   /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p85v.tcl, \
#   line 21; \
#   /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p85v_bc.tcl, \
#   line 19; \
#   /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p85v_bc.tcl, \
#   line 21; \
#   /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_1p05v.tcl, \
#   line 19; \
#   /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_1p05v.tcl, \
#   line 21; \
#   /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_1p05v_bc.tcl, \
#   line 19; \
#   /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_1p05v_bc.tcl, \
#   line 21
create_clock -name CLK -period 1.4 -waveform {0 0.7} [get_ports {clk}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/mode_func.tcl, \
#   line 61; \
#   /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p78v.tcl, \
#   line 23; \
#   /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p78v_bc.tcl, \
#   line 23; \
#   /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p85v.tcl, \
#   line 23; \
#   /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p85v_bc.tcl, \
#   line 23; \
#   /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_1p05v.tcl, \
#   line 23; \
#   /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_1p05v_bc.tcl, \
#   line 23
create_generated_clock -name P_CLK -divide_by 1 -combinational -source \
    [get_ports {clk}] [get_pins {clk_gen1/p_clk}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/mode_func.tcl, \
#   line 77; \
#   /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p78v.tcl, \
#   line 25; \
#   /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p78v_bc.tcl, \
#   line 25; \
#   /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p85v.tcl, \
#   line 25; \
#   /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p85v_bc.tcl, \
#   line 25; \
#   /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_1p05v.tcl, \
#   line 25; \
#   /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_1p05v_bc.tcl, \
#   line 25
create_generated_clock -name N_CLK -divide_by 1 -combinational -invert -source \
    [get_ports {clk}] [get_pins {clk_gen1/n_clk}]
set_propagated_clock [get_clocks {CLK}]
set_propagated_clock [get_clocks {P_CLK}]
set_propagated_clock [get_clocks {N_CLK}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/mode_func.tcl, \
#   line 45; \
#   /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/mode_func.tcl, \
#   line 82
group_path -name CLK -weight 5 -to [get_clocks {CLK}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/mode_func.tcl, \
#   line 61; \
#   /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/mode_func.tcl, \
#   line 87
group_path -name P_CLK -weight 5 -to [get_clocks {P_CLK}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/mode_func.tcl, \
#   line 77; \
#   /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/mode_func.tcl, \
#   line 92
group_path -name N_CLK -weight 5 -to [get_clocks {N_CLK}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/mode_func.tcl, \
#   line 102
group_path -name COMBO -from [get_ports {VDD VSS reset clk}] -to [get_ports \
    {mem_data_in[7] mem_data_in[6] mem_data_in[5] mem_data_in[4] mem_data_in[3] \
    mem_data_in[2] mem_data_in[1] mem_data_in[0] mem_data_out[7] \
    mem_data_out[6] mem_data_out[5] mem_data_out[4] mem_data_out[3] \
    mem_data_out[2] mem_data_out[1] mem_data_out[0] mem_data1[7] mem_data1[6] \
    mem_data1[5] mem_data1[4] mem_data1[3] mem_data1[2] mem_data1[1] \
    mem_data1[0] mem_data2[7] mem_data2[6] mem_data2[5] mem_data2[4] \
    mem_data2[3] mem_data2[2] mem_data2[1] mem_data2[0]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/mode_func.tcl, \
#   line 105
group_path -name INPUTS -from [get_ports {VDD VSS reset clk}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/mode_func.tcl, \
#   line 115
group_path -name OUTPUTS -to [get_ports {mem_data_in[7] mem_data_in[6] \
    mem_data_in[5] mem_data_in[4] mem_data_in[3] mem_data_in[2] mem_data_in[1] \
    mem_data_in[0] mem_data_out[7] mem_data_out[6] mem_data_out[5] \
    mem_data_out[4] mem_data_out[3] mem_data_out[2] mem_data_out[1] \
    mem_data_out[0] mem_data1[7] mem_data1[6] mem_data1[5] mem_data1[4] \
    mem_data1[3] mem_data1[2] mem_data1[1] mem_data1[0] mem_data2[7] \
    mem_data2[6] mem_data2[5] mem_data2[4] mem_data2[3] mem_data2[2] \
    mem_data2[1] mem_data2[0]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/mode_func.tcl, \
#   line 119
set_false_path -from [get_clocks {P_CLK}] -through [get_ports {reset \
    mem_data_in[7] mem_data_in[6] mem_data_in[5] mem_data_in[4] mem_data_in[3] \
    mem_data_in[2] mem_data_in[1] mem_data_in[0] mem_data_out[7] \
    mem_data_out[6] mem_data_out[5] mem_data_out[4] mem_data_out[3] \
    mem_data_out[2] mem_data_out[1] mem_data_out[0] mem_data1[7] mem_data1[6] \
    mem_data1[5] mem_data1[4] mem_data1[3] mem_data1[2] mem_data1[1] \
    mem_data1[0] mem_data2[7] mem_data2[6] mem_data2[5] mem_data2[4] \
    mem_data2[3] mem_data2[2] mem_data2[1] mem_data2[0]}] -to [get_clocks {N_CLK}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/mode_func.tcl, \
#   line 123
set_false_path -from [get_clocks {N_CLK}] -through [get_ports {reset \
    mem_data_in[7] mem_data_in[6] mem_data_in[5] mem_data_in[4] mem_data_in[3] \
    mem_data_in[2] mem_data_in[1] mem_data_in[0] mem_data_out[7] \
    mem_data_out[6] mem_data_out[5] mem_data_out[4] mem_data_out[3] \
    mem_data_out[2] mem_data_out[1] mem_data_out[0] mem_data1[7] mem_data1[6] \
    mem_data1[5] mem_data1[4] mem_data1[3] mem_data1[2] mem_data1[1] \
    mem_data1[0] mem_data2[7] mem_data2[6] mem_data2[5] mem_data2[4] \
    mem_data2[3] mem_data2[2] mem_data2[1] mem_data2[0]}] -to [get_clocks {P_CLK}]

# SPECIAL inbuilt contraints, controlled using app options:  
group_path -name **in2reg_default** -from [all_inputs] -to [all_registers]
group_path -name **reg2out_default** -from [all_registers] -to [all_outputs]
group_path -name **in2out_default** -from [all_inputs] -to [all_outputs]
# MD5_SIGNATURE: 56D87FB3DC802398E4209AF2D34F06A6 
