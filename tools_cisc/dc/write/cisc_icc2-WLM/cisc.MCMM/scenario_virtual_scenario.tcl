if { [namespace current] != {::69CDF294} } { error {This script [file tail [info script]] should not be sourced directly}; }
###################################################################

# Created by write_script -format dctcl for scenario constraints on Thu Apr  2 \
13:37:40 2026

###################################################################

# Set the current_design #
current_design cisc


set_tlu_plus_files -max_tluplus                                                \
/home/user/Desktop/all_lab_student/tech/star_rcxt/saed32nm_1p9m_Cmax.tluplus   \
-min_tluplus                                                                   \
/home/user/Desktop/all_lab_student/tech/star_rcxt/saed32nm_1p9m_Cmin.tluplus   \
-tech2itf_map                                                                  \
/home/user/Desktop/all_lab_student/tech/star_rcxt/saed32nm_tf_itf_tluplus.map 
set_max_fanout 40 [current_design]
set_max_capacitance 5 [current_design]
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
set_switching_activity -period 1 -toggle_rate 0.000697266 -static_probability  \
0.999756 [get_pins {mem1/xn1_reg[3]/QN}]
set_switching_activity -period 1 -toggle_rate 0.000348633 -static_probability  \
1 [get_pins R_0/QN]
set_switching_activity -period 1 -toggle_rate 0.0398967 -static_probability    \
0.733917 [get_pins {top_mc1/mdr1/mdr_out_reg[4]/QN}]
set_switching_activity -period 1 -toggle_rate 0.0398967 -static_probability    \
0.733917 [get_pins {top_mc1/mdr1/mdr_out_reg[3]/QN}]
set_switching_activity -period 1 -toggle_rate 0.0447557 -static_probability    \
0.83403 [get_pins {top_mc1/mdr1/mdr_out_reg[7]/QN}]
set_switching_activity -period 1 -toggle_rate 0.0356477 -static_probability    \
0.76004 [get_pins {top_mc1/acc1/acc_out_reg[3]/QN}]
set_switching_activity -period 1 -toggle_rate 0.0398749 -static_probability    \
0.850967 [get_pins {top_mc1/acc1/acc_out_reg[7]/QN}]
set_switching_activity -period 1 -toggle_rate 0.0356477 -static_probability    \
0.76004 [get_pins {top_mc1/acc1/acc_out_reg[4]/QN}]
set_switching_activity -period 1 -toggle_rate 0.00492444 -static_probability   \
0.98259 [get_pins {top_mc1/acc1/acc_out_reg[6]/QN}]
set_switching_activity -period 1 -toggle_rate 0.0770696 -static_probability    \
0.790329 [get_pins {mem1/mem_data2_reg[5]/QN}]
set_switching_activity -period 1 -toggle_rate 0.0854368 -static_probability    \
0.726822 [get_pins {mem1/mem_data2_reg[7]/QN}]
set_switching_activity -period 1 -toggle_rate 0.115485 -static_probability     \
0.633759 [get_pins {mem1/mem_data2_reg[3]/QN}]
set_switching_activity -period 1 -toggle_rate 0.115267 -static_probability     \
0.634064 [get_pins {mem1/mem_data2_reg[4]/QN}]
set_switching_activity -period 1 -toggle_rate 0.0398313 -static_probability    \
0.847015 [get_pins {top_mc1/acc1/acc_out_reg[1]/QN}]
set_switching_activity -period 1 -toggle_rate 0.117271 -static_probability     \
0.639908 [get_pins {mem1/mem_data2_reg[1]/QN}]
set_switching_activity -period 1 -toggle_rate 0.0983362 -static_probability    \
0.709259 [get_pins {mem1/mem_data2_reg[0]/QN}]
set_switching_activity -period 1 -toggle_rate 0.106202 -static_probability     \
0.694122 [get_pins {mem1/mem_data2_reg[2]/QN}]
set_switching_activity -period 1 -toggle_rate 0.0557595 -static_probability    \
0.845413 [get_pins {mem1/mem_data2_reg[6]/QN}]
set_switching_activity -period 1 -toggle_rate 0.0356913 -static_probability    \
0.772232 [get_pins {top_mc1/acc1/acc_out_reg[2]/QN}]
set_switching_activity -period 1 -toggle_rate 0.000697266 -static_probability  \
0.999756 [get_pins {mem1/xn1_reg[2]/QN}]
set_switching_activity -period 1 -toggle_rate 0.000697266 -static_probability  \
0.999756 [get_pins {mem1/xn1_reg[4]/QN}]
set_switching_activity -period 1 -toggle_rate 0.0398967 -static_probability    \
0.733917 [get_pins {top_mc1/mdr1/mdr_out_reg[1]/QN}]
set_switching_activity -period 1 -toggle_rate 0.0198067 -static_probability    \
0.884476 [get_pins {top_mc1/mdr1/mdr_out_reg[6]/QN}]
set_switching_activity -period 1 -toggle_rate 0.0711647 -static_probability    \
0.501419 [get_pins mem1/temp_reg/QN]
set_switching_activity -period 1 -toggle_rate 0.042141 -static_probability     \
0.84848 [get_pins {top_mc1/mdr1/mdr_out_reg[5]/QN}]
set_switching_activity -period 1 -toggle_rate 0.000348633 -static_probability  \
1 [get_pins R_2/QN]
set_switching_activity -period 1 -toggle_rate 0.0360835 -static_probability    \
0.782104 [get_pins {top_mc1/acc1/acc_out_reg[0]/QN}]
set_switching_activity -period 1 -toggle_rate 0.0855458 -static_probability    \
0.766205 [get_pins {top_mc1/ir1/ir_out_reg[3]/QN}]
set_switching_activity -period 1 -toggle_rate 0.0215717 -static_probability    \
0.905731 [get_pins {top_mc1/pc_logic1/pc_out_reg[1]/QN}]
set_switching_activity -period 1 -toggle_rate 0.0792268 -static_probability    \
0.807693 [get_pins {top_mc1/ir1/ir_out_reg[2]/QN}]
set_switching_activity -period 1 -toggle_rate 0.0554544 -static_probability    \
0.822479 [get_pins {top_mc1/pc_logic1/pc_out_reg[0]/QN}]
set_switching_activity -period 1 -toggle_rate 0.0632333 -static_probability    \
0.824142 [get_pins {top_mc1/ir1/ir_out_reg[7]/QN}]
set_switching_activity -period 1 -toggle_rate 0.285661 -static_probability     \
0.804977 [get_pins {top_mc1/state1/state_out_reg[0]/QN}]
set_switching_activity -period 1 -toggle_rate 0.0010459 -static_probability    \
0.995758 [get_pins {mem1/n_reg[4]/QN}]
set_switching_activity -period 1 -toggle_rate 0.00965277 -static_probability   \
0.883041 [get_pins {mem1/tmp_reg[4]/QN}]
set_switching_activity -period 1 -toggle_rate 0.0010459 -static_probability    \
0.995758 [get_pins {mem1/n_reg[3]/QN}]
set_switching_activity -period 1 -toggle_rate 0.00965277 -static_probability   \
0.883041 [get_pins {mem1/tmp_reg[3]/QN}]
set_switching_activity -period 1 -toggle_rate 0.0010459 -static_probability    \
0.995758 [get_pins {mem1/n_reg[6]/QN}]
set_switching_activity -period 1 -toggle_rate 0.000697266 -static_probability  \
0.999756 [get_pins {mem1/tmp_reg[6]/QN}]
set_switching_activity -period 1 -toggle_rate 0.000697266 -static_probability  \
0.999756 [get_pins {mem1/n_reg[5]/QN}]
set_switching_activity -period 1 -toggle_rate 0.000697266 -static_probability  \
0.999756 [get_pins {mem1/tmp_reg[5]/QN}]
set_switching_activity -period 1 -toggle_rate 0.000697266 -static_probability  \
0.999756 [get_pins {mem1/n_reg[2]/QN}]
set_switching_activity -period 1 -toggle_rate 0.00965277 -static_probability   \
0.883041 [get_pins {mem1/tmp_reg[2]/QN}]
set_switching_activity -period 1 -toggle_rate 0.0010459 -static_probability    \
0.995758 [get_pins {mem1/n_reg[1]/QN}]
set_switching_activity -period 1 -toggle_rate 0.000697266 -static_probability  \
0.999756 [get_pins {mem1/tmp_reg[1]/QN}]
set_switching_activity -period 1 -toggle_rate 0.000697266 -static_probability  \
0.999756 [get_pins {mem1/n_reg[7]/QN}]
set_switching_activity -period 1 -toggle_rate 0.000697266 -static_probability  \
0.999756 [get_pins {mem1/tmp_reg[7]/QN}]
set_switching_activity -period 1 -toggle_rate 0.00965277 -static_probability   \
0.883041 [get_pins {mem1/tmp_reg[0]/QN}]
set_switching_activity -period 1 -toggle_rate 0.0010459 -static_probability    \
0.995758 [get_pins {mem1/n_reg[0]/QN}]
set_switching_activity -period 1 -toggle_rate 0.000697266 -static_probability  \
0.999756 [get_pins {mem1/last_n_reg[7]/QN}]
set_switching_activity -period 1 -toggle_rate 0.000697266 -static_probability  \
0.999756 [get_pins {mem1/last_n_reg[6]/QN}]
set_switching_activity -period 1 -toggle_rate 0.000697266 -static_probability  \
0.999756 [get_pins {mem1/last_n_reg[5]/QN}]
set_switching_activity -period 1 -toggle_rate 0.000697266 -static_probability  \
0.999756 [get_pins {mem1/last_n_reg[4]/QN}]
set_switching_activity -period 1 -toggle_rate 0.000740845 -static_probability  \
0.00561523 [get_pins {mem1/last_n_reg[3]/QN}]
set_switching_activity -period 1 -toggle_rate 0.000697266 -static_probability  \
0.999756 [get_pins {mem1/last_n_reg[2]/QN}]
set_switching_activity -period 1 -toggle_rate 0.000740845 -static_probability  \
0.00561523 [get_pins {mem1/last_n_reg[1]/QN}]
set_switching_activity -period 1 -toggle_rate 0.000697266 -static_probability  \
0.999756 [get_pins {mem1/last_n_reg[0]/QN}]
set_switching_activity -period 1 -toggle_rate 0.000697266 -static_probability  \
0.999756 [get_pins {mem1/one_reg[7]/QN}]
set_switching_activity -period 1 -toggle_rate 0.000697266 -static_probability  \
0.999756 [get_pins {mem1/one_reg[6]/QN}]
set_switching_activity -period 1 -toggle_rate 0.000697266 -static_probability  \
0.999756 [get_pins {mem1/one_reg[5]/QN}]
set_switching_activity -period 1 -toggle_rate 0.000697266 -static_probability  \
0.999756 [get_pins {mem1/one_reg[4]/QN}]
set_switching_activity -period 1 -toggle_rate 0.000697266 -static_probability  \
0.999756 [get_pins {mem1/one_reg[3]/QN}]
set_switching_activity -period 1 -toggle_rate 0.000697266 -static_probability  \
0.999756 [get_pins {mem1/one_reg[2]/QN}]
set_switching_activity -period 1 -toggle_rate 0.000697266 -static_probability  \
0.999756 [get_pins {mem1/one_reg[1]/QN}]
set_switching_activity -period 1 -toggle_rate 0.000740845 -static_probability  \
0.00561523 [get_pins {mem1/one_reg[0]/QN}]
set_switching_activity -period 1 -toggle_rate 0.000697266 -static_probability  \
0.999756 [get_pins {mem1/xn1_reg[7]/QN}]
set_switching_activity -period 1 -toggle_rate 0.000697266 -static_probability  \
0.999756 [get_pins {mem1/xn1_reg[6]/QN}]
set_switching_activity -period 1 -toggle_rate 0.000697266 -static_probability  \
0.999756 [get_pins {mem1/xn1_reg[5]/QN}]
set_switching_activity -period 1 -toggle_rate 0.000697266 -static_probability  \
0.999756 [get_pins {mem1/xn1_reg[1]/QN}]
set_switching_activity -period 1 -toggle_rate 0.000740845 -static_probability  \
0.00561523 [get_pins {mem1/xn1_reg[0]/QN}]
set_switching_activity -period 1 -toggle_rate 0.00156885 -static_probability   \
0.988068 [get_pins {mem1/xn_reg[7]/QN}]
set_switching_activity -period 1 -toggle_rate 0.000697266 -static_probability  \
0.999756 [get_pins {mem1/xn_reg[6]/QN}]
set_switching_activity -period 1 -toggle_rate 0.00156885 -static_probability   \
0.988068 [get_pins {mem1/xn_reg[5]/QN}]
set_switching_activity -period 1 -toggle_rate 0.00156885 -static_probability   \
0.988068 [get_pins {mem1/xn_reg[4]/QN}]
set_switching_activity -period 1 -toggle_rate 0.00156885 -static_probability   \
0.988068 [get_pins {mem1/xn_reg[3]/QN}]
set_switching_activity -period 1 -toggle_rate 0.000697266 -static_probability  \
0.999756 [get_pins {mem1/xn_reg[2]/QN}]
set_switching_activity -period 1 -toggle_rate 0.00156885 -static_probability   \
0.988068 [get_pins {mem1/xn_reg[1]/QN}]
set_switching_activity -period 1 -toggle_rate 0.00161243 -static_probability   \
0.0173035 [get_pins {mem1/xn_reg[0]/QN}]
create_clock [get_ports clk]  -name CLK  -period 1.40056  -waveform {0 0.70028}
set_clock_latency 0.15  [get_clocks CLK]
set_clock_latency -source 0.1  [get_clocks CLK]
set_clock_uncertainty -setup 0.04  [get_clocks CLK]
set_clock_uncertainty -hold 0.02  [get_clocks CLK]
set_clock_transition -max -rise 0.14 [get_clocks CLK]
set_clock_transition -max -fall 0.14 [get_clocks CLK]
set_clock_transition -min -rise 0.14 [get_clocks CLK]
set_clock_transition -min -fall 0.14 [get_clocks CLK]
create_generated_clock [get_pins clk_gen1/p_clk]  -name P_CLK  -source         \
[get_ports clk]  -divide_by 1
set_clock_latency 0.15  [get_clocks P_CLK]
set_clock_uncertainty -setup 0.04  [get_clocks P_CLK]
set_clock_uncertainty -hold 0.02  [get_clocks P_CLK]
create_generated_clock [get_pins clk_gen1/n_clk]  -name N_CLK  -source         \
[get_ports clk]  -divide_by 1  -invert
set_clock_latency 0.15  [get_clocks N_CLK]
set_clock_uncertainty -setup 0.04  [get_clocks N_CLK]
set_clock_uncertainty -hold 0.02  [get_clocks N_CLK]
group_path -critical_range 0.14  -name CLK  -to [get_clocks CLK]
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
group_path -critical_range 0.14  -name N_CLK  -to [get_clocks N_CLK]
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
group_path -critical_range 0.14  -name P_CLK  -to [get_clocks P_CLK]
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
set_input_delay -clock P_CLK  -max 0.30056  [get_ports reset]
set_input_delay -clock P_CLK  -min 0.02  [get_ports reset]
set_input_delay -clock N_CLK  -max 0.30056  -add_delay  [get_ports reset]
set_input_delay -clock N_CLK  -min 0.02  -add_delay  [get_ports reset]
set_output_delay -clock P_CLK  -max 0.50056  [get_ports {mem_data_in[7]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data_in[7]}]
set_output_delay -clock N_CLK  -max 0.50056  -add_delay  [get_ports            \
{mem_data_in[7]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports              \
{mem_data_in[7]}]
set_output_delay -clock P_CLK  -max 0.50056  [get_ports {mem_data_in[6]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data_in[6]}]
set_output_delay -clock N_CLK  -max 0.50056  -add_delay  [get_ports            \
{mem_data_in[6]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports              \
{mem_data_in[6]}]
set_output_delay -clock P_CLK  -max 0.50056  [get_ports {mem_data_in[5]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data_in[5]}]
set_output_delay -clock N_CLK  -max 0.50056  -add_delay  [get_ports            \
{mem_data_in[5]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports              \
{mem_data_in[5]}]
set_output_delay -clock P_CLK  -max 0.50056  [get_ports {mem_data_in[4]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data_in[4]}]
set_output_delay -clock N_CLK  -max 0.50056  -add_delay  [get_ports            \
{mem_data_in[4]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports              \
{mem_data_in[4]}]
set_output_delay -clock P_CLK  -max 0.50056  [get_ports {mem_data_in[3]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data_in[3]}]
set_output_delay -clock N_CLK  -max 0.50056  -add_delay  [get_ports            \
{mem_data_in[3]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports              \
{mem_data_in[3]}]
set_output_delay -clock P_CLK  -max 0.50056  [get_ports {mem_data_in[2]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data_in[2]}]
set_output_delay -clock N_CLK  -max 0.50056  -add_delay  [get_ports            \
{mem_data_in[2]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports              \
{mem_data_in[2]}]
set_output_delay -clock P_CLK  -max 0.50056  [get_ports {mem_data_in[1]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data_in[1]}]
set_output_delay -clock N_CLK  -max 0.50056  -add_delay  [get_ports            \
{mem_data_in[1]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports              \
{mem_data_in[1]}]
set_output_delay -clock P_CLK  -max 0.50056  [get_ports {mem_data_in[0]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data_in[0]}]
set_output_delay -clock N_CLK  -max 0.50056  -add_delay  [get_ports            \
{mem_data_in[0]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports              \
{mem_data_in[0]}]
set_output_delay -clock P_CLK  -max 0.50056  [get_ports {mem_data_out[7]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data_out[7]}]
set_output_delay -clock N_CLK  -max 0.50056  -add_delay  [get_ports            \
{mem_data_out[7]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports              \
{mem_data_out[7]}]
set_output_delay -clock P_CLK  -max 0.50056  [get_ports {mem_data_out[6]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data_out[6]}]
set_output_delay -clock N_CLK  -max 0.50056  -add_delay  [get_ports            \
{mem_data_out[6]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports              \
{mem_data_out[6]}]
set_output_delay -clock P_CLK  -max 0.50056  [get_ports {mem_data_out[5]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data_out[5]}]
set_output_delay -clock N_CLK  -max 0.50056  -add_delay  [get_ports            \
{mem_data_out[5]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports              \
{mem_data_out[5]}]
set_output_delay -clock P_CLK  -max 0.50056  [get_ports {mem_data_out[4]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data_out[4]}]
set_output_delay -clock N_CLK  -max 0.50056  -add_delay  [get_ports            \
{mem_data_out[4]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports              \
{mem_data_out[4]}]
set_output_delay -clock P_CLK  -max 0.50056  [get_ports {mem_data_out[3]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data_out[3]}]
set_output_delay -clock N_CLK  -max 0.50056  -add_delay  [get_ports            \
{mem_data_out[3]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports              \
{mem_data_out[3]}]
set_output_delay -clock P_CLK  -max 0.50056  [get_ports {mem_data_out[2]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data_out[2]}]
set_output_delay -clock N_CLK  -max 0.50056  -add_delay  [get_ports            \
{mem_data_out[2]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports              \
{mem_data_out[2]}]
set_output_delay -clock P_CLK  -max 0.50056  [get_ports {mem_data_out[1]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data_out[1]}]
set_output_delay -clock N_CLK  -max 0.50056  -add_delay  [get_ports            \
{mem_data_out[1]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports              \
{mem_data_out[1]}]
set_output_delay -clock P_CLK  -max 0.50056  [get_ports {mem_data_out[0]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data_out[0]}]
set_output_delay -clock N_CLK  -max 0.50056  -add_delay  [get_ports            \
{mem_data_out[0]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports              \
{mem_data_out[0]}]
set_output_delay -clock P_CLK  -max 0.50056  [get_ports {mem_data1[7]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data1[7]}]
set_output_delay -clock N_CLK  -max 0.50056  -add_delay  [get_ports            \
{mem_data1[7]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports              \
{mem_data1[7]}]
set_output_delay -clock P_CLK  -max 0.50056  [get_ports {mem_data1[6]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data1[6]}]
set_output_delay -clock N_CLK  -max 0.50056  -add_delay  [get_ports            \
{mem_data1[6]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports              \
{mem_data1[6]}]
set_output_delay -clock P_CLK  -max 0.50056  [get_ports {mem_data1[5]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data1[5]}]
set_output_delay -clock N_CLK  -max 0.50056  -add_delay  [get_ports            \
{mem_data1[5]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports              \
{mem_data1[5]}]
set_output_delay -clock P_CLK  -max 0.50056  [get_ports {mem_data1[4]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data1[4]}]
set_output_delay -clock N_CLK  -max 0.50056  -add_delay  [get_ports            \
{mem_data1[4]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports              \
{mem_data1[4]}]
set_output_delay -clock P_CLK  -max 0.50056  [get_ports {mem_data1[3]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data1[3]}]
set_output_delay -clock N_CLK  -max 0.50056  -add_delay  [get_ports            \
{mem_data1[3]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports              \
{mem_data1[3]}]
set_output_delay -clock P_CLK  -max 0.50056  [get_ports {mem_data1[2]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data1[2]}]
set_output_delay -clock N_CLK  -max 0.50056  -add_delay  [get_ports            \
{mem_data1[2]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports              \
{mem_data1[2]}]
set_output_delay -clock P_CLK  -max 0.50056  [get_ports {mem_data1[1]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data1[1]}]
set_output_delay -clock N_CLK  -max 0.50056  -add_delay  [get_ports            \
{mem_data1[1]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports              \
{mem_data1[1]}]
set_output_delay -clock P_CLK  -max 0.50056  [get_ports {mem_data1[0]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data1[0]}]
set_output_delay -clock N_CLK  -max 0.50056  -add_delay  [get_ports            \
{mem_data1[0]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports              \
{mem_data1[0]}]
set_output_delay -clock P_CLK  -max 0.50056  [get_ports {mem_data2[7]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data2[7]}]
set_output_delay -clock N_CLK  -max 0.50056  -add_delay  [get_ports            \
{mem_data2[7]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports              \
{mem_data2[7]}]
set_output_delay -clock P_CLK  -max 0.50056  [get_ports {mem_data2[6]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data2[6]}]
set_output_delay -clock N_CLK  -max 0.50056  -add_delay  [get_ports            \
{mem_data2[6]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports              \
{mem_data2[6]}]
set_output_delay -clock P_CLK  -max 0.50056  [get_ports {mem_data2[5]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data2[5]}]
set_output_delay -clock N_CLK  -max 0.50056  -add_delay  [get_ports            \
{mem_data2[5]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports              \
{mem_data2[5]}]
set_output_delay -clock P_CLK  -max 0.50056  [get_ports {mem_data2[4]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data2[4]}]
set_output_delay -clock N_CLK  -max 0.50056  -add_delay  [get_ports            \
{mem_data2[4]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports              \
{mem_data2[4]}]
set_output_delay -clock P_CLK  -max 0.50056  [get_ports {mem_data2[3]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data2[3]}]
set_output_delay -clock N_CLK  -max 0.50056  -add_delay  [get_ports            \
{mem_data2[3]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports              \
{mem_data2[3]}]
set_output_delay -clock P_CLK  -max 0.50056  [get_ports {mem_data2[2]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data2[2]}]
set_output_delay -clock N_CLK  -max 0.50056  -add_delay  [get_ports            \
{mem_data2[2]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports              \
{mem_data2[2]}]
set_output_delay -clock P_CLK  -max 0.50056  [get_ports {mem_data2[1]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data2[1]}]
set_output_delay -clock N_CLK  -max 0.50056  -add_delay  [get_ports            \
{mem_data2[1]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports              \
{mem_data2[1]}]
set_output_delay -clock P_CLK  -max 0.50056  [get_ports {mem_data2[0]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data2[0]}]
set_output_delay -clock N_CLK  -max 0.50056  -add_delay  [get_ports            \
{mem_data2[0]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports              \
{mem_data2[0]}]
