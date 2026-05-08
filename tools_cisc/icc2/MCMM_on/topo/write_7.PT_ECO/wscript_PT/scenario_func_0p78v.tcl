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


set_clock_latency -source 0.1 [get_clocks {CLK}]
# Set latency for io paths.
# -origin user
set_clock_latency 0 [get_clocks {P_CLK}]
# -origin user
set_clock_latency -min 0.0299153 [get_clocks {N_CLK}]
# -origin user
set_clock_latency -max 0.0333009 [get_clocks {N_CLK}]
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
    saed32rvt_tt0p78v125c.db:saed32rvt_tt0p78v125c [get_ports {clk}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p78v.tcl, \
#   line 38; \
#   /home/user/Desktop/all_lab_student/tools_cisc/icc2/Tcl/5-a.cts_ex_ndr.tcl, \
#   line 187
set_input_delay -clock [get_clocks {P_CLK}] 0.31 [get_ports {reset}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/Tcl/5-a.cts_ex_ndr.tcl, \
#   line 187
set_input_delay -clock [get_clocks {N_CLK}] -add_delay 0.31 [get_ports {reset}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p78v.tcl, \
#   line 44; \
#   /home/user/Desktop/all_lab_student/tools_cisc/icc2/Tcl/5-a.cts_ex_ndr.tcl, \
#   line 187
set_output_delay -clock [get_clocks {P_CLK}] 0.51 [get_ports {mem_data_in[7]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/Tcl/5-a.cts_ex_ndr.tcl, \
#   line 187
set_output_delay -clock [get_clocks {N_CLK}] -add_delay 0.51 [get_ports \
    {mem_data_in[7]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p78v.tcl, \
#   line 51; \
#   /home/user/Desktop/all_lab_student/tools_cisc/icc2/Tcl/5-a.cts_ex_ndr.tcl, \
#   line 187
set_output_delay -clock [get_clocks {P_CLK}] 0.51 [get_ports {mem_data_in[6]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/Tcl/5-a.cts_ex_ndr.tcl, \
#   line 187
set_output_delay -clock [get_clocks {N_CLK}] -add_delay 0.51 [get_ports \
    {mem_data_in[6]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p78v.tcl, \
#   line 58; \
#   /home/user/Desktop/all_lab_student/tools_cisc/icc2/Tcl/5-a.cts_ex_ndr.tcl, \
#   line 187
set_output_delay -clock [get_clocks {P_CLK}] 0.51 [get_ports {mem_data_in[5]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/Tcl/5-a.cts_ex_ndr.tcl, \
#   line 187
set_output_delay -clock [get_clocks {N_CLK}] -add_delay 0.51 [get_ports \
    {mem_data_in[5]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p78v.tcl, \
#   line 65; \
#   /home/user/Desktop/all_lab_student/tools_cisc/icc2/Tcl/5-a.cts_ex_ndr.tcl, \
#   line 187
set_output_delay -clock [get_clocks {P_CLK}] 0.51 [get_ports {mem_data_in[4]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/Tcl/5-a.cts_ex_ndr.tcl, \
#   line 187
set_output_delay -clock [get_clocks {N_CLK}] -add_delay 0.51 [get_ports \
    {mem_data_in[4]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p78v.tcl, \
#   line 72; \
#   /home/user/Desktop/all_lab_student/tools_cisc/icc2/Tcl/5-a.cts_ex_ndr.tcl, \
#   line 187
set_output_delay -clock [get_clocks {P_CLK}] 0.51 [get_ports {mem_data_in[3]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/Tcl/5-a.cts_ex_ndr.tcl, \
#   line 187
set_output_delay -clock [get_clocks {N_CLK}] -add_delay 0.51 [get_ports \
    {mem_data_in[3]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p78v.tcl, \
#   line 79; \
#   /home/user/Desktop/all_lab_student/tools_cisc/icc2/Tcl/5-a.cts_ex_ndr.tcl, \
#   line 187
set_output_delay -clock [get_clocks {P_CLK}] 0.51 [get_ports {mem_data_in[2]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/Tcl/5-a.cts_ex_ndr.tcl, \
#   line 187
set_output_delay -clock [get_clocks {N_CLK}] -add_delay 0.51 [get_ports \
    {mem_data_in[2]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p78v.tcl, \
#   line 86; \
#   /home/user/Desktop/all_lab_student/tools_cisc/icc2/Tcl/5-a.cts_ex_ndr.tcl, \
#   line 187
set_output_delay -clock [get_clocks {P_CLK}] 0.51 [get_ports {mem_data_in[1]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/Tcl/5-a.cts_ex_ndr.tcl, \
#   line 187
set_output_delay -clock [get_clocks {N_CLK}] -add_delay 0.51 [get_ports \
    {mem_data_in[1]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p78v.tcl, \
#   line 93; \
#   /home/user/Desktop/all_lab_student/tools_cisc/icc2/Tcl/5-a.cts_ex_ndr.tcl, \
#   line 187
set_output_delay -clock [get_clocks {P_CLK}] 0.51 [get_ports {mem_data_in[0]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/Tcl/5-a.cts_ex_ndr.tcl, \
#   line 187
set_output_delay -clock [get_clocks {N_CLK}] -add_delay 0.51 [get_ports \
    {mem_data_in[0]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p78v.tcl, \
#   line 100; \
#   /home/user/Desktop/all_lab_student/tools_cisc/icc2/Tcl/5-a.cts_ex_ndr.tcl, \
#   line 187
set_output_delay -clock [get_clocks {P_CLK}] 0.51 [get_ports {mem_data_out[7]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/Tcl/5-a.cts_ex_ndr.tcl, \
#   line 187
set_output_delay -clock [get_clocks {N_CLK}] -add_delay 0.51 [get_ports \
    {mem_data_out[7]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p78v.tcl, \
#   line 107; \
#   /home/user/Desktop/all_lab_student/tools_cisc/icc2/Tcl/5-a.cts_ex_ndr.tcl, \
#   line 187
set_output_delay -clock [get_clocks {P_CLK}] 0.51 [get_ports {mem_data_out[6]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/Tcl/5-a.cts_ex_ndr.tcl, \
#   line 187
set_output_delay -clock [get_clocks {N_CLK}] -add_delay 0.51 [get_ports \
    {mem_data_out[6]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p78v.tcl, \
#   line 114; \
#   /home/user/Desktop/all_lab_student/tools_cisc/icc2/Tcl/5-a.cts_ex_ndr.tcl, \
#   line 187
set_output_delay -clock [get_clocks {P_CLK}] 0.51 [get_ports {mem_data_out[5]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/Tcl/5-a.cts_ex_ndr.tcl, \
#   line 187
set_output_delay -clock [get_clocks {N_CLK}] -add_delay 0.51 [get_ports \
    {mem_data_out[5]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p78v.tcl, \
#   line 121; \
#   /home/user/Desktop/all_lab_student/tools_cisc/icc2/Tcl/5-a.cts_ex_ndr.tcl, \
#   line 187
set_output_delay -clock [get_clocks {P_CLK}] 0.51 [get_ports {mem_data_out[4]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/Tcl/5-a.cts_ex_ndr.tcl, \
#   line 187
set_output_delay -clock [get_clocks {N_CLK}] -add_delay 0.51 [get_ports \
    {mem_data_out[4]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p78v.tcl, \
#   line 128; \
#   /home/user/Desktop/all_lab_student/tools_cisc/icc2/Tcl/5-a.cts_ex_ndr.tcl, \
#   line 187
set_output_delay -clock [get_clocks {P_CLK}] 0.51 [get_ports {mem_data_out[3]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/Tcl/5-a.cts_ex_ndr.tcl, \
#   line 187
set_output_delay -clock [get_clocks {N_CLK}] -add_delay 0.51 [get_ports \
    {mem_data_out[3]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p78v.tcl, \
#   line 135; \
#   /home/user/Desktop/all_lab_student/tools_cisc/icc2/Tcl/5-a.cts_ex_ndr.tcl, \
#   line 187
set_output_delay -clock [get_clocks {P_CLK}] 0.51 [get_ports {mem_data_out[2]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/Tcl/5-a.cts_ex_ndr.tcl, \
#   line 187
set_output_delay -clock [get_clocks {N_CLK}] -add_delay 0.51 [get_ports \
    {mem_data_out[2]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p78v.tcl, \
#   line 142; \
#   /home/user/Desktop/all_lab_student/tools_cisc/icc2/Tcl/5-a.cts_ex_ndr.tcl, \
#   line 187
set_output_delay -clock [get_clocks {P_CLK}] 0.51 [get_ports {mem_data_out[1]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/Tcl/5-a.cts_ex_ndr.tcl, \
#   line 187
set_output_delay -clock [get_clocks {N_CLK}] -add_delay 0.51 [get_ports \
    {mem_data_out[1]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p78v.tcl, \
#   line 149; \
#   /home/user/Desktop/all_lab_student/tools_cisc/icc2/Tcl/5-a.cts_ex_ndr.tcl, \
#   line 187
set_output_delay -clock [get_clocks {P_CLK}] 0.51 [get_ports {mem_data_out[0]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/Tcl/5-a.cts_ex_ndr.tcl, \
#   line 187
set_output_delay -clock [get_clocks {N_CLK}] -add_delay 0.51 [get_ports \
    {mem_data_out[0]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p78v.tcl, \
#   line 156; \
#   /home/user/Desktop/all_lab_student/tools_cisc/icc2/Tcl/5-a.cts_ex_ndr.tcl, \
#   line 187
set_output_delay -clock [get_clocks {P_CLK}] 0.51 [get_ports {mem_data1[7]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/Tcl/5-a.cts_ex_ndr.tcl, \
#   line 187
set_output_delay -clock [get_clocks {N_CLK}] -add_delay 0.51 [get_ports \
    {mem_data1[7]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p78v.tcl, \
#   line 163; \
#   /home/user/Desktop/all_lab_student/tools_cisc/icc2/Tcl/5-a.cts_ex_ndr.tcl, \
#   line 187
set_output_delay -clock [get_clocks {P_CLK}] 0.51 [get_ports {mem_data1[6]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/Tcl/5-a.cts_ex_ndr.tcl, \
#   line 187
set_output_delay -clock [get_clocks {N_CLK}] -add_delay 0.51 [get_ports \
    {mem_data1[6]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p78v.tcl, \
#   line 170; \
#   /home/user/Desktop/all_lab_student/tools_cisc/icc2/Tcl/5-a.cts_ex_ndr.tcl, \
#   line 187
set_output_delay -clock [get_clocks {P_CLK}] 0.51 [get_ports {mem_data1[5]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/Tcl/5-a.cts_ex_ndr.tcl, \
#   line 187
set_output_delay -clock [get_clocks {N_CLK}] -add_delay 0.51 [get_ports \
    {mem_data1[5]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p78v.tcl, \
#   line 177; \
#   /home/user/Desktop/all_lab_student/tools_cisc/icc2/Tcl/5-a.cts_ex_ndr.tcl, \
#   line 187
set_output_delay -clock [get_clocks {P_CLK}] 0.51 [get_ports {mem_data1[4]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/Tcl/5-a.cts_ex_ndr.tcl, \
#   line 187
set_output_delay -clock [get_clocks {N_CLK}] -add_delay 0.51 [get_ports \
    {mem_data1[4]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p78v.tcl, \
#   line 184; \
#   /home/user/Desktop/all_lab_student/tools_cisc/icc2/Tcl/5-a.cts_ex_ndr.tcl, \
#   line 187
set_output_delay -clock [get_clocks {P_CLK}] 0.51 [get_ports {mem_data1[3]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/Tcl/5-a.cts_ex_ndr.tcl, \
#   line 187
set_output_delay -clock [get_clocks {N_CLK}] -add_delay 0.51 [get_ports \
    {mem_data1[3]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p78v.tcl, \
#   line 191; \
#   /home/user/Desktop/all_lab_student/tools_cisc/icc2/Tcl/5-a.cts_ex_ndr.tcl, \
#   line 187
set_output_delay -clock [get_clocks {P_CLK}] 0.51 [get_ports {mem_data1[2]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/Tcl/5-a.cts_ex_ndr.tcl, \
#   line 187
set_output_delay -clock [get_clocks {N_CLK}] -add_delay 0.51 [get_ports \
    {mem_data1[2]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p78v.tcl, \
#   line 198; \
#   /home/user/Desktop/all_lab_student/tools_cisc/icc2/Tcl/5-a.cts_ex_ndr.tcl, \
#   line 187
set_output_delay -clock [get_clocks {P_CLK}] 0.51 [get_ports {mem_data1[1]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/Tcl/5-a.cts_ex_ndr.tcl, \
#   line 187
set_output_delay -clock [get_clocks {N_CLK}] -add_delay 0.51 [get_ports \
    {mem_data1[1]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p78v.tcl, \
#   line 205; \
#   /home/user/Desktop/all_lab_student/tools_cisc/icc2/Tcl/5-a.cts_ex_ndr.tcl, \
#   line 187
set_output_delay -clock [get_clocks {P_CLK}] 0.51 [get_ports {mem_data1[0]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/Tcl/5-a.cts_ex_ndr.tcl, \
#   line 187
set_output_delay -clock [get_clocks {N_CLK}] -add_delay 0.51 [get_ports \
    {mem_data1[0]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p78v.tcl, \
#   line 212; \
#   /home/user/Desktop/all_lab_student/tools_cisc/icc2/Tcl/5-a.cts_ex_ndr.tcl, \
#   line 187
set_output_delay -clock [get_clocks {P_CLK}] 0.51 [get_ports {mem_data2[7]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/Tcl/5-a.cts_ex_ndr.tcl, \
#   line 187
set_output_delay -clock [get_clocks {N_CLK}] -add_delay 0.51 [get_ports \
    {mem_data2[7]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p78v.tcl, \
#   line 219; \
#   /home/user/Desktop/all_lab_student/tools_cisc/icc2/Tcl/5-a.cts_ex_ndr.tcl, \
#   line 187
set_output_delay -clock [get_clocks {P_CLK}] 0.51 [get_ports {mem_data2[6]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/Tcl/5-a.cts_ex_ndr.tcl, \
#   line 187
set_output_delay -clock [get_clocks {N_CLK}] -add_delay 0.51 [get_ports \
    {mem_data2[6]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p78v.tcl, \
#   line 226; \
#   /home/user/Desktop/all_lab_student/tools_cisc/icc2/Tcl/5-a.cts_ex_ndr.tcl, \
#   line 187
set_output_delay -clock [get_clocks {P_CLK}] 0.51 [get_ports {mem_data2[5]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/Tcl/5-a.cts_ex_ndr.tcl, \
#   line 187
set_output_delay -clock [get_clocks {N_CLK}] -add_delay 0.51 [get_ports \
    {mem_data2[5]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p78v.tcl, \
#   line 233; \
#   /home/user/Desktop/all_lab_student/tools_cisc/icc2/Tcl/5-a.cts_ex_ndr.tcl, \
#   line 187
set_output_delay -clock [get_clocks {P_CLK}] 0.51 [get_ports {mem_data2[4]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/Tcl/5-a.cts_ex_ndr.tcl, \
#   line 187
set_output_delay -clock [get_clocks {N_CLK}] -add_delay 0.51 [get_ports \
    {mem_data2[4]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p78v.tcl, \
#   line 240; \
#   /home/user/Desktop/all_lab_student/tools_cisc/icc2/Tcl/5-a.cts_ex_ndr.tcl, \
#   line 187
set_output_delay -clock [get_clocks {P_CLK}] 0.51 [get_ports {mem_data2[3]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/Tcl/5-a.cts_ex_ndr.tcl, \
#   line 187
set_output_delay -clock [get_clocks {N_CLK}] -add_delay 0.51 [get_ports \
    {mem_data2[3]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p78v.tcl, \
#   line 247; \
#   /home/user/Desktop/all_lab_student/tools_cisc/icc2/Tcl/5-a.cts_ex_ndr.tcl, \
#   line 187
set_output_delay -clock [get_clocks {P_CLK}] 0.51 [get_ports {mem_data2[2]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/Tcl/5-a.cts_ex_ndr.tcl, \
#   line 187
set_output_delay -clock [get_clocks {N_CLK}] -add_delay 0.51 [get_ports \
    {mem_data2[2]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p78v.tcl, \
#   line 254; \
#   /home/user/Desktop/all_lab_student/tools_cisc/icc2/Tcl/5-a.cts_ex_ndr.tcl, \
#   line 187
set_output_delay -clock [get_clocks {P_CLK}] 0.51 [get_ports {mem_data2[1]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/Tcl/5-a.cts_ex_ndr.tcl, \
#   line 187
set_output_delay -clock [get_clocks {N_CLK}] -add_delay 0.51 [get_ports \
    {mem_data2[1]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write/wscript_ICC2/scenario_func_0p78v.tcl, \
#   line 261; \
#   /home/user/Desktop/all_lab_student/tools_cisc/icc2/Tcl/5-a.cts_ex_ndr.tcl, \
#   line 187
set_output_delay -clock [get_clocks {P_CLK}] 0.51 [get_ports {mem_data2[0]}]
# /home/user/Desktop/all_lab_student/tools_cisc/icc2/Tcl/5-a.cts_ex_ndr.tcl, \
#   line 187
set_output_delay -clock [get_clocks {N_CLK}] -add_delay 0.51 [get_ports \
    {mem_data2[0]}]
set_max_transition 0.14 [get_clocks {CLK}] -clock_path
set_max_transition 0.14 [get_clocks {P_CLK}] -clock_path
set_max_transition 0.14 [get_clocks {N_CLK}] -clock_path
set_max_capacitance 5 [get_ports {reset}]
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

# MD5_SIGNATURE: 68B7074E1774AB1594079D2462C920A3 
