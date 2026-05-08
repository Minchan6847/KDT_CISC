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
# /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p78v_bc.tcl.gz, \
#   line 36
set_input_delay -clock [get_clocks {P_CLK}] 0.02 [get_ports {reset}]
# /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p78v_bc.tcl.gz, \
#   line 37
set_input_delay -clock [get_clocks {N_CLK}] -add_delay 0.02 [get_ports {reset}]
# /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p78v_bc.tcl.gz, \
#   line 38
set_output_delay -clock [get_clocks {P_CLK}] -0.02 [get_ports {mem_data_in[7]}]
# /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p78v_bc.tcl.gz, \
#   line 39
set_output_delay -clock [get_clocks {N_CLK}] -add_delay -0.02 [get_ports \
    {mem_data_in[7]}]
# /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p78v_bc.tcl.gz, \
#   line 40
set_output_delay -clock [get_clocks {P_CLK}] -0.02 [get_ports {mem_data_in[6]}]
# /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p78v_bc.tcl.gz, \
#   line 41
set_output_delay -clock [get_clocks {N_CLK}] -add_delay -0.02 [get_ports \
    {mem_data_in[6]}]
# /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p78v_bc.tcl.gz, \
#   line 42
set_output_delay -clock [get_clocks {P_CLK}] -0.02 [get_ports {mem_data_in[5]}]
# /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p78v_bc.tcl.gz, \
#   line 43
set_output_delay -clock [get_clocks {N_CLK}] -add_delay -0.02 [get_ports \
    {mem_data_in[5]}]
# /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p78v_bc.tcl.gz, \
#   line 44
set_output_delay -clock [get_clocks {P_CLK}] -0.02 [get_ports {mem_data_in[4]}]
# /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p78v_bc.tcl.gz, \
#   line 45
set_output_delay -clock [get_clocks {N_CLK}] -add_delay -0.02 [get_ports \
    {mem_data_in[4]}]
# /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p78v_bc.tcl.gz, \
#   line 46
set_output_delay -clock [get_clocks {P_CLK}] -0.02 [get_ports {mem_data_in[3]}]
# /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p78v_bc.tcl.gz, \
#   line 47
set_output_delay -clock [get_clocks {N_CLK}] -add_delay -0.02 [get_ports \
    {mem_data_in[3]}]
# /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p78v_bc.tcl.gz, \
#   line 48
set_output_delay -clock [get_clocks {P_CLK}] -0.02 [get_ports {mem_data_in[2]}]
# /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p78v_bc.tcl.gz, \
#   line 49
set_output_delay -clock [get_clocks {N_CLK}] -add_delay -0.02 [get_ports \
    {mem_data_in[2]}]
# /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p78v_bc.tcl.gz, \
#   line 50
set_output_delay -clock [get_clocks {P_CLK}] -0.02 [get_ports {mem_data_in[1]}]
# /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p78v_bc.tcl.gz, \
#   line 51
set_output_delay -clock [get_clocks {N_CLK}] -add_delay -0.02 [get_ports \
    {mem_data_in[1]}]
# /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p78v_bc.tcl.gz, \
#   line 52
set_output_delay -clock [get_clocks {P_CLK}] -0.02 [get_ports {mem_data_in[0]}]
# /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p78v_bc.tcl.gz, \
#   line 53
set_output_delay -clock [get_clocks {N_CLK}] -add_delay -0.02 [get_ports \
    {mem_data_in[0]}]
# /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p78v_bc.tcl.gz, \
#   line 54
set_output_delay -clock [get_clocks {P_CLK}] -0.02 [get_ports {mem_data_out[7]}]
# /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p78v_bc.tcl.gz, \
#   line 55
set_output_delay -clock [get_clocks {N_CLK}] -add_delay -0.02 [get_ports \
    {mem_data_out[7]}]
# /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p78v_bc.tcl.gz, \
#   line 56
set_output_delay -clock [get_clocks {P_CLK}] -0.02 [get_ports {mem_data_out[6]}]
# /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p78v_bc.tcl.gz, \
#   line 57
set_output_delay -clock [get_clocks {N_CLK}] -add_delay -0.02 [get_ports \
    {mem_data_out[6]}]
