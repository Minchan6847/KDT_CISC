if { [namespace current] != {::69F47A6D} } { error {This script [file tail [info script]] should not be sourced directly}; }
###################################################################

# Created by write_script -format dctcl for scenario [func_0p78v] on Fri May   \
1 19:03:25 2026

###################################################################

# Set the current_design #
current_design cisc


set_tlu_plus_files -max_tluplus                                                \
/home/user/Desktop/all_lab_student/tech/star_rcxt/saed32nm_1p9m_Cmax.tluplus   \
-min_tluplus                                                                   \
/home/user/Desktop/all_lab_student/tech/star_rcxt/saed32nm_1p9m_Cmin.tluplus   \
-tech2itf_map                                                                  \
/home/user/Desktop/all_lab_student/tech/star_rcxt/saed32nm_tf_itf_tluplus.map 
set_operating_conditions tt0p78v125c -library saed32rvt_tt0p78v125c
set_max_fanout 40 [current_design]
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
set_max_capacitance 5 [get_ports reset]
set_switching_activity -period 1 -toggle_rate 0 -static_probability 0.5        \
[get_ports VDD]
set_switching_activity -period 1 -toggle_rate 0 -static_probability 0.5        \
[get_ports VSS]
set_switching_activity -period 1 -toggle_rate 0 -static_probability 0          \
[get_ports reset]
set_switching_activity -period 1 -toggle_rate 1.42857 -static_probability      \
0.499468 [get_ports clk]
set_switching_activity -period 1 -toggle_rate 0.451848 -static_probability     \
0.212993 [get_ports {mem_data_in[7]}]
set_switching_activity -period 1 -toggle_rate 0.429028 -static_probability     \
0.153355 [get_ports {mem_data_in[6]}]
set_switching_activity -period 1 -toggle_rate 0.333181 -static_probability     \
0.142705 [get_ports {mem_data_in[5]}]
set_switching_activity -period 1 -toggle_rate 0.546174 -static_probability     \
0.259851 [get_ports {mem_data_in[4]}]
set_switching_activity -period 1 -toggle_rate 0.576601 -static_probability     \
0.28328 [get_ports {mem_data_in[3]}]
set_switching_activity -period 1 -toggle_rate 0.460977 -static_probability     \
0.212993 [get_ports {mem_data_in[2]}]
set_switching_activity -period 1 -toggle_rate 0.49749 -static_probability      \
0.234292 [get_ports {mem_data_in[1]}]
set_switching_activity -period 1 -toggle_rate 0.436635 -static_probability     \
0.217252 [get_ports {mem_data_in[0]}]
set_switching_activity -period 1 -toggle_rate 0.0060855 -static_probability    \
0.00425985 [get_ports {mem_data_out[7]}]
set_switching_activity -period 1 -toggle_rate 0.00912825 -static_probability   \
0.00638978 [get_ports {mem_data_out[6]}]
set_switching_activity -period 1 -toggle_rate 0.0182565 -static_probability    \
0.0127796 [get_ports {mem_data_out[5]}]
set_switching_activity -period 1 -toggle_rate 0.0334703 -static_probability    \
0.0234292 [get_ports {mem_data_out[4]}]
set_switching_activity -period 1 -toggle_rate 0.036513 -static_probability     \
0.0255591 [get_ports {mem_data_out[3]}]
set_switching_activity -period 1 -toggle_rate 0.048684 -static_probability     \
0.0340788 [get_ports {mem_data_out[2]}]
set_switching_activity -period 1 -toggle_rate 0.0517268 -static_probability    \
0.0362087 [get_ports {mem_data_out[1]}]
set_switching_activity -period 1 -toggle_rate 0.073026 -static_probability     \
0.0511182 [get_ports {mem_data_out[0]}]
set_switching_activity -period 1 -toggle_rate 0.0060855 -static_probability    \
0.00425985 [get_ports {mem_data1[7]}]
set_switching_activity -period 1 -toggle_rate 0.00912825 -static_probability   \
0.00638978 [get_ports {mem_data1[6]}]
set_switching_activity -period 1 -toggle_rate 0.0182565 -static_probability    \
0.0127796 [get_ports {mem_data1[5]}]
set_switching_activity -period 1 -toggle_rate 0.0334703 -static_probability    \
0.0234292 [get_ports {mem_data1[4]}]
set_switching_activity -period 1 -toggle_rate 0.036513 -static_probability     \
0.0255591 [get_ports {mem_data1[3]}]
set_switching_activity -period 1 -toggle_rate 0.048684 -static_probability     \
0.0340788 [get_ports {mem_data1[2]}]
set_switching_activity -period 1 -toggle_rate 0.0517268 -static_probability    \
0.0362087 [get_ports {mem_data1[1]}]
set_switching_activity -period 1 -toggle_rate 0.073026 -static_probability     \
0.0511182 [get_ports {mem_data1[0]}]
set_switching_activity -period 1 -toggle_rate 0.147573 -static_probability     \
0.530351 [get_ports {mem_data2[7]}]
set_switching_activity -period 1 -toggle_rate 0.20995 -static_probability      \
0.411076 [get_ports {mem_data2[6]}]
set_switching_activity -period 1 -toggle_rate 0.129317 -static_probability     \
0.347178 [get_ports {mem_data2[5]}]
set_switching_activity -period 1 -toggle_rate 0.174958 -static_probability     \
0.604899 [get_ports {mem_data2[4]}]
set_switching_activity -period 1 -toggle_rate 0.171915 -static_probability     \
0.651757 [get_ports {mem_data2[3]}]
set_switching_activity -period 1 -toggle_rate 0.156702 -static_probability     \
0.489883 [get_ports {mem_data2[2]}]
set_switching_activity -period 1 -toggle_rate 0.162787 -static_probability     \
0.532481 [get_ports {mem_data2[1]}]
set_switching_activity -period 1 -toggle_rate 0.126274 -static_probability     \
0.477103 [get_ports {mem_data2[0]}]
set_switching_activity -period 1 -toggle_rate 0.000196184 -static_probability  \
0.000465393 [get_pins U364/C1]
set_switching_activity -period 1 -toggle_rate 0.000152588 -static_probability  \
0.000335693 [get_pins U354/C1]
set_switching_activity -period 1 -toggle_rate 0.0593336 -static_probability    \
0.383387 [get_pins {top_mc1/pc_logic1/pc_out_reg[2]/Q}]
set_switching_activity -period 1 -toggle_rate 0.184086 -static_probability     \
0.453674 [get_pins {top_mc1/pc_logic1/pc_out_reg[0]/Q}]
set_switching_activity -period 1 -toggle_rate 0.149095 -static_probability     \
0.483493 [get_pins {top_mc1/ir1/ir_out_reg[6]/Q}]
set_switching_activity -period 1 -toggle_rate 0.12171 -static_probability      \
0.617678 [get_pins {top_mc1/ir1/ir_out_reg[2]/Q}]
set_switching_activity -period 1 -toggle_rate 0.0912825 -static_probability    \
0.739084 [get_pins {top_mc1/ir1/ir_out_reg[7]/Q}]
set_switching_activity -period 1 -toggle_rate 0.00912825 -static_probability   \
0.0383387 [get_pins {top_mc1/mdr1/mdr_out_reg[6]/Q}]
set_switching_activity -period 1 -toggle_rate 0.00912825 -static_probability   \
0.961661 [get_pins {top_mc1/mdr1/mdr_out_reg[6]/QN}]
set_switching_activity -period 1 -toggle_rate 0.00304275 -static_probability   \
0.0149095 [get_pins {top_mc1/mdr1/mdr_out_reg[7]/Q}]
set_switching_activity -period 1 -toggle_rate 0.00304275 -static_probability   \
0.98509 [get_pins {top_mc1/mdr1/mdr_out_reg[7]/QN}]
set_switching_activity -period 1 -toggle_rate 0.0152138 -static_probability    \
0.106496 [get_pins {top_mc1/mdr1/mdr_out_reg[5]/Q}]
set_switching_activity -period 1 -toggle_rate 0.0152138 -static_probability    \
0.893504 [get_pins {top_mc1/mdr1/mdr_out_reg[5]/QN}]
set_switching_activity -period 1 -toggle_rate 0.024342 -static_probability     \
0.159744 [get_pins {top_mc1/mdr1/mdr_out_reg[4]/Q}]
set_switching_activity -period 1 -toggle_rate 0.024342 -static_probability     \
0.840256 [get_pins {top_mc1/mdr1/mdr_out_reg[4]/QN}]
set_switching_activity -period 1 -toggle_rate 0.060855 -static_probability     \
0.617678 [get_pins {top_mc1/ir1/ir_out_reg[1]/Q}]
set_switching_activity -period 1 -toggle_rate 0.0912825 -static_probability    \
0.447284 [get_pins {top_mc1/pc_logic1/pc_out_reg[1]/Q}]
set_switching_activity -period 1 -toggle_rate 0.0304275 -static_probability    \
0.85197 [get_pins {top_mc1/ir1/ir_out_reg[4]/Q}]
set_switching_activity -period 1 -toggle_rate 0.0304275 -static_probability    \
0.85197 [get_pins {top_mc1/ir1/ir_out_reg[3]/Q}]
set_switching_activity -period 1 -toggle_rate 0.124753 -static_probability     \
0.483493 [get_pins {top_mc1/ir1/ir_out_reg[5]/Q}]
set_switching_activity -period 1 -toggle_rate 0 -static_probability 0          \
[get_pins {top_mc1/state1/state_out_reg[2]/Q}]
set_switching_activity -period 1 -toggle_rate 0.0912825 -static_probability    \
0.468584 [get_pins {top_mc1/ir1/ir_out_reg[0]/Q}]
set_switching_activity -period 1 -toggle_rate 0 -static_probability 0          \
[get_pins {top_mc1/pc_logic1/pc_out_reg[4]/Q}]
set_switching_activity -period 1 -toggle_rate 0 -static_probability 1          \
[get_pins {top_mc1/pc_logic1/pc_out_reg[4]/QN}]
set_switching_activity -period 1 -toggle_rate 0.0289061 -static_probability    \
0.404686 [get_pins {top_mc1/pc_logic1/pc_out_reg[3]/Q}]
set_switching_activity -period 1 -toggle_rate 0.0289061 -static_probability    \
0.595314 [get_pins {top_mc1/pc_logic1/pc_out_reg[3]/QN}]
set_switching_activity -period 1 -toggle_rate 0.395558 -static_probability     \
0.447284 [get_pins {top_mc1/state1/state_out_reg[1]/Q}]
set_switching_activity -period 1 -toggle_rate 0.395558 -static_probability     \
0.552716 [get_pins {top_mc1/state1/state_out_reg[1]/QN}]
set_switching_activity -period 1 -toggle_rate 0.638978 -static_probability     \
0.447284 [get_pins {top_mc1/state1/state_out_reg[0]/Q}]
set_switching_activity -period 1 -toggle_rate 0.638978 -static_probability     \
0.552716 [get_pins {top_mc1/state1/state_out_reg[0]/QN}]
set_switching_activity -period 1 -toggle_rate 0.395558 -static_probability     \
0.447284 [get_pins {top_mc1/state1/state_out_reg[1]_rep1/Q}]
set_switching_activity -period 1 -toggle_rate 0 -static_probability 1          \
[get_pins mem1/temp_reg/Q]
set_switching_activity -period 1 -toggle_rate 0.00456413 -static_probability   \
0.0234292 [get_pins R_3/Q]
set_switching_activity -period 1 -toggle_rate 0.00456413 -static_probability   \
0.976571 [get_pins R_3/QN]
set_switching_activity -period 1 -toggle_rate 0.00456413 -static_probability   \
0.0234292 [get_pins R_2/Q]
set_switching_activity -period 1 -toggle_rate 0.00456413 -static_probability   \
0.976571 [get_pins R_2/QN]
set_switching_activity -period 1 -toggle_rate 0.00456413 -static_probability   \
0.0234292 [get_pins R_1/Q]
set_switching_activity -period 1 -toggle_rate 0.00456413 -static_probability   \
0.976571 [get_pins R_1/QN]
set_switching_activity -period 1 -toggle_rate 0.00456413 -static_probability   \
0.0234292 [get_pins R_0/Q]
set_switching_activity -period 1 -toggle_rate 0.00456413 -static_probability   \
0.976571 [get_pins R_0/QN]
set_switching_activity -period 1 -toggle_rate 0.00912825 -static_probability   \
0.400426 [get_pins {mem1/xn_reg[2]/Q}]
set_switching_activity -period 1 -toggle_rate 0.00912825 -static_probability   \
0.599574 [get_pins {mem1/xn_reg[2]/QN}]
set_switching_activity -period 1 -toggle_rate 0.00912825 -static_probability   \
0.400426 [get_pins {mem1/tmp_reg[2]/Q}]
set_switching_activity -period 1 -toggle_rate 0.00912825 -static_probability   \
0.599574 [get_pins {mem1/tmp_reg[2]/QN}]
set_switching_activity -period 1 -toggle_rate 0 -static_probability 0          \
[get_pins {mem1/one_reg[2]/Q}]
set_switching_activity -period 1 -toggle_rate 0 -static_probability 1          \
[get_pins {mem1/one_reg[2]/QN}]
set_switching_activity -period 1 -toggle_rate 0 -static_probability 0          \
[get_pins {mem1/last_n_reg[2]/Q}]
set_switching_activity -period 1 -toggle_rate 0 -static_probability 1          \
[get_pins {mem1/last_n_reg[2]/QN}]
set_switching_activity -period 1 -toggle_rate 0.00304275 -static_probability   \
0.400426 [get_pins {mem1/n_reg[2]/Q}]
set_switching_activity -period 1 -toggle_rate 0.00304275 -static_probability   \
0.599574 [get_pins {mem1/n_reg[2]/QN}]
set_switching_activity -period 1 -toggle_rate 0.00912825 -static_probability   \
0.400426 [get_pins {mem1/xn1_reg[2]/Q}]
set_switching_activity -period 1 -toggle_rate 0.00912825 -static_probability   \
0.599574 [get_pins {mem1/xn1_reg[2]/QN}]
set_switching_activity -period 1 -toggle_rate 0.00304275 -static_probability   \
0.100106 [get_pins {mem1/xn_reg[6]/Q}]
set_switching_activity -period 1 -toggle_rate 0.00304275 -static_probability   \
0.899894 [get_pins {mem1/xn_reg[6]/QN}]
set_switching_activity -period 1 -toggle_rate 0.00304275 -static_probability   \
0.100106 [get_pins {mem1/tmp_reg[6]/Q}]
set_switching_activity -period 1 -toggle_rate 0.00304275 -static_probability   \
0.899894 [get_pins {mem1/tmp_reg[6]/QN}]
set_switching_activity -period 1 -toggle_rate 0 -static_probability 0          \
[get_pins {mem1/one_reg[6]/Q}]
set_switching_activity -period 1 -toggle_rate 0 -static_probability 1          \
[get_pins {mem1/one_reg[6]/QN}]
set_switching_activity -period 1 -toggle_rate 0 -static_probability 0          \
[get_pins {mem1/last_n_reg[6]/Q}]
set_switching_activity -period 1 -toggle_rate 0 -static_probability 1          \
[get_pins {mem1/last_n_reg[6]/QN}]
set_switching_activity -period 1 -toggle_rate 0 -static_probability 0          \
[get_pins {mem1/n_reg[6]/Q}]
set_switching_activity -period 1 -toggle_rate 0 -static_probability 1          \
[get_pins {mem1/n_reg[6]/QN}]
set_switching_activity -period 1 -toggle_rate 0.00152138 -static_probability   \
0.0628328 [get_pins {mem1/xn1_reg[6]/Q}]
set_switching_activity -period 1 -toggle_rate 0.00152138 -static_probability   \
0.937167 [get_pins {mem1/xn1_reg[6]/QN}]
set_switching_activity -period 1 -toggle_rate 0.00304275 -static_probability   \
0.200213 [get_pins {mem1/xn_reg[5]/Q}]
set_switching_activity -period 1 -toggle_rate 0.00304275 -static_probability   \
0.799787 [get_pins {mem1/xn_reg[5]/QN}]
set_switching_activity -period 1 -toggle_rate 0.00304275 -static_probability   \
0.200213 [get_pins {mem1/tmp_reg[5]/Q}]
set_switching_activity -period 1 -toggle_rate 0.00304275 -static_probability   \
0.799787 [get_pins {mem1/tmp_reg[5]/QN}]
set_switching_activity -period 1 -toggle_rate 0 -static_probability 0          \
[get_pins {mem1/one_reg[5]/Q}]
set_switching_activity -period 1 -toggle_rate 0 -static_probability 1          \
[get_pins {mem1/one_reg[5]/QN}]
set_switching_activity -period 1 -toggle_rate 0 -static_probability 0          \
[get_pins {mem1/last_n_reg[5]/Q}]
set_switching_activity -period 1 -toggle_rate 0 -static_probability 1          \
[get_pins {mem1/last_n_reg[5]/QN}]
set_switching_activity -period 1 -toggle_rate 0 -static_probability 0          \
[get_pins {mem1/n_reg[5]/Q}]
set_switching_activity -period 1 -toggle_rate 0.00304275 -static_probability   \
0.200213 [get_pins {mem1/xn1_reg[5]/Q}]
set_switching_activity -period 1 -toggle_rate 0.00304275 -static_probability   \
0.799787 [get_pins {mem1/xn1_reg[5]/QN}]
set_switching_activity -period 1 -toggle_rate 0.0060855 -static_probability    \
0.400426 [get_pins {mem1/xn_reg[1]/Q}]
set_switching_activity -period 1 -toggle_rate 0.0060855 -static_probability    \
0.599574 [get_pins {mem1/xn_reg[1]/QN}]
set_switching_activity -period 1 -toggle_rate 0.0060855 -static_probability    \
0.400426 [get_pins {mem1/tmp_reg[1]/Q}]
set_switching_activity -period 1 -toggle_rate 0.0060855 -static_probability    \
0.599574 [get_pins {mem1/tmp_reg[1]/QN}]
set_switching_activity -period 1 -toggle_rate 0 -static_probability 0          \
[get_pins {mem1/one_reg[1]/Q}]
set_switching_activity -period 1 -toggle_rate 0 -static_probability 1          \
[get_pins {mem1/one_reg[1]/QN}]
set_switching_activity -period 1 -toggle_rate 0.00760688 -static_probability   \
0.42492 [get_pins {mem1/n_reg[1]/Q}]
set_switching_activity -period 1 -toggle_rate 0.00760688 -static_probability   \
0.57508 [get_pins {mem1/n_reg[1]/QN}]
set_switching_activity -period 1 -toggle_rate 0.0060855 -static_probability    \
0.400426 [get_pins {mem1/xn1_reg[1]/Q}]
set_switching_activity -period 1 -toggle_rate 0.0060855 -static_probability    \
0.599574 [get_pins {mem1/xn1_reg[1]/QN}]
set_switching_activity -period 1 -toggle_rate 0 -static_probability 1          \
[get_pins {mem1/last_n_reg[1]/Q}]
set_switching_activity -period 1 -toggle_rate 0 -static_probability 0          \
[get_pins {mem1/last_n_reg[1]/QN}]
set_switching_activity -period 1 -toggle_rate 0.00456413 -static_probability   \
0.348243 [get_pins {mem1/xn_reg[4]/Q}]
set_switching_activity -period 1 -toggle_rate 0.00456413 -static_probability   \
0.651757 [get_pins {mem1/xn_reg[4]/QN}]
set_switching_activity -period 1 -toggle_rate 0.00456413 -static_probability   \
0.378062 [get_pins {mem1/tmp_reg[4]/Q}]
set_switching_activity -period 1 -toggle_rate 0.00456413 -static_probability   \
0.621938 [get_pins {mem1/tmp_reg[4]/QN}]
set_switching_activity -period 1 -toggle_rate 0 -static_probability 0          \
[get_pins {mem1/one_reg[4]/Q}]
set_switching_activity -period 1 -toggle_rate 0 -static_probability 1          \
[get_pins {mem1/one_reg[4]/QN}]
set_switching_activity -period 1 -toggle_rate 0 -static_probability 0          \
[get_pins {mem1/last_n_reg[4]/Q}]
set_switching_activity -period 1 -toggle_rate 0 -static_probability 1          \
[get_pins {mem1/last_n_reg[4]/QN}]
set_switching_activity -period 1 -toggle_rate 0 -static_probability 0          \
[get_pins {mem1/n_reg[4]/Q}]
set_switching_activity -period 1 -toggle_rate 0 -static_probability 1          \
[get_pins {mem1/n_reg[4]/QN}]
set_switching_activity -period 1 -toggle_rate 0.00456413 -static_probability   \
0.263046 [get_pins {mem1/xn1_reg[4]/Q}]
set_switching_activity -period 1 -toggle_rate 0.00456413 -static_probability   \
0.736954 [get_pins {mem1/xn1_reg[4]/QN}]
set_switching_activity -period 1 -toggle_rate 0.0060855 -static_probability    \
0.300319 [get_pins {mem1/xn_reg[3]/Q}]
set_switching_activity -period 1 -toggle_rate 0.0060855 -static_probability    \
0.699681 [get_pins {mem1/xn_reg[3]/QN}]
set_switching_activity -period 1 -toggle_rate 0.0060855 -static_probability    \
0.300319 [get_pins {mem1/tmp_reg[3]/Q}]
set_switching_activity -period 1 -toggle_rate 0.0060855 -static_probability    \
0.699681 [get_pins {mem1/tmp_reg[3]/QN}]
set_switching_activity -period 1 -toggle_rate 0 -static_probability 0          \
[get_pins {mem1/one_reg[3]/Q}]
set_switching_activity -period 1 -toggle_rate 0 -static_probability 1          \
[get_pins {mem1/one_reg[3]/QN}]
set_switching_activity -period 1 -toggle_rate 0.00152138 -static_probability   \
0.224707 [get_pins {mem1/n_reg[3]/Q}]
set_switching_activity -period 1 -toggle_rate 0.00152138 -static_probability   \
0.775293 [get_pins {mem1/n_reg[3]/QN}]
set_switching_activity -period 1 -toggle_rate 0.00456413 -static_probability   \
0.263046 [get_pins {mem1/xn1_reg[3]/Q}]
set_switching_activity -period 1 -toggle_rate 0.00456413 -static_probability   \
0.736954 [get_pins {mem1/xn1_reg[3]/QN}]
set_switching_activity -period 1 -toggle_rate 0 -static_probability 1          \
[get_pins {mem1/last_n_reg[3]/Q}]
set_switching_activity -period 1 -toggle_rate 0 -static_probability 0          \
[get_pins {mem1/last_n_reg[3]/QN}]
set_switching_activity -period 1 -toggle_rate 0 -static_probability 0          \
[get_pins {mem1/n_reg[7]/Q}]
set_switching_activity -period 1 -toggle_rate 0 -static_probability 1          \
[get_pins {mem1/n_reg[7]/QN}]
set_switching_activity -period 1 -toggle_rate 0.0152138 -static_probability    \
0.500533 [get_pins {mem1/n_reg[0]/Q}]
set_switching_activity -period 1 -toggle_rate 0.0152138 -static_probability    \
0.499467 [get_pins {mem1/n_reg[0]/QN}]
set_switching_activity -period 1 -toggle_rate 0 -static_probability 0          \
[get_pins {mem1/last_n_reg[7]/Q}]
set_switching_activity -period 1 -toggle_rate 0 -static_probability 1          \
[get_pins {mem1/last_n_reg[7]/QN}]
set_switching_activity -period 1 -toggle_rate 0 -static_probability 0          \
[get_pins {mem1/last_n_reg[0]/Q}]
set_switching_activity -period 1 -toggle_rate 0 -static_probability 1          \
[get_pins {mem1/last_n_reg[0]/QN}]
set_switching_activity -period 1 -toggle_rate 0.00152138 -static_probability   \
0.0479233 [get_pins {mem1/xn_reg[7]/Q}]
set_switching_activity -period 1 -toggle_rate 0.00152138 -static_probability   \
0.952077 [get_pins {mem1/xn_reg[7]/QN}]
set_switching_activity -period 1 -toggle_rate 0.00152138 -static_probability   \
0.0777423 [get_pins {mem1/tmp_reg[7]/Q}]
set_switching_activity -period 1 -toggle_rate 0.00152138 -static_probability   \
0.922258 [get_pins {mem1/tmp_reg[7]/QN}]
set_switching_activity -period 1 -toggle_rate 0.00912825 -static_probability   \
0.600639 [get_pins {mem1/tmp_reg[0]/Q}]
set_switching_activity -period 1 -toggle_rate 0.00912825 -static_probability   \
0.399361 [get_pins {mem1/tmp_reg[0]/QN}]
set_switching_activity -period 1 -toggle_rate 0 -static_probability 0          \
[get_pins {mem1/one_reg[7]/Q}]
set_switching_activity -period 1 -toggle_rate 0 -static_probability 1          \
[get_pins {mem1/one_reg[7]/QN}]
set_switching_activity -period 1 -toggle_rate 0 -static_probability 1          \
[get_pins {mem1/one_reg[0]/Q}]
set_switching_activity -period 1 -toggle_rate 0 -static_probability 0          \
[get_pins {mem1/one_reg[0]/QN}]
set_switching_activity -period 1 -toggle_rate 0 -static_probability 0          \
[get_pins {mem1/xn1_reg[7]/Q}]
set_switching_activity -period 1 -toggle_rate 0 -static_probability 1          \
[get_pins {mem1/xn1_reg[7]/QN}]
set_switching_activity -period 1 -toggle_rate 0.00912825 -static_probability   \
0.699681 [get_pins {mem1/xn1_reg[0]/Q}]
set_switching_activity -period 1 -toggle_rate 0.00912825 -static_probability   \
0.300319 [get_pins {mem1/xn1_reg[0]/QN}]
set_switching_activity -period 1 -toggle_rate 0.0106496 -static_probability    \
0.651757 [get_pins {mem1/xn_reg[0]/Q}]
set_switching_activity -period 1 -toggle_rate 0.0106496 -static_probability    \
0.348243 [get_pins {mem1/xn_reg[0]/QN}]
set_switching_activity -period 1 -toggle_rate 0.0395558 -static_probability    \
0.400426 [get_pins {top_mc1/acc1/acc_out_reg[2]/Q}]
set_switching_activity -period 1 -toggle_rate 0.0425985 -static_probability    \
0.247071 [get_pins {top_mc1/mdr1/mdr_out_reg[2]/Q}]
set_switching_activity -period 1 -toggle_rate 0.0425985 -static_probability    \
0.752929 [get_pins {top_mc1/mdr1/mdr_out_reg[2]/QN}]
set_switching_activity -period 1 -toggle_rate 0.012171 -static_probability     \
0.0532481 [get_pins {top_mc1/acc1/acc_out_reg[6]/Q}]
set_switching_activity -period 1 -toggle_rate 0.012171 -static_probability     \
0.946752 [get_pins {top_mc1/acc1/acc_out_reg[6]/QN}]
set_switching_activity -period 1 -toggle_rate 0.0152138 -static_probability    \
0.106496 [get_pins {top_mc1/acc1/acc_out_reg[5]/Q}]
set_switching_activity -period 1 -toggle_rate 0.0547695 -static_probability    \
0.438765 [get_pins {top_mc1/acc1/acc_out_reg[1]/Q}]
set_switching_activity -period 1 -toggle_rate 0.0532481 -static_probability    \
0.474973 [get_pins {top_mc1/mdr1/mdr_out_reg[1]/Q}]
set_switching_activity -period 1 -toggle_rate 0.0532481 -static_probability    \
0.525027 [get_pins {top_mc1/mdr1/mdr_out_reg[1]/QN}]
set_switching_activity -period 1 -toggle_rate 0.024342 -static_probability     \
0.189563 [get_pins {top_mc1/acc1/acc_out_reg[4]/Q}]
set_switching_activity -period 1 -toggle_rate 0.174958 -static_probability     \
0.604899 [get_pins {mem1/mem_data2_reg[4]/Q}]
set_switching_activity -period 1 -toggle_rate 0.174958 -static_probability     \
0.395101 [get_pins {mem1/mem_data2_reg[4]/QN}]
set_switching_activity -period 1 -toggle_rate 0.048684 -static_probability     \
0.385516 [get_pins {top_mc1/acc1/acc_out_reg[3]/Q}]
set_switching_activity -period 1 -toggle_rate 0.0471626 -static_probability    \
0.389776 [get_pins {top_mc1/mdr1/mdr_out_reg[3]/Q}]
set_switching_activity -period 1 -toggle_rate 0.0471626 -static_probability    \
0.610224 [get_pins {top_mc1/mdr1/mdr_out_reg[3]/QN}]
set_switching_activity -period 1 -toggle_rate 0.171915 -static_probability     \
0.651757 [get_pins {mem1/mem_data2_reg[3]/Q}]
set_switching_activity -period 1 -toggle_rate 0.171915 -static_probability     \
0.348243 [get_pins {mem1/mem_data2_reg[3]/QN}]
set_switching_activity -period 1 -toggle_rate 0.162787 -static_probability     \
0.532481 [get_pins {mem1/mem_data2_reg[1]/Q}]
set_switching_activity -period 1 -toggle_rate 0.162787 -static_probability     \
0.467519 [get_pins {mem1/mem_data2_reg[1]/QN}]
set_switching_activity -period 1 -toggle_rate 0.0060855 -static_probability    \
0.029819 [get_pins {top_mc1/acc1/acc_out_reg[7]/Q}]
set_switching_activity -period 1 -toggle_rate 0.129317 -static_probability     \
0.347178 [get_pins {mem1/mem_data2_reg[5]/Q}]
set_switching_activity -period 1 -toggle_rate 0.129317 -static_probability     \
0.652822 [get_pins {mem1/mem_data2_reg[5]/QN}]
set_switching_activity -period 1 -toggle_rate 0.126274 -static_probability     \
0.477103 [get_pins {mem1/mem_data2_reg[0]/Q}]
set_switching_activity -period 1 -toggle_rate 0.126274 -static_probability     \
0.522897 [get_pins {mem1/mem_data2_reg[0]/QN}]
set_switching_activity -period 1 -toggle_rate 0.0638978 -static_probability    \
0.57721 [get_pins {top_mc1/acc1/acc_out_reg[0]/Q}]
set_switching_activity -period 1 -toggle_rate 0.0638978 -static_probability    \
0.42279 [get_pins {top_mc1/acc1/acc_out_reg[0]/QN}]
set_switching_activity -period 1 -toggle_rate 0.0699833 -static_probability    \
0.549521 [get_pins {top_mc1/mdr1/mdr_out_reg[0]/Q}]
set_switching_activity -period 1 -toggle_rate 0.0699833 -static_probability    \
0.450479 [get_pins {top_mc1/mdr1/mdr_out_reg[0]/QN}]
set_switching_activity -period 1 -toggle_rate 0.20995 -static_probability      \
0.411076 [get_pins {mem1/mem_data2_reg[6]/Q}]
set_switching_activity -period 1 -toggle_rate 0.20995 -static_probability      \
0.588924 [get_pins {mem1/mem_data2_reg[6]/QN}]
set_switching_activity -period 1 -toggle_rate 0.156702 -static_probability     \
0.489883 [get_pins {mem1/mem_data2_reg[2]/Q}]
set_switching_activity -period 1 -toggle_rate 0.156702 -static_probability     \
0.510117 [get_pins {mem1/mem_data2_reg[2]/QN}]
set_switching_activity -period 1 -toggle_rate 0.147573 -static_probability     \
0.530351 [get_pins {mem1/mem_data2_reg[7]/Q}]
set_switching_activity -period 1 -toggle_rate 0.147573 -static_probability     \
0.469649 [get_pins {mem1/mem_data2_reg[7]/QN}]
set_switching_activity -period 1 -toggle_rate 1.42857 -static_probability      \
0.499468 [get_pins clk_gen1/clk]
set_switching_activity -period 1 -toggle_rate 0.0060855 -static_probability    \
0.029819 [get_nets {top_mc1/sig_acc_out[7]}]
set_switching_activity -period 1 -toggle_rate 0.012171 -static_probability     \
0.0532481 [get_nets {top_mc1/sig_acc_out[6]}]
set_switching_activity -period 1 -toggle_rate 0.0152138 -static_probability    \
0.106496 [get_nets {top_mc1/sig_acc_out[5]}]
set_switching_activity -period 1 -toggle_rate 0.024342 -static_probability     \
0.189563 [get_nets {top_mc1/sig_acc_out[4]}]
set_switching_activity -period 1 -toggle_rate 0.048684 -static_probability     \
0.385516 [get_nets {top_mc1/sig_acc_out[3]}]
set_switching_activity -period 1 -toggle_rate 0.0395558 -static_probability    \
0.400426 [get_nets {top_mc1/sig_acc_out[2]}]
set_switching_activity -period 1 -toggle_rate 0.0547695 -static_probability    \
0.438765 [get_nets {top_mc1/sig_acc_out[1]}]
set_switching_activity -period 1 -toggle_rate 0.0638978 -static_probability    \
0.57721 [get_nets {top_mc1/sig_acc_out[0]}]
set_switching_activity -period 1 -toggle_rate 0.0912825 -static_probability    \
0.739084 [get_nets {top_mc1/sig_ir_out[7]}]
set_switching_activity -period 1 -toggle_rate 0.149095 -static_probability     \
0.483493 [get_nets {top_mc1/sig_ir_out[6]}]
set_switching_activity -period 1 -toggle_rate 0.0304275 -static_probability    \
0.85197 [get_nets {top_mc1/sig_ir_out[4]}]
set_switching_activity -period 1 -toggle_rate 0.0304275 -static_probability    \
0.85197 [get_nets {top_mc1/sig_ir_out[3]}]
set_switching_activity -period 1 -toggle_rate 0.12171 -static_probability      \
0.617678 [get_nets {top_mc1/sig_ir_out[2]}]
set_switching_activity -period 1 -toggle_rate 0.0912825 -static_probability    \
0.468584 [get_nets {top_mc1/sig_ir_out[0]}]
set_switching_activity -period 1 -toggle_rate 0.00304275 -static_probability   \
0.0149095 [get_nets {top_mc1/sig_mdr_out[7]}]
set_switching_activity -period 1 -toggle_rate 0.00912825 -static_probability   \
0.0383387 [get_nets {top_mc1/sig_mdr_out[6]}]
set_switching_activity -period 1 -toggle_rate 0.0152138 -static_probability    \
0.106496 [get_nets {top_mc1/sig_mdr_out[5]}]
set_switching_activity -period 1 -toggle_rate 0.024342 -static_probability     \
0.159744 [get_nets {top_mc1/sig_mdr_out[4]}]
set_switching_activity -period 1 -toggle_rate 0.0471626 -static_probability    \
0.389776 [get_nets {top_mc1/sig_mdr_out[3]}]
set_switching_activity -period 1 -toggle_rate 0.0425985 -static_probability    \
0.247071 [get_nets {top_mc1/sig_mdr_out[2]}]
set_switching_activity -period 1 -toggle_rate 0.0532481 -static_probability    \
0.474973 [get_nets {top_mc1/sig_mdr_out[1]}]
set_switching_activity -period 1 -toggle_rate 0.0699833 -static_probability    \
0.549521 [get_nets {top_mc1/sig_mdr_out[0]}]
set_switching_activity -period 1 -toggle_rate 0 -static_probability 0          \
[get_nets {top_mc1/sig_state_out[2]}]
set_switching_activity -period 1 -toggle_rate 0.395558 -static_probability     \
0.447284 [get_nets {top_mc1/sig_state_out[1]}]
set_switching_activity -period 1 -toggle_rate 0.638978 -static_probability     \
0.447284 [get_nets {top_mc1/sig_state_out[0]}]
set_switching_activity -period 1 -toggle_rate 0.395558 -static_probability     \
0.447284 [get_nets {top_mc1/sig_nstate[1]}]
set_switching_activity -period 1 -toggle_rate 0.638978 -static_probability     \
0.446219 [get_nets {top_mc1/sig_nstate[0]}]
set_switching_activity -period 1 -toggle_rate 0 -static_probability 1          \
[get_nets mem1/temp]
set_switching_activity -period 1 -toggle_rate 0.00152138 -static_probability   \
0.0777423 [get_nets {mem1/tmp[7]}]
set_switching_activity -period 1 -toggle_rate 0.00304275 -static_probability   \
0.100106 [get_nets {mem1/tmp[6]}]
set_switching_activity -period 1 -toggle_rate 0.00304275 -static_probability   \
0.200213 [get_nets {mem1/tmp[5]}]
set_switching_activity -period 1 -toggle_rate 0.00456413 -static_probability   \
0.378062 [get_nets {mem1/tmp[4]}]
set_switching_activity -period 1 -toggle_rate 0.0060855 -static_probability    \
0.300319 [get_nets {mem1/tmp[3]}]
set_switching_activity -period 1 -toggle_rate 0.00912825 -static_probability   \
0.400426 [get_nets {mem1/tmp[2]}]
set_switching_activity -period 1 -toggle_rate 0.0060855 -static_probability    \
0.400426 [get_nets {mem1/tmp[1]}]
set_switching_activity -period 1 -toggle_rate 0.00912825 -static_probability   \
0.600639 [get_nets {mem1/tmp[0]}]
set_switching_activity -period 1 -toggle_rate 0 -static_probability 0          \
[get_nets {mem1/one[7]}]
set_switching_activity -period 1 -toggle_rate 0 -static_probability 0          \
[get_nets {mem1/one[6]}]
set_switching_activity -period 1 -toggle_rate 0 -static_probability 0          \
[get_nets {mem1/one[5]}]
set_switching_activity -period 1 -toggle_rate 0 -static_probability 0          \
[get_nets {mem1/one[4]}]
set_switching_activity -period 1 -toggle_rate 0 -static_probability 0          \
[get_nets {mem1/one[3]}]
set_switching_activity -period 1 -toggle_rate 0 -static_probability 0          \
[get_nets {mem1/one[2]}]
set_switching_activity -period 1 -toggle_rate 0 -static_probability 0          \
[get_nets {mem1/one[1]}]
set_switching_activity -period 1 -toggle_rate 0 -static_probability 1          \
[get_nets {mem1/one[0]}]
set_switching_activity -period 1 -toggle_rate 0 -static_probability 0          \
[get_nets {mem1/last_n[7]}]
set_switching_activity -period 1 -toggle_rate 0 -static_probability 0          \
[get_nets {mem1/last_n[6]}]
set_switching_activity -period 1 -toggle_rate 0 -static_probability 0          \
[get_nets {mem1/last_n[5]}]
set_switching_activity -period 1 -toggle_rate 0 -static_probability 0          \
[get_nets {mem1/last_n[4]}]
set_switching_activity -period 1 -toggle_rate 0 -static_probability 1          \
[get_nets {mem1/last_n[3]}]
set_switching_activity -period 1 -toggle_rate 0 -static_probability 0          \
[get_nets {mem1/last_n[2]}]
set_switching_activity -period 1 -toggle_rate 0 -static_probability 1          \
[get_nets {mem1/last_n[1]}]
set_switching_activity -period 1 -toggle_rate 0 -static_probability 0          \
[get_nets {mem1/last_n[0]}]
set_switching_activity -period 1 -toggle_rate 0 -static_probability 0          \
[get_nets {mem1/n[7]}]
set_switching_activity -period 1 -toggle_rate 0 -static_probability 0          \
[get_nets {mem1/n[6]}]
set_switching_activity -period 1 -toggle_rate 0 -static_probability 0          \
[get_nets {mem1/n[5]}]
set_switching_activity -period 1 -toggle_rate 0 -static_probability 0          \
[get_nets {mem1/n[4]}]
set_switching_activity -period 1 -toggle_rate 0.00152138 -static_probability   \
0.224707 [get_nets {mem1/n[3]}]
set_switching_activity -period 1 -toggle_rate 0.00304275 -static_probability   \
0.400426 [get_nets {mem1/n[2]}]
set_switching_activity -period 1 -toggle_rate 0.00760688 -static_probability   \
0.42492 [get_nets {mem1/n[1]}]
set_switching_activity -period 1 -toggle_rate 0.0152138 -static_probability    \
0.500533 [get_nets {mem1/n[0]}]
set_switching_activity -period 1 -toggle_rate 0 -static_probability 0          \
[get_nets {mem1/xn1[7]}]
set_switching_activity -period 1 -toggle_rate 0.00152138 -static_probability   \
0.0628328 [get_nets {mem1/xn1[6]}]
set_switching_activity -period 1 -toggle_rate 0.00304275 -static_probability   \
0.200213 [get_nets {mem1/xn1[5]}]
set_switching_activity -period 1 -toggle_rate 0.00456413 -static_probability   \
0.263046 [get_nets {mem1/xn1[4]}]
set_switching_activity -period 1 -toggle_rate 0.00456413 -static_probability   \
0.263046 [get_nets {mem1/xn1[3]}]
set_switching_activity -period 1 -toggle_rate 0.00912825 -static_probability   \
0.400426 [get_nets {mem1/xn1[2]}]
set_switching_activity -period 1 -toggle_rate 0.0060855 -static_probability    \
0.400426 [get_nets {mem1/xn1[1]}]
set_switching_activity -period 1 -toggle_rate 0.00912825 -static_probability   \
0.699681 [get_nets {mem1/xn1[0]}]
set_switching_activity -period 1 -toggle_rate 0.00152138 -static_probability   \
0.0479233 [get_nets {mem1/xn[7]}]
set_switching_activity -period 1 -toggle_rate 0.00304275 -static_probability   \
0.100106 [get_nets {mem1/xn[6]}]
set_switching_activity -period 1 -toggle_rate 0.00304275 -static_probability   \
0.200213 [get_nets {mem1/xn[5]}]
set_switching_activity -period 1 -toggle_rate 0.00456413 -static_probability   \
0.348243 [get_nets {mem1/xn[4]}]
set_switching_activity -period 1 -toggle_rate 0.0060855 -static_probability    \
0.300319 [get_nets {mem1/xn[3]}]
set_switching_activity -period 1 -toggle_rate 0.00912825 -static_probability   \
0.400426 [get_nets {mem1/xn[2]}]
set_switching_activity -period 1 -toggle_rate 0.0060855 -static_probability    \
0.400426 [get_nets {mem1/xn[1]}]
set_switching_activity -period 1 -toggle_rate 0.0106496 -static_probability    \
0.651757 [get_nets {mem1/xn[0]}]
set_switching_activity -period 1 -toggle_rate 1.42857 -static_probability      \
0.499468 [get_nets sig_p_clk]
set_switching_activity -period 1 -toggle_rate 1.42857 -static_probability      \
0.500533 [get_nets sig_n_clk]
set_switching_activity -period 1 -toggle_rate 0.126274 -static_probability     \
0.477103 [get_nets n701]
set_switching_activity -period 1 -toggle_rate 0.162787 -static_probability     \
0.532481 [get_nets n700]
set_switching_activity -period 1 -toggle_rate 0.156702 -static_probability     \
0.489883 [get_nets n585]
set_switching_activity -period 1 -toggle_rate 0.171915 -static_probability     \
0.651757 [get_nets n699]
set_switching_activity -period 1 -toggle_rate 0.174958 -static_probability     \
0.604899 [get_nets n698]
set_switching_activity -period 1 -toggle_rate 0.129317 -static_probability     \
0.347178 [get_nets n697]
set_switching_activity -period 1 -toggle_rate 0.20995 -static_probability      \
0.411076 [get_nets n696]
set_switching_activity -period 1 -toggle_rate 0.147573 -static_probability     \
0.530351 [get_nets n584]
set_switching_activity -period 1 -toggle_rate 0.436635 -static_probability     \
0.217252 [get_nets {mem_data_in[0]}]
set_switching_activity -period 1 -toggle_rate 0.49749 -static_probability      \
0.234292 [get_nets {mem_data_in[1]}]
set_switching_activity -period 1 -toggle_rate 0.460977 -static_probability     \
0.212993 [get_nets {mem_data_in[2]}]
set_switching_activity -period 1 -toggle_rate 0.576601 -static_probability     \
0.28328 [get_nets {mem_data_in[3]}]
set_switching_activity -period 1 -toggle_rate 0.546174 -static_probability     \
0.259851 [get_nets {mem_data_in[4]}]
set_switching_activity -period 1 -toggle_rate 0.333181 -static_probability     \
0.142705 [get_nets {mem_data_in[5]}]
set_switching_activity -period 1 -toggle_rate 0.429028 -static_probability     \
0.153355 [get_nets {mem_data_in[6]}]
set_switching_activity -period 1 -toggle_rate 0.451848 -static_probability     \
0.212993 [get_nets {mem_data_in[7]}]
set_switching_activity -period 1 -toggle_rate 1.42857 -static_probability      \
0.499468 [get_nets clk]
set_switching_activity -period 1 -toggle_rate 0 -static_probability 0          \
[get_nets reset]
set_switching_activity -period 1 -toggle_rate 1.42857 -static_probability      \
0.500533 [get_nets clk_gen1/n_clk]
set_switching_activity -period 1 -toggle_rate 1.42857 -static_probability      \
0.499468 [get_nets clk_gen1/clk]
create_clock [get_ports clk]  -name CLK  -period 1.4  -waveform {0 0.7}
set_clock_latency 0.15  [get_clocks CLK]
set_clock_latency -source 0.1  [get_clocks CLK]
set_clock_uncertainty -setup 0.04  [get_clocks CLK]
set_clock_uncertainty -hold 0.02  [get_clocks CLK]
set_clock_transition -min -fall 0.14 [get_clocks CLK]
set_clock_transition -min -rise 0.14 [get_clocks CLK]
set_clock_transition -max -fall 0.14 [get_clocks CLK]
set_clock_transition -max -rise 0.14 [get_clocks CLK]
create_generated_clock [get_pins clk_gen1/p_clk] -name P_CLK -source           \
[get_ports clk] -combinational
set_clock_latency 0.15  [get_clocks P_CLK]
set_clock_uncertainty -setup 0.04  [get_clocks P_CLK]
set_clock_uncertainty -hold 0.02  [get_clocks P_CLK]
set_clock_transition -min -fall 0.14 [get_clocks P_CLK]
set_clock_transition -min -rise 0.14 [get_clocks P_CLK]
set_clock_transition -max -fall 0.14 [get_clocks P_CLK]
set_clock_transition -max -rise 0.14 [get_clocks P_CLK]
create_generated_clock [get_pins clk_gen1/n_clk] -name N_CLK -source           \
[get_ports clk] -invert -combinational
set_clock_latency 0.15  [get_clocks N_CLK]
set_clock_uncertainty -setup 0.04  [get_clocks N_CLK]
set_clock_uncertainty -hold 0.02  [get_clocks N_CLK]
set_clock_transition -min -fall 0.14 [get_clocks N_CLK]
set_clock_transition -min -rise 0.14 [get_clocks N_CLK]
set_clock_transition -max -fall 0.14 [get_clocks N_CLK]
set_clock_transition -max -rise 0.14 [get_clocks N_CLK]
group_path -weight 5  -critical_range 0.14  -name CLK  -to [get_clocks CLK]
group_path -weight 5  -critical_range 0.14  -name N_CLK  -to [get_clocks N_CLK]
group_path -weight 5  -critical_range 0.14  -name P_CLK  -to [get_clocks P_CLK]
group_path -critical_range 0  -name COMBO  -from [list [get_ports VDD]         \
[get_ports VSS] [get_ports reset] [get_ports clk]]  -to [list [get_ports       \
{mem_data_in[7]}] [get_ports {mem_data_in[6]}] [get_ports {mem_data_in[5]}]    \
[get_ports {mem_data_in[4]}] [get_ports {mem_data_in[3]}] [get_ports           \
{mem_data_in[2]}] [get_ports {mem_data_in[1]}] [get_ports {mem_data_in[0]}]    \
[get_ports {mem_data_out[7]}] [get_ports {mem_data_out[6]}] [get_ports         \
{mem_data_out[5]}] [get_ports {mem_data_out[4]}] [get_ports {mem_data_out[3]}] \
[get_ports {mem_data_out[2]}] [get_ports {mem_data_out[1]}] [get_ports         \
{mem_data_out[0]}] [get_ports {mem_data1[7]}] [get_ports {mem_data1[6]}]       \
[get_ports {mem_data1[5]}] [get_ports {mem_data1[4]}] [get_ports               \
{mem_data1[3]}] [get_ports {mem_data1[2]}] [get_ports {mem_data1[1]}]          \
[get_ports {mem_data1[0]}] [get_ports {mem_data2[7]}] [get_ports               \
{mem_data2[6]}] [get_ports {mem_data2[5]}] [get_ports {mem_data2[4]}]          \
[get_ports {mem_data2[3]}] [get_ports {mem_data2[2]}] [get_ports               \
{mem_data2[1]}] [get_ports {mem_data2[0]}]]
group_path -critical_range 0  -name INPUTS  -from [list [get_ports VDD]        \
[get_ports VSS] [get_ports reset] [get_ports clk]]
group_path -critical_range 0  -name OUTPUTS  -to [list [get_ports              \
{mem_data_in[7]}] [get_ports {mem_data_in[6]}] [get_ports {mem_data_in[5]}]    \
[get_ports {mem_data_in[4]}] [get_ports {mem_data_in[3]}] [get_ports           \
{mem_data_in[2]}] [get_ports {mem_data_in[1]}] [get_ports {mem_data_in[0]}]    \
[get_ports {mem_data_out[7]}] [get_ports {mem_data_out[6]}] [get_ports         \
{mem_data_out[5]}] [get_ports {mem_data_out[4]}] [get_ports {mem_data_out[3]}] \
[get_ports {mem_data_out[2]}] [get_ports {mem_data_out[1]}] [get_ports         \
{mem_data_out[0]}] [get_ports {mem_data1[7]}] [get_ports {mem_data1[6]}]       \
[get_ports {mem_data1[5]}] [get_ports {mem_data1[4]}] [get_ports               \
{mem_data1[3]}] [get_ports {mem_data1[2]}] [get_ports {mem_data1[1]}]          \
[get_ports {mem_data1[0]}] [get_ports {mem_data2[7]}] [get_ports               \
{mem_data2[6]}] [get_ports {mem_data2[5]}] [get_ports {mem_data2[4]}]          \
[get_ports {mem_data2[3]}] [get_ports {mem_data2[2]}] [get_ports               \
{mem_data2[1]}] [get_ports {mem_data2[0]}]]
set_false_path   -from [get_clocks P_CLK]  -through [list [get_ports reset]]   \
-to [get_clocks N_CLK]
set_false_path   -from [get_clocks N_CLK]  -through [list [get_ports reset]]   \
-to [get_clocks P_CLK]
set_false_path   -from [get_clocks P_CLK]  -through [list [get_ports           \
{mem_data_in[7]}] [get_ports {mem_data_in[6]}] [get_ports {mem_data_in[5]}]    \
[get_ports {mem_data_in[4]}] [get_ports {mem_data_in[3]}] [get_ports           \
{mem_data_in[2]}] [get_ports {mem_data_in[1]}] [get_ports {mem_data_in[0]}]    \
[get_ports {mem_data_out[7]}] [get_ports {mem_data_out[6]}] [get_ports         \
{mem_data_out[5]}] [get_ports {mem_data_out[4]}] [get_ports {mem_data_out[3]}] \
[get_ports {mem_data_out[2]}] [get_ports {mem_data_out[1]}] [get_ports         \
{mem_data_out[0]}] [get_ports {mem_data1[7]}] [get_ports {mem_data1[6]}]       \
[get_ports {mem_data1[5]}] [get_ports {mem_data1[4]}] [get_ports               \
{mem_data1[3]}] [get_ports {mem_data1[2]}] [get_ports {mem_data1[1]}]          \
[get_ports {mem_data1[0]}] [get_ports {mem_data2[7]}] [get_ports               \
{mem_data2[6]}] [get_ports {mem_data2[5]}] [get_ports {mem_data2[4]}]          \
[get_ports {mem_data2[3]}] [get_ports {mem_data2[2]}] [get_ports               \
{mem_data2[1]}] [get_ports {mem_data2[0]}]]  -to [get_clocks N_CLK]
set_false_path   -from [get_clocks N_CLK]  -through [list [get_ports           \
{mem_data_in[7]}] [get_ports {mem_data_in[6]}] [get_ports {mem_data_in[5]}]    \
[get_ports {mem_data_in[4]}] [get_ports {mem_data_in[3]}] [get_ports           \
{mem_data_in[2]}] [get_ports {mem_data_in[1]}] [get_ports {mem_data_in[0]}]    \
[get_ports {mem_data_out[7]}] [get_ports {mem_data_out[6]}] [get_ports         \
{mem_data_out[5]}] [get_ports {mem_data_out[4]}] [get_ports {mem_data_out[3]}] \
[get_ports {mem_data_out[2]}] [get_ports {mem_data_out[1]}] [get_ports         \
{mem_data_out[0]}] [get_ports {mem_data1[7]}] [get_ports {mem_data1[6]}]       \
[get_ports {mem_data1[5]}] [get_ports {mem_data1[4]}] [get_ports               \
{mem_data1[3]}] [get_ports {mem_data1[2]}] [get_ports {mem_data1[1]}]          \
[get_ports {mem_data1[0]}] [get_ports {mem_data2[7]}] [get_ports               \
{mem_data2[6]}] [get_ports {mem_data2[5]}] [get_ports {mem_data2[4]}]          \
[get_ports {mem_data2[3]}] [get_ports {mem_data2[2]}] [get_ports               \
{mem_data2[1]}] [get_ports {mem_data2[0]}]]  -to [get_clocks P_CLK]
set_input_delay -clock P_CLK  -max 0.3  [get_ports reset]
set_input_delay -clock P_CLK  -min 0.02  [get_ports reset]
set_input_delay -clock N_CLK  -max 0.3  -add_delay  [get_ports reset]
set_input_delay -clock N_CLK  -min 0.02  -add_delay  [get_ports reset]
set_output_delay -clock P_CLK  -max 0.5  [get_ports {mem_data_in[7]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data_in[7]}]
set_output_delay -clock N_CLK  -max 0.5  -add_delay  [get_ports                \
{mem_data_in[7]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports              \
{mem_data_in[7]}]
set_output_delay -clock P_CLK  -max 0.5  [get_ports {mem_data_in[6]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data_in[6]}]
set_output_delay -clock N_CLK  -max 0.5  -add_delay  [get_ports                \
{mem_data_in[6]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports              \
{mem_data_in[6]}]
set_output_delay -clock P_CLK  -max 0.5  [get_ports {mem_data_in[5]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data_in[5]}]
set_output_delay -clock N_CLK  -max 0.5  -add_delay  [get_ports                \
{mem_data_in[5]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports              \
{mem_data_in[5]}]
set_output_delay -clock P_CLK  -max 0.5  [get_ports {mem_data_in[4]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data_in[4]}]
set_output_delay -clock N_CLK  -max 0.5  -add_delay  [get_ports                \
{mem_data_in[4]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports              \
{mem_data_in[4]}]
set_output_delay -clock P_CLK  -max 0.5  [get_ports {mem_data_in[3]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data_in[3]}]
set_output_delay -clock N_CLK  -max 0.5  -add_delay  [get_ports                \
{mem_data_in[3]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports              \
{mem_data_in[3]}]
set_output_delay -clock P_CLK  -max 0.5  [get_ports {mem_data_in[2]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data_in[2]}]
set_output_delay -clock N_CLK  -max 0.5  -add_delay  [get_ports                \
{mem_data_in[2]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports              \
{mem_data_in[2]}]
set_output_delay -clock P_CLK  -max 0.5  [get_ports {mem_data_in[1]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data_in[1]}]
set_output_delay -clock N_CLK  -max 0.5  -add_delay  [get_ports                \
{mem_data_in[1]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports              \
{mem_data_in[1]}]
set_output_delay -clock P_CLK  -max 0.5  [get_ports {mem_data_in[0]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data_in[0]}]
set_output_delay -clock N_CLK  -max 0.5  -add_delay  [get_ports                \
{mem_data_in[0]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports              \
{mem_data_in[0]}]
set_output_delay -clock P_CLK  -max 0.5  [get_ports {mem_data_out[7]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data_out[7]}]
set_output_delay -clock N_CLK  -max 0.5  -add_delay  [get_ports                \
{mem_data_out[7]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports              \
{mem_data_out[7]}]
set_output_delay -clock P_CLK  -max 0.5  [get_ports {mem_data_out[6]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data_out[6]}]
set_output_delay -clock N_CLK  -max 0.5  -add_delay  [get_ports                \
{mem_data_out[6]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports              \
{mem_data_out[6]}]
set_output_delay -clock P_CLK  -max 0.5  [get_ports {mem_data_out[5]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data_out[5]}]
set_output_delay -clock N_CLK  -max 0.5  -add_delay  [get_ports                \
{mem_data_out[5]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports              \
{mem_data_out[5]}]
set_output_delay -clock P_CLK  -max 0.5  [get_ports {mem_data_out[4]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data_out[4]}]
set_output_delay -clock N_CLK  -max 0.5  -add_delay  [get_ports                \
{mem_data_out[4]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports              \
{mem_data_out[4]}]
set_output_delay -clock P_CLK  -max 0.5  [get_ports {mem_data_out[3]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data_out[3]}]
set_output_delay -clock N_CLK  -max 0.5  -add_delay  [get_ports                \
{mem_data_out[3]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports              \
{mem_data_out[3]}]
set_output_delay -clock P_CLK  -max 0.5  [get_ports {mem_data_out[2]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data_out[2]}]
set_output_delay -clock N_CLK  -max 0.5  -add_delay  [get_ports                \
{mem_data_out[2]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports              \
{mem_data_out[2]}]
set_output_delay -clock P_CLK  -max 0.5  [get_ports {mem_data_out[1]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data_out[1]}]
set_output_delay -clock N_CLK  -max 0.5  -add_delay  [get_ports                \
{mem_data_out[1]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports              \
{mem_data_out[1]}]
set_output_delay -clock P_CLK  -max 0.5  [get_ports {mem_data_out[0]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data_out[0]}]
set_output_delay -clock N_CLK  -max 0.5  -add_delay  [get_ports                \
{mem_data_out[0]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports              \
{mem_data_out[0]}]
set_output_delay -clock P_CLK  -max 0.5  [get_ports {mem_data1[7]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data1[7]}]
set_output_delay -clock N_CLK  -max 0.5  -add_delay  [get_ports {mem_data1[7]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports              \
{mem_data1[7]}]
set_output_delay -clock P_CLK  -max 0.5  [get_ports {mem_data1[6]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data1[6]}]
set_output_delay -clock N_CLK  -max 0.5  -add_delay  [get_ports {mem_data1[6]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports              \
{mem_data1[6]}]
set_output_delay -clock P_CLK  -max 0.5  [get_ports {mem_data1[5]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data1[5]}]
set_output_delay -clock N_CLK  -max 0.5  -add_delay  [get_ports {mem_data1[5]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports              \
{mem_data1[5]}]
set_output_delay -clock P_CLK  -max 0.5  [get_ports {mem_data1[4]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data1[4]}]
set_output_delay -clock N_CLK  -max 0.5  -add_delay  [get_ports {mem_data1[4]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports              \
{mem_data1[4]}]
set_output_delay -clock P_CLK  -max 0.5  [get_ports {mem_data1[3]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data1[3]}]
set_output_delay -clock N_CLK  -max 0.5  -add_delay  [get_ports {mem_data1[3]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports              \
{mem_data1[3]}]
set_output_delay -clock P_CLK  -max 0.5  [get_ports {mem_data1[2]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data1[2]}]
set_output_delay -clock N_CLK  -max 0.5  -add_delay  [get_ports {mem_data1[2]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports              \
{mem_data1[2]}]
set_output_delay -clock P_CLK  -max 0.5  [get_ports {mem_data1[1]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data1[1]}]
set_output_delay -clock N_CLK  -max 0.5  -add_delay  [get_ports {mem_data1[1]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports              \
{mem_data1[1]}]
set_output_delay -clock P_CLK  -max 0.5  [get_ports {mem_data1[0]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data1[0]}]
set_output_delay -clock N_CLK  -max 0.5  -add_delay  [get_ports {mem_data1[0]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports              \
{mem_data1[0]}]
set_output_delay -clock P_CLK  -max 0.5  [get_ports {mem_data2[7]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data2[7]}]
set_output_delay -clock N_CLK  -max 0.5  -add_delay  [get_ports {mem_data2[7]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports              \
{mem_data2[7]}]
set_output_delay -clock P_CLK  -max 0.5  [get_ports {mem_data2[6]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data2[6]}]
set_output_delay -clock N_CLK  -max 0.5  -add_delay  [get_ports {mem_data2[6]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports              \
{mem_data2[6]}]
set_output_delay -clock P_CLK  -max 0.5  [get_ports {mem_data2[5]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data2[5]}]
set_output_delay -clock N_CLK  -max 0.5  -add_delay  [get_ports {mem_data2[5]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports              \
{mem_data2[5]}]
set_output_delay -clock P_CLK  -max 0.5  [get_ports {mem_data2[4]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data2[4]}]
set_output_delay -clock N_CLK  -max 0.5  -add_delay  [get_ports {mem_data2[4]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports              \
{mem_data2[4]}]
set_output_delay -clock P_CLK  -max 0.5  [get_ports {mem_data2[3]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data2[3]}]
set_output_delay -clock N_CLK  -max 0.5  -add_delay  [get_ports {mem_data2[3]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports              \
{mem_data2[3]}]
set_output_delay -clock P_CLK  -max 0.5  [get_ports {mem_data2[2]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data2[2]}]
set_output_delay -clock N_CLK  -max 0.5  -add_delay  [get_ports {mem_data2[2]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports              \
{mem_data2[2]}]
set_output_delay -clock P_CLK  -max 0.5  [get_ports {mem_data2[1]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data2[1]}]
set_output_delay -clock N_CLK  -max 0.5  -add_delay  [get_ports {mem_data2[1]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports              \
{mem_data2[1]}]
set_output_delay -clock P_CLK  -max 0.5  [get_ports {mem_data2[0]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data2[0]}]
set_output_delay -clock N_CLK  -max 0.5  -add_delay  [get_ports {mem_data2[0]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports              \
{mem_data2[0]}]
