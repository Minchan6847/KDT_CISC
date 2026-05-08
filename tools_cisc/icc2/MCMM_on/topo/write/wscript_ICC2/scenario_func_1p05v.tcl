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


set_clock_latency -source 0.1 [get_clocks {CLK}]
# -origin user
set_clock_latency 0.15 [get_clocks {CLK}]
# -origin user
set_clock_latency 0.15 [get_clocks {P_CLK}]
# -origin user
set_clock_latency 0.15 [get_clocks {N_CLK}]
# Set latency for io paths.
set_clock_uncertainty -setup 0.04 [get_clocks {CLK}]
set_clock_uncertainty -hold 0.02 [get_clocks {CLK}]
set_clock_uncertainty -setup 0.04 [get_clocks {P_CLK}]
set_clock_uncertainty -hold 0.02 [get_clocks {P_CLK}]
set_clock_uncertainty -setup 0.04 [get_clocks {N_CLK}]
set_clock_uncertainty -hold 0.02 [get_clocks {N_CLK}]
set_clock_transition 0.14 [get_clocks {CLK}]
set_clock_transition 0.14 [get_clocks {P_CLK}]
set_clock_transition 0.14 [get_clocks {N_CLK}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 753
set_input_delay -clock [get_clocks {P_CLK}] 0.3 [get_ports {reset}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 755
set_input_delay -clock [get_clocks {N_CLK}] -add_delay 0.3 [get_ports {reset}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 757
set_output_delay -clock [get_clocks {P_CLK}] 0.5 [get_ports {mem_data_in[7]}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 760
set_output_delay -clock [get_clocks {N_CLK}] -add_delay 0.5 [get_ports \
    {mem_data_in[7]}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 763
set_output_delay -clock [get_clocks {P_CLK}] 0.5 [get_ports {mem_data_in[6]}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 766
set_output_delay -clock [get_clocks {N_CLK}] -add_delay 0.5 [get_ports \
    {mem_data_in[6]}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 769
set_output_delay -clock [get_clocks {P_CLK}] 0.5 [get_ports {mem_data_in[5]}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 772
set_output_delay -clock [get_clocks {N_CLK}] -add_delay 0.5 [get_ports \
    {mem_data_in[5]}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 775
set_output_delay -clock [get_clocks {P_CLK}] 0.5 [get_ports {mem_data_in[4]}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 778
set_output_delay -clock [get_clocks {N_CLK}] -add_delay 0.5 [get_ports \
    {mem_data_in[4]}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 781
set_output_delay -clock [get_clocks {P_CLK}] 0.5 [get_ports {mem_data_in[3]}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 784
set_output_delay -clock [get_clocks {N_CLK}] -add_delay 0.5 [get_ports \
    {mem_data_in[3]}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 787
set_output_delay -clock [get_clocks {P_CLK}] 0.5 [get_ports {mem_data_in[2]}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 790
set_output_delay -clock [get_clocks {N_CLK}] -add_delay 0.5 [get_ports \
    {mem_data_in[2]}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 793
set_output_delay -clock [get_clocks {P_CLK}] 0.5 [get_ports {mem_data_in[1]}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 796
set_output_delay -clock [get_clocks {N_CLK}] -add_delay 0.5 [get_ports \
    {mem_data_in[1]}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 799
set_output_delay -clock [get_clocks {P_CLK}] 0.5 [get_ports {mem_data_in[0]}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 802
set_output_delay -clock [get_clocks {N_CLK}] -add_delay 0.5 [get_ports \
    {mem_data_in[0]}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 805
set_output_delay -clock [get_clocks {P_CLK}] 0.5 [get_ports {mem_data_out[7]}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 808
set_output_delay -clock [get_clocks {N_CLK}] -add_delay 0.5 [get_ports \
    {mem_data_out[7]}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 811
set_output_delay -clock [get_clocks {P_CLK}] 0.5 [get_ports {mem_data_out[6]}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 814
set_output_delay -clock [get_clocks {N_CLK}] -add_delay 0.5 [get_ports \
    {mem_data_out[6]}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 817
set_output_delay -clock [get_clocks {P_CLK}] 0.5 [get_ports {mem_data_out[5]}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 820
set_output_delay -clock [get_clocks {N_CLK}] -add_delay 0.5 [get_ports \
    {mem_data_out[5]}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 823
set_output_delay -clock [get_clocks {P_CLK}] 0.5 [get_ports {mem_data_out[4]}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 826
set_output_delay -clock [get_clocks {N_CLK}] -add_delay 0.5 [get_ports \
    {mem_data_out[4]}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 829
set_output_delay -clock [get_clocks {P_CLK}] 0.5 [get_ports {mem_data_out[3]}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 832
set_output_delay -clock [get_clocks {N_CLK}] -add_delay 0.5 [get_ports \
    {mem_data_out[3]}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 835
set_output_delay -clock [get_clocks {P_CLK}] 0.5 [get_ports {mem_data_out[2]}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 838
set_output_delay -clock [get_clocks {N_CLK}] -add_delay 0.5 [get_ports \
    {mem_data_out[2]}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 841
set_output_delay -clock [get_clocks {P_CLK}] 0.5 [get_ports {mem_data_out[1]}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 844
set_output_delay -clock [get_clocks {N_CLK}] -add_delay 0.5 [get_ports \
    {mem_data_out[1]}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 847
set_output_delay -clock [get_clocks {P_CLK}] 0.5 [get_ports {mem_data_out[0]}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 850
set_output_delay -clock [get_clocks {N_CLK}] -add_delay 0.5 [get_ports \
    {mem_data_out[0]}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 853
set_output_delay -clock [get_clocks {P_CLK}] 0.5 [get_ports {mem_data1[7]}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 855
set_output_delay -clock [get_clocks {N_CLK}] -add_delay 0.5 [get_ports \
    {mem_data1[7]}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 858
set_output_delay -clock [get_clocks {P_CLK}] 0.5 [get_ports {mem_data1[6]}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 860
set_output_delay -clock [get_clocks {N_CLK}] -add_delay 0.5 [get_ports \
    {mem_data1[6]}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 863
set_output_delay -clock [get_clocks {P_CLK}] 0.5 [get_ports {mem_data1[5]}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 865
set_output_delay -clock [get_clocks {N_CLK}] -add_delay 0.5 [get_ports \
    {mem_data1[5]}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 868
set_output_delay -clock [get_clocks {P_CLK}] 0.5 [get_ports {mem_data1[4]}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 870
set_output_delay -clock [get_clocks {N_CLK}] -add_delay 0.5 [get_ports \
    {mem_data1[4]}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 873
set_output_delay -clock [get_clocks {P_CLK}] 0.5 [get_ports {mem_data1[3]}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 875
set_output_delay -clock [get_clocks {N_CLK}] -add_delay 0.5 [get_ports \
    {mem_data1[3]}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 878
set_output_delay -clock [get_clocks {P_CLK}] 0.5 [get_ports {mem_data1[2]}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 880
set_output_delay -clock [get_clocks {N_CLK}] -add_delay 0.5 [get_ports \
    {mem_data1[2]}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 883
set_output_delay -clock [get_clocks {P_CLK}] 0.5 [get_ports {mem_data1[1]}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 885
set_output_delay -clock [get_clocks {N_CLK}] -add_delay 0.5 [get_ports \
    {mem_data1[1]}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 888
set_output_delay -clock [get_clocks {P_CLK}] 0.5 [get_ports {mem_data1[0]}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 890
set_output_delay -clock [get_clocks {N_CLK}] -add_delay 0.5 [get_ports \
    {mem_data1[0]}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 893
set_output_delay -clock [get_clocks {P_CLK}] 0.5 [get_ports {mem_data2[7]}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 895
set_output_delay -clock [get_clocks {N_CLK}] -add_delay 0.5 [get_ports \
    {mem_data2[7]}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 898
set_output_delay -clock [get_clocks {P_CLK}] 0.5 [get_ports {mem_data2[6]}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 900
set_output_delay -clock [get_clocks {N_CLK}] -add_delay 0.5 [get_ports \
    {mem_data2[6]}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 903
set_output_delay -clock [get_clocks {P_CLK}] 0.5 [get_ports {mem_data2[5]}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 905
set_output_delay -clock [get_clocks {N_CLK}] -add_delay 0.5 [get_ports \
    {mem_data2[5]}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 908
set_output_delay -clock [get_clocks {P_CLK}] 0.5 [get_ports {mem_data2[4]}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 910
set_output_delay -clock [get_clocks {N_CLK}] -add_delay 0.5 [get_ports \
    {mem_data2[4]}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 913
set_output_delay -clock [get_clocks {P_CLK}] 0.5 [get_ports {mem_data2[3]}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 915
set_output_delay -clock [get_clocks {N_CLK}] -add_delay 0.5 [get_ports \
    {mem_data2[3]}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 918
set_output_delay -clock [get_clocks {P_CLK}] 0.5 [get_ports {mem_data2[2]}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 920
set_output_delay -clock [get_clocks {N_CLK}] -add_delay 0.5 [get_ports \
    {mem_data2[2]}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 923
set_output_delay -clock [get_clocks {P_CLK}] 0.5 [get_ports {mem_data2[1]}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 925
set_output_delay -clock [get_clocks {N_CLK}] -add_delay 0.5 [get_ports \
    {mem_data2[1]}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 928
set_output_delay -clock [get_clocks {P_CLK}] 0.5 [get_ports {mem_data2[0]}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 930
set_output_delay -clock [get_clocks {N_CLK}] -add_delay 0.5 [get_ports \
    {mem_data2[0]}]
set_max_capacitance 5 [get_ports {reset}]

# MD5_SIGNATURE: 7418BB5690EE33E79C6537F0BF19514F 
