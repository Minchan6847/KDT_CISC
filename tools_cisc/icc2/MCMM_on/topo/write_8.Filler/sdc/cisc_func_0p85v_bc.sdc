################################################################################
#
# Design name:  cisc
#
# Created by icc2 write_sdc on Fri May  1 19:10:24 2026
#
################################################################################

set sdc_version 2.0
set_units -time ns -resistance MOhm -capacitance fF -voltage V -current uA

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


# Mode: func
# Corner: 0p85v_bc
# Scenario: func_0p85v_bc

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
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/corner_0p85v_bc.tcl, \
#   line 54
set_operating_conditions -library saed32rvt_tt0p85v125c -analysis_type \
    on_chip_variation tt0p85v125c
# Warning: Libcell power domain derates are skipped!

set_clock_latency -source 0.1 [get_clocks {CLK}]
# Set latency for io paths.
# -origin useful_skew
set_clock_latency 0.0423256 [get_clocks {P_CLK}]
# -origin useful_skew
set_clock_latency -min 0.0677427 [get_clocks {N_CLK}]
# -origin useful_skew
set_clock_latency -max 0.0705274 [get_clocks {N_CLK}]
# Set propagated on clock sources to avoid removing latency for IO paths.
set_propagated_clock  [get_pins {clk_gen1/n_clk}]
set_propagated_clock  [get_pins {clk_gen1/p_clk}]
set_clock_uncertainty -setup 0.03 [get_clocks {CLK}]
set_clock_uncertainty -hold 0.02 [get_clocks {CLK}]
set_clock_uncertainty -setup 0.03 [get_clocks {P_CLK}]
set_clock_uncertainty -hold 0.02 [get_clocks {P_CLK}]
set_clock_uncertainty -setup 0.03 [get_clocks {N_CLK}]
set_clock_uncertainty -hold 0.02 [get_clocks {N_CLK}]
set_clock_transition 0.14 [get_clocks {CLK}]
set_clock_transition 0.14 [get_clocks {P_CLK}]
set_clock_transition 0.14 [get_clocks {N_CLK}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/Tcl/5-a.cts_ex_ndr.tcl, \
#   line 125
set_driving_cell -lib_cell NBUFFX16_RVT -library \
    saed32rvt_tt0p85v125c.db:saed32rvt_tt0p85v125c [get_ports {clk}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p85v_bc.tcl, \
#   line 38
set_input_delay -clock [get_clocks {P_CLK}] 0.02 [get_ports {reset}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p85v_bc.tcl, \
#   line 41
set_input_delay -clock [get_clocks {N_CLK}] -add_delay 0.02 [get_ports {reset}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p85v_bc.tcl, \
#   line 44
set_output_delay -clock [get_clocks {P_CLK}] -0.02 [get_ports {mem_data_in[7]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p85v_bc.tcl, \
#   line 48
set_output_delay -clock [get_clocks {N_CLK}] -add_delay -0.02 [get_ports \
    {mem_data_in[7]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p85v_bc.tcl, \
#   line 51
set_output_delay -clock [get_clocks {P_CLK}] -0.02 [get_ports {mem_data_in[6]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p85v_bc.tcl, \
#   line 55
set_output_delay -clock [get_clocks {N_CLK}] -add_delay -0.02 [get_ports \
    {mem_data_in[6]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p85v_bc.tcl, \
#   line 58
set_output_delay -clock [get_clocks {P_CLK}] -0.02 [get_ports {mem_data_in[5]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p85v_bc.tcl, \
#   line 62
set_output_delay -clock [get_clocks {N_CLK}] -add_delay -0.02 [get_ports \
    {mem_data_in[5]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p85v_bc.tcl, \
#   line 65
set_output_delay -clock [get_clocks {P_CLK}] -0.02 [get_ports {mem_data_in[4]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p85v_bc.tcl, \
#   line 69
set_output_delay -clock [get_clocks {N_CLK}] -add_delay -0.02 [get_ports \
    {mem_data_in[4]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p85v_bc.tcl, \
#   line 72
set_output_delay -clock [get_clocks {P_CLK}] -0.02 [get_ports {mem_data_in[3]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p85v_bc.tcl, \
#   line 76
set_output_delay -clock [get_clocks {N_CLK}] -add_delay -0.02 [get_ports \
    {mem_data_in[3]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p85v_bc.tcl, \
#   line 79
set_output_delay -clock [get_clocks {P_CLK}] -0.02 [get_ports {mem_data_in[2]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p85v_bc.tcl, \
#   line 83
set_output_delay -clock [get_clocks {N_CLK}] -add_delay -0.02 [get_ports \
    {mem_data_in[2]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p85v_bc.tcl, \
#   line 86
set_output_delay -clock [get_clocks {P_CLK}] -0.02 [get_ports {mem_data_in[1]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p85v_bc.tcl, \
#   line 90
set_output_delay -clock [get_clocks {N_CLK}] -add_delay -0.02 [get_ports \
    {mem_data_in[1]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p85v_bc.tcl, \
#   line 93
set_output_delay -clock [get_clocks {P_CLK}] -0.02 [get_ports {mem_data_in[0]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p85v_bc.tcl, \
#   line 97
set_output_delay -clock [get_clocks {N_CLK}] -add_delay -0.02 [get_ports \
    {mem_data_in[0]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p85v_bc.tcl, \
#   line 100
set_output_delay -clock [get_clocks {P_CLK}] -0.02 [get_ports {mem_data_out[7]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p85v_bc.tcl, \
#   line 104
set_output_delay -clock [get_clocks {N_CLK}] -add_delay -0.02 [get_ports \
    {mem_data_out[7]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p85v_bc.tcl, \
#   line 107
set_output_delay -clock [get_clocks {P_CLK}] -0.02 [get_ports {mem_data_out[6]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p85v_bc.tcl, \
#   line 111
set_output_delay -clock [get_clocks {N_CLK}] -add_delay -0.02 [get_ports \
    {mem_data_out[6]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p85v_bc.tcl, \
#   line 114
set_output_delay -clock [get_clocks {P_CLK}] -0.02 [get_ports {mem_data_out[5]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p85v_bc.tcl, \
#   line 118
set_output_delay -clock [get_clocks {N_CLK}] -add_delay -0.02 [get_ports \
    {mem_data_out[5]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p85v_bc.tcl, \
#   line 121
set_output_delay -clock [get_clocks {P_CLK}] -0.02 [get_ports {mem_data_out[4]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p85v_bc.tcl, \
#   line 125
set_output_delay -clock [get_clocks {N_CLK}] -add_delay -0.02 [get_ports \
    {mem_data_out[4]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p85v_bc.tcl, \
#   line 128
set_output_delay -clock [get_clocks {P_CLK}] -0.02 [get_ports {mem_data_out[3]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p85v_bc.tcl, \
#   line 132
set_output_delay -clock [get_clocks {N_CLK}] -add_delay -0.02 [get_ports \
    {mem_data_out[3]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p85v_bc.tcl, \
#   line 135
set_output_delay -clock [get_clocks {P_CLK}] -0.02 [get_ports {mem_data_out[2]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p85v_bc.tcl, \
#   line 139
set_output_delay -clock [get_clocks {N_CLK}] -add_delay -0.02 [get_ports \
    {mem_data_out[2]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p85v_bc.tcl, \
#   line 142
set_output_delay -clock [get_clocks {P_CLK}] -0.02 [get_ports {mem_data_out[1]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p85v_bc.tcl, \
#   line 146
set_output_delay -clock [get_clocks {N_CLK}] -add_delay -0.02 [get_ports \
    {mem_data_out[1]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p85v_bc.tcl, \
#   line 149
set_output_delay -clock [get_clocks {P_CLK}] -0.02 [get_ports {mem_data_out[0]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p85v_bc.tcl, \
#   line 153
set_output_delay -clock [get_clocks {N_CLK}] -add_delay -0.02 [get_ports \
    {mem_data_out[0]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p85v_bc.tcl, \
#   line 156
set_output_delay -clock [get_clocks {P_CLK}] -0.02 [get_ports {mem_data1[7]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p85v_bc.tcl, \
#   line 160
set_output_delay -clock [get_clocks {N_CLK}] -add_delay -0.02 [get_ports \
    {mem_data1[7]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p85v_bc.tcl, \
#   line 163
set_output_delay -clock [get_clocks {P_CLK}] -0.02 [get_ports {mem_data1[6]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p85v_bc.tcl, \
#   line 167
set_output_delay -clock [get_clocks {N_CLK}] -add_delay -0.02 [get_ports \
    {mem_data1[6]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p85v_bc.tcl, \
#   line 170
set_output_delay -clock [get_clocks {P_CLK}] -0.02 [get_ports {mem_data1[5]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p85v_bc.tcl, \
#   line 174
set_output_delay -clock [get_clocks {N_CLK}] -add_delay -0.02 [get_ports \
    {mem_data1[5]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p85v_bc.tcl, \
#   line 177
set_output_delay -clock [get_clocks {P_CLK}] -0.02 [get_ports {mem_data1[4]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p85v_bc.tcl, \
#   line 181
set_output_delay -clock [get_clocks {N_CLK}] -add_delay -0.02 [get_ports \
    {mem_data1[4]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p85v_bc.tcl, \
#   line 184
set_output_delay -clock [get_clocks {P_CLK}] -0.02 [get_ports {mem_data1[3]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p85v_bc.tcl, \
#   line 188
set_output_delay -clock [get_clocks {N_CLK}] -add_delay -0.02 [get_ports \
    {mem_data1[3]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p85v_bc.tcl, \
#   line 191
set_output_delay -clock [get_clocks {P_CLK}] -0.02 [get_ports {mem_data1[2]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p85v_bc.tcl, \
#   line 195
set_output_delay -clock [get_clocks {N_CLK}] -add_delay -0.02 [get_ports \
    {mem_data1[2]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p85v_bc.tcl, \
#   line 198
set_output_delay -clock [get_clocks {P_CLK}] -0.02 [get_ports {mem_data1[1]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p85v_bc.tcl, \
#   line 202
set_output_delay -clock [get_clocks {N_CLK}] -add_delay -0.02 [get_ports \
    {mem_data1[1]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p85v_bc.tcl, \
#   line 205
set_output_delay -clock [get_clocks {P_CLK}] -0.02 [get_ports {mem_data1[0]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p85v_bc.tcl, \
#   line 209
set_output_delay -clock [get_clocks {N_CLK}] -add_delay -0.02 [get_ports \
    {mem_data1[0]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p85v_bc.tcl, \
#   line 212
set_output_delay -clock [get_clocks {P_CLK}] -0.02 [get_ports {mem_data2[7]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p85v_bc.tcl, \
#   line 216
set_output_delay -clock [get_clocks {N_CLK}] -add_delay -0.02 [get_ports \
    {mem_data2[7]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p85v_bc.tcl, \
#   line 219
set_output_delay -clock [get_clocks {P_CLK}] -0.02 [get_ports {mem_data2[6]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p85v_bc.tcl, \
#   line 223
set_output_delay -clock [get_clocks {N_CLK}] -add_delay -0.02 [get_ports \
    {mem_data2[6]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p85v_bc.tcl, \
#   line 226
set_output_delay -clock [get_clocks {P_CLK}] -0.02 [get_ports {mem_data2[5]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p85v_bc.tcl, \
#   line 230
set_output_delay -clock [get_clocks {N_CLK}] -add_delay -0.02 [get_ports \
    {mem_data2[5]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p85v_bc.tcl, \
#   line 233
set_output_delay -clock [get_clocks {P_CLK}] -0.02 [get_ports {mem_data2[4]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p85v_bc.tcl, \
#   line 237
set_output_delay -clock [get_clocks {N_CLK}] -add_delay -0.02 [get_ports \
    {mem_data2[4]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p85v_bc.tcl, \
#   line 240
set_output_delay -clock [get_clocks {P_CLK}] -0.02 [get_ports {mem_data2[3]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p85v_bc.tcl, \
#   line 244
set_output_delay -clock [get_clocks {N_CLK}] -add_delay -0.02 [get_ports \
    {mem_data2[3]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p85v_bc.tcl, \
#   line 247
set_output_delay -clock [get_clocks {P_CLK}] -0.02 [get_ports {mem_data2[2]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p85v_bc.tcl, \
#   line 251
set_output_delay -clock [get_clocks {N_CLK}] -add_delay -0.02 [get_ports \
    {mem_data2[2]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p85v_bc.tcl, \
#   line 254
set_output_delay -clock [get_clocks {P_CLK}] -0.02 [get_ports {mem_data2[1]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p85v_bc.tcl, \
#   line 258
set_output_delay -clock [get_clocks {N_CLK}] -add_delay -0.02 [get_ports \
    {mem_data2[1]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p85v_bc.tcl, \
#   line 261
set_output_delay -clock [get_clocks {P_CLK}] -0.02 [get_ports {mem_data2[0]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p85v_bc.tcl, \
#   line 265
set_output_delay -clock [get_clocks {N_CLK}] -add_delay -0.02 [get_ports \
    {mem_data2[0]}]
set_max_transition 0.14 [get_clocks {CLK}] -clock_path
set_max_transition 0.14 [get_clocks {P_CLK}] -clock_path
set_max_transition 0.14 [get_clocks {N_CLK}] -clock_path
set_max_capacitance 5 [get_ports {reset}]