# /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p78v_bc.tcl.gz, \
#   line 58
set_output_delay -clock [get_clocks {P_CLK}] -0.02 [get_ports {mem_data_out[5]}]
# /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p78v_bc.tcl.gz, \
#   line 59
set_output_delay -clock [get_clocks {N_CLK}] -add_delay -0.02 [get_ports \
    {mem_data_out[5]}]
# /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p78v_bc.tcl.gz, \
#   line 60
set_output_delay -clock [get_clocks {P_CLK}] -0.02 [get_ports {mem_data_out[4]}]
# /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p78v_bc.tcl.gz, \
#   line 61
set_output_delay -clock [get_clocks {N_CLK}] -add_delay -0.02 [get_ports \
    {mem_data_out[4]}]
# /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p78v_bc.tcl.gz, \
#   line 62
set_output_delay -clock [get_clocks {P_CLK}] -0.02 [get_ports {mem_data_out[3]}]
# /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p78v_bc.tcl.gz, \
#   line 63
set_output_delay -clock [get_clocks {N_CLK}] -add_delay -0.02 [get_ports \
    {mem_data_out[3]}]
# /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p78v_bc.tcl.gz, \
#   line 64
set_output_delay -clock [get_clocks {P_CLK}] -0.02 [get_ports {mem_data_out[2]}]
# /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p78v_bc.tcl.gz, \
#   line 65
set_output_delay -clock [get_clocks {N_CLK}] -add_delay -0.02 [get_ports \
    {mem_data_out[2]}]
# /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p78v_bc.tcl.gz, \
#   line 66
set_output_delay -clock [get_clocks {P_CLK}] -0.02 [get_ports {mem_data_out[1]}]
# /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p78v_bc.tcl.gz, \
#   line 67
set_output_delay -clock [get_clocks {N_CLK}] -add_delay -0.02 [get_ports \
    {mem_data_out[1]}]
# /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p78v_bc.tcl.gz, \
#   line 68
set_output_delay -clock [get_clocks {P_CLK}] -0.02 [get_ports {mem_data_out[0]}]
# /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p78v_bc.tcl.gz, \
#   line 69
set_output_delay -clock [get_clocks {N_CLK}] -add_delay -0.02 [get_ports \
    {mem_data_out[0]}]
# /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p78v_bc.tcl.gz, \
#   line 70
set_output_delay -clock [get_clocks {P_CLK}] -0.02 [get_ports {mem_data1[7]}]
# /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p78v_bc.tcl.gz, \
#   line 71
set_output_delay -clock [get_clocks {N_CLK}] -add_delay -0.02 [get_ports \
    {mem_data1[7]}]
# /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p78v_bc.tcl.gz, \
#   line 72
set_output_delay -clock [get_clocks {P_CLK}] -0.02 [get_ports {mem_data1[6]}]
# /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p78v_bc.tcl.gz, \
#   line 73
set_output_delay -clock [get_clocks {N_CLK}] -add_delay -0.02 [get_ports \
    {mem_data1[6]}]
# /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p78v_bc.tcl.gz, \
#   line 74
set_output_delay -clock [get_clocks {P_CLK}] -0.02 [get_ports {mem_data1[5]}]
# /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p78v_bc.tcl.gz, \
#   line 75
set_output_delay -clock [get_clocks {N_CLK}] -add_delay -0.02 [get_ports \
    {mem_data1[5]}]
# /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p78v_bc.tcl.gz, \
#   line 76
set_output_delay -clock [get_clocks {P_CLK}] -0.02 [get_ports {mem_data1[4]}]
# /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p78v_bc.tcl.gz, \
#   line 77
set_output_delay -clock [get_clocks {N_CLK}] -add_delay -0.02 [get_ports \
    {mem_data1[4]}]
# /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p78v_bc.tcl.gz, \
#   line 78
set_output_delay -clock [get_clocks {P_CLK}] -0.02 [get_ports {mem_data1[3]}]
# /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p78v_bc.tcl.gz, \
#   line 79
set_output_delay -clock [get_clocks {N_CLK}] -add_delay -0.02 [get_ports \
    {mem_data1[3]}]
