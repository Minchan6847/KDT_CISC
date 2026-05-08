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


# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 660; \
#   /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 661; \
#   /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 662; \
#   /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p85v.tcl.gz, \
#   line 19; \
#   /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p85v.tcl.gz, \
#   line 21; \
#   /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p78v.tcl.gz, \
#   line 19; \
#   /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p78v.tcl.gz, \
#   line 21; \
#   /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p85v_bc.tcl.gz, \
#   line 19; \
#   /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p85v_bc.tcl.gz, \
#   line 21; \
#   /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p78v_bc.tcl.gz, \
#   line 19; \
#   /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p78v_bc.tcl.gz, \
#   line 21; \
#   /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_1p05v_bc.tcl.gz, \
#   line 19; \
#   /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_1p05v_bc.tcl.gz, \
#   line 21
create_clock -name CLK -period 1.4 -waveform {0 0.7} [get_ports {clk}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 670; \
#   /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 671; \
#   /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p85v.tcl.gz, \
#   line 23; \
#   /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p78v.tcl.gz, \
#   line 23; \
#   /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p85v_bc.tcl.gz, \
#   line 23; \
#   /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p78v_bc.tcl.gz, \
#   line 23; \
#   /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_1p05v_bc.tcl.gz, \
#   line 23
create_generated_clock -name P_CLK -divide_by 1 -combinational -source \
    [get_ports {clk}] [get_pins {clk_gen1/p_clk}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 679; \
#   /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 680; \
#   /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p85v.tcl.gz, \
#   line 25; \
#   /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p78v.tcl.gz, \
#   line 25; \
#   /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p85v_bc.tcl.gz, \
#   line 25; \
#   /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_0p78v_bc.tcl.gz, \
#   line 25; \
#   /tmp/WSCR_user_localhost_localdomain_4033405_69F47AEA/scenario_func_1p05v_bc.tcl.gz, \
#   line 25
create_generated_clock -name N_CLK -divide_by 1 -combinational -invert -source \
    [get_ports {clk}] [get_pins {clk_gen1/n_clk}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 660; \
#   /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 687
group_path -name CLK -weight 5 -critical_range 0.14 -to [get_clocks {CLK}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 670; \
#   /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 689
group_path -name P_CLK -weight 5 -critical_range 0.14 -to [get_clocks {P_CLK}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 679; \
#   /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 688
group_path -name N_CLK -weight 5 -critical_range 0.14 -to [get_clocks {N_CLK}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 704
group_path -name COMBO -from [get_ports {VDD VSS reset clk}] -to [get_ports \
    {mem_data_in[7] mem_data_in[6] mem_data_in[5] mem_data_in[4] mem_data_in[3] \
    mem_data_in[2] mem_data_in[1] mem_data_in[0] mem_data_out[7] \
    mem_data_out[6] mem_data_out[5] mem_data_out[4] mem_data_out[3] \
    mem_data_out[2] mem_data_out[1] mem_data_out[0] mem_data1[7] mem_data1[6] \
    mem_data1[5] mem_data1[4] mem_data1[3] mem_data1[2] mem_data1[1] \
    mem_data1[0] mem_data2[7] mem_data2[6] mem_data2[5] mem_data2[4] \
    mem_data2[3] mem_data2[2] mem_data2[1] mem_data2[0]}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 706
group_path -name INPUTS -from [get_ports {VDD VSS reset clk}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 720
group_path -name OUTPUTS -to [get_ports {mem_data_in[7] mem_data_in[6] \
    mem_data_in[5] mem_data_in[4] mem_data_in[3] mem_data_in[2] mem_data_in[1] \
    mem_data_in[0] mem_data_out[7] mem_data_out[6] mem_data_out[5] \
    mem_data_out[4] mem_data_out[3] mem_data_out[2] mem_data_out[1] \
    mem_data_out[0] mem_data1[7] mem_data1[6] mem_data1[5] mem_data1[4] \
    mem_data1[3] mem_data1[2] mem_data1[1] mem_data1[0] mem_data2[7] \
    mem_data2[6] mem_data2[5] mem_data2[4] mem_data2[3] mem_data2[2] \
    mem_data2[1] mem_data2[0]}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 722
set_false_path -from [get_clocks {P_CLK}] -through [get_ports {reset}] -to \
    [get_clocks {N_CLK}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 724
set_false_path -from [get_clocks {N_CLK}] -through [get_ports {reset}] -to \
    [get_clocks {P_CLK}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 738
set_false_path -from [get_clocks {P_CLK}] -through [get_ports {mem_data_in[7] \
    mem_data_in[6] mem_data_in[5] mem_data_in[4] mem_data_in[3] mem_data_in[2] \
    mem_data_in[1] mem_data_in[0] mem_data_out[7] mem_data_out[6] \
    mem_data_out[5] mem_data_out[4] mem_data_out[3] mem_data_out[2] \
    mem_data_out[1] mem_data_out[0] mem_data1[7] mem_data1[6] mem_data1[5] \
    mem_data1[4] mem_data1[3] mem_data1[2] mem_data1[1] mem_data1[0] \
    mem_data2[7] mem_data2[6] mem_data2[5] mem_data2[4] mem_data2[3] \
    mem_data2[2] mem_data2[1] mem_data2[0]}] -to [get_clocks {N_CLK}]
# /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/cisc_icc2-topo/cisc.MCMM/scenario_func_1p05v.tcl, \
#   line 752
set_false_path -from [get_clocks {N_CLK}] -through [get_ports {mem_data_in[7] \
    mem_data_in[6] mem_data_in[5] mem_data_in[4] mem_data_in[3] mem_data_in[2] \
    mem_data_in[1] mem_data_in[0] mem_data_out[7] mem_data_out[6] \
    mem_data_out[5] mem_data_out[4] mem_data_out[3] mem_data_out[2] \
    mem_data_out[1] mem_data_out[0] mem_data1[7] mem_data1[6] mem_data1[5] \
    mem_data1[4] mem_data1[3] mem_data1[2] mem_data1[1] mem_data1[0] \
    mem_data2[7] mem_data2[6] mem_data2[5] mem_data2[4] mem_data2[3] \
    mem_data2[2] mem_data2[1] mem_data2[0]}] -to [get_clocks {P_CLK}]
# MD5_SIGNATURE: 8BC9E2261DD2C73AB24EAB3178F44B45 