# /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p78v_bc.tcl.gz, \
#   line 80
set_output_delay -clock [get_clocks {P_CLK}] -0.02 [get_ports {mem_data1[2]}]
# /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p78v_bc.tcl.gz, \
#   line 81
set_output_delay -clock [get_clocks {N_CLK}] -add_delay -0.02 [get_ports \
    {mem_data1[2]}]
# /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p78v_bc.tcl.gz, \
#   line 82
set_output_delay -clock [get_clocks {P_CLK}] -0.02 [get_ports {mem_data1[1]}]
# /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p78v_bc.tcl.gz, \
#   line 83
set_output_delay -clock [get_clocks {N_CLK}] -add_delay -0.02 [get_ports \
    {mem_data1[1]}]
# /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p78v_bc.tcl.gz, \
#   line 84
set_output_delay -clock [get_clocks {P_CLK}] -0.02 [get_ports {mem_data1[0]}]
# /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p78v_bc.tcl.gz, \
#   line 85
set_output_delay -clock [get_clocks {N_CLK}] -add_delay -0.02 [get_ports \
    {mem_data1[0]}]
# /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p78v_bc.tcl.gz, \
#   line 86
set_output_delay -clock [get_clocks {P_CLK}] -0.02 [get_ports {mem_data2[7]}]
# /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p78v_bc.tcl.gz, \
#   line 87
set_output_delay -clock [get_clocks {N_CLK}] -add_delay -0.02 [get_ports \
    {mem_data2[7]}]
# /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p78v_bc.tcl.gz, \
#   line 88
set_output_delay -clock [get_clocks {P_CLK}] -0.02 [get_ports {mem_data2[6]}]
# /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p78v_bc.tcl.gz, \
#   line 89
set_output_delay -clock [get_clocks {N_CLK}] -add_delay -0.02 [get_ports \
    {mem_data2[6]}]
# /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p78v_bc.tcl.gz, \
#   line 90
set_output_delay -clock [get_clocks {P_CLK}] -0.02 [get_ports {mem_data2[5]}]
# /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p78v_bc.tcl.gz, \
#   line 91
set_output_delay -clock [get_clocks {N_CLK}] -add_delay -0.02 [get_ports \
    {mem_data2[5]}]
# /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p78v_bc.tcl.gz, \
#   line 92
set_output_delay -clock [get_clocks {P_CLK}] -0.02 [get_ports {mem_data2[4]}]
# /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p78v_bc.tcl.gz, \
#   line 93
set_output_delay -clock [get_clocks {N_CLK}] -add_delay -0.02 [get_ports \
    {mem_data2[4]}]
# /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p78v_bc.tcl.gz, \
#   line 94
set_output_delay -clock [get_clocks {P_CLK}] -0.02 [get_ports {mem_data2[3]}]
# /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p78v_bc.tcl.gz, \
#   line 95
set_output_delay -clock [get_clocks {N_CLK}] -add_delay -0.02 [get_ports \
    {mem_data2[3]}]
# /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p78v_bc.tcl.gz, \
#   line 96
set_output_delay -clock [get_clocks {P_CLK}] -0.02 [get_ports {mem_data2[2]}]
# /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p78v_bc.tcl.gz, \
#   line 97
set_output_delay -clock [get_clocks {N_CLK}] -add_delay -0.02 [get_ports \
    {mem_data2[2]}]
# /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p78v_bc.tcl.gz, \
#   line 98
set_output_delay -clock [get_clocks {P_CLK}] -0.02 [get_ports {mem_data2[1]}]
# /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p78v_bc.tcl.gz, \
#   line 99
set_output_delay -clock [get_clocks {N_CLK}] -add_delay -0.02 [get_ports \
    {mem_data2[1]}]
# /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p78v_bc.tcl.gz, \
#   line 100
set_output_delay -clock [get_clocks {P_CLK}] -0.02 [get_ports {mem_data2[0]}]
# /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p78v_bc.tcl.gz, \
#   line 101
set_output_delay -clock [get_clocks {N_CLK}] -add_delay -0.02 [get_ports \
    {mem_data2[0]}]
set_max_capacitance 5 [get_ports {reset}]

# MD5_SIGNATURE: 9C367B29FBF3388B55C1074DBB275AA2 
