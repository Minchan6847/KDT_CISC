if { [namespace current] != {::69DDBC4A} } { error {This script [file tail [info script]] should not be sourced directly}; }
###################################################################

# Created by write_script -format dctcl for scenario constraints on Tue Apr 14 \
13:02:18 2026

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
set_switching_activity -period 1 -toggle_rate 0.055869 -static_probability     \
0.845627 [get_pins {mem1/mem_data2_reg[6]/QN}]
set_switching_activity -period 1 -toggle_rate 0.0769697 -static_probability    \
0.78978 [get_pins {mem1/mem_data2_reg[5]/QN}]
set_switching_activity -period 1 -toggle_rate 0.098114 -static_probability     \
0.70871 [get_pins {mem1/mem_data2_reg[0]/QN}]
set_switching_activity -period 1 -toggle_rate 0.117013 -static_probability     \
0.639984 [get_pins {mem1/mem_data2_reg[1]/QN}]
set_switching_activity -period 1 -toggle_rate 0.0864083 -static_probability    \
0.772491 [get_pins {top_mc1/ir1/ir_out_reg[1]/QN}]
set_switching_activity -period 1 -toggle_rate 0.0554766 -static_probability    \
0.822418 [get_pins {top_mc1/pc_logic1/pc_out_reg[0]/QN}]
set_switching_activity -period 1 -toggle_rate 0.0215803 -static_probability    \
0.90567 [get_pins {top_mc1/pc_logic1/pc_out_reg[1]/QN}]
set_switching_activity -period 1 -toggle_rate 0.199171 -static_probability     \
0.18161 [get_pins {top_mc1/state1/state_out_reg[1]_rep1/Q}]
set_switching_activity -period 1 -toggle_rate 0.0447301 -static_probability    \
0.832672 [get_pins {top_mc1/mdr1/mdr_out_reg[7]/QN}]
set_switching_activity -period 1 -toggle_rate 0.0198582 -static_probability    \
0.884766 [get_pins {top_mc1/mdr1/mdr_out_reg[6]/QN}]
set_switching_activity -period 1 -toggle_rate 0.0399126 -static_probability    \
0.733765 [get_pins {top_mc1/mdr1/mdr_out_reg[4]/QN}]
set_switching_activity -period 1 -toggle_rate 0.0712803 -static_probability    \
0.768585 [get_pins {top_mc1/ir1/ir_out_reg[0]/QN}]
set_switching_activity -period 1 -toggle_rate 0.0856236 -static_probability    \
0.766342 [get_pins {top_mc1/ir1/ir_out_reg[4]/QN}]
set_switching_activity -period 1 -toggle_rate 0.0791713 -static_probability    \
0.807556 [get_pins {top_mc1/ir1/ir_out_reg[2]/QN}]
set_switching_activity -period 1 -toggle_rate 0.000348772 -static_probability  \
1 [get_pins {top_mc1/pc_logic1/pc_out_reg[4]/QN}]
set_switching_activity -period 1 -toggle_rate 0.0714111 -static_probability    \
0.498581 [get_pins R_0/QN]
set_switching_activity -period 1 -toggle_rate 0.115182 -static_probability     \
0.633423 [get_pins {mem1/mem_data2_reg[3]/QN}]
set_switching_activity -period 1 -toggle_rate 0.105809 -static_probability     \
0.693832 [get_pins {mem1/mem_data2_reg[2]/QN}]
set_switching_activity -period 1 -toggle_rate 0.114964 -static_probability     \
0.633728 [get_pins {mem1/mem_data2_reg[4]/QN}]
set_switching_activity -period 1 -toggle_rate 0.0853402 -static_probability    \
0.725845 [get_pins {mem1/mem_data2_reg[7]/QN}]
set_switching_activity -period 1 -toggle_rate 0.040414 -static_probability     \
0.856476 [get_pins {top_mc1/mdr1/mdr_out_reg[0]_rep1/QN}]
set_switching_activity -period 1 -toggle_rate 0.0359236 -static_probability    \
0.784286 [get_pins {top_mc1/acc1/acc_out_reg[0]_rep1/QN}]
set_switching_activity -period 1 -toggle_rate 0.0711932 -static_probability    \
0.501419 [get_pins mem1/temp_reg/QN]
set_switching_activity -period 1 -toggle_rate 0.0728934 -static_probability    \
0.736145 [get_pins R_5/QN]
set_switching_activity -period 1 -toggle_rate 0.0714111 -static_probability    \
0.498581 [get_pins R_4/QN]
set_switching_activity -period 1 -toggle_rate 0.0592041 -static_probability    \
0.0402832 [get_pins R_3/QN]
set_switching_activity -period 1 -toggle_rate 0.000348772 -static_probability  \
1 [get_pins R_2/QN]
set_switching_activity -period 1 -toggle_rate 0.000697545 -static_probability  \
0.999756 [get_pins {mem1/xn_reg[2]/QN}]
set_switching_activity -period 1 -toggle_rate 0.00948225 -static_probability   \
0.884354 [get_pins {mem1/tmp_reg[2]/QN}]
set_switching_activity -period 1 -toggle_rate 0.000697545 -static_probability  \
0.999756 [get_pins {mem1/one_reg[2]/QN}]
set_switching_activity -period 1 -toggle_rate 0.000697545 -static_probability  \
0.999756 [get_pins {mem1/last_n_reg[2]/QN}]
set_switching_activity -period 1 -toggle_rate 0.000697545 -static_probability  \
0.999756 [get_pins {mem1/n_reg[2]/QN}]
set_switching_activity -period 1 -toggle_rate 0.000697545 -static_probability  \
0.999756 [get_pins {mem1/xn1_reg[2]/QN}]
set_switching_activity -period 1 -toggle_rate 0.000697545 -static_probability  \
0.999756 [get_pins {mem1/xn_reg[6]/QN}]
set_switching_activity -period 1 -toggle_rate 0.000697545 -static_probability  \
0.999756 [get_pins {mem1/tmp_reg[6]/QN}]
set_switching_activity -period 1 -toggle_rate 0.000697545 -static_probability  \
0.999756 [get_pins {mem1/one_reg[6]/QN}]
set_switching_activity -period 1 -toggle_rate 0.000697545 -static_probability  \
0.999756 [get_pins {mem1/last_n_reg[6]/QN}]
set_switching_activity -period 1 -toggle_rate 0.00104632 -static_probability   \
0.995758 [get_pins {mem1/n_reg[6]/QN}]
set_switching_activity -period 1 -toggle_rate 0.000697545 -static_probability  \
0.999756 [get_pins {mem1/xn1_reg[6]/QN}]
set_switching_activity -period 1 -toggle_rate 0.00174386 -static_probability   \
0.986633 [get_pins {mem1/xn_reg[5]/QN}]
set_switching_activity -period 1 -toggle_rate 0.000697545 -static_probability  \
0.999756 [get_pins {mem1/tmp_reg[5]/QN}]
set_switching_activity -period 1 -toggle_rate 0.000697545 -static_probability  \
0.999756 [get_pins {mem1/one_reg[5]/QN}]
set_switching_activity -period 1 -toggle_rate 0.000697545 -static_probability  \
0.999756 [get_pins {mem1/last_n_reg[5]/QN}]
set_switching_activity -period 1 -toggle_rate 0.000697545 -static_probability  \
0.999756 [get_pins {mem1/n_reg[5]/QN}]
set_switching_activity -period 1 -toggle_rate 0.000697545 -static_probability  \
0.999756 [get_pins {mem1/xn1_reg[5]/QN}]
set_switching_activity -period 1 -toggle_rate 0.00174386 -static_probability   \
0.986633 [get_pins {mem1/xn_reg[1]/QN}]
set_switching_activity -period 1 -toggle_rate 0.000697545 -static_probability  \
0.999756 [get_pins {mem1/tmp_reg[1]/QN}]
set_switching_activity -period 1 -toggle_rate 0.000697545 -static_probability  \
0.999756 [get_pins {mem1/one_reg[1]/QN}]
set_switching_activity -period 1 -toggle_rate 0.00104632 -static_probability   \
0.995758 [get_pins {mem1/n_reg[1]/QN}]
set_switching_activity -period 1 -toggle_rate 0.000697545 -static_probability  \
0.999756 [get_pins {mem1/xn1_reg[1]/QN}]
set_switching_activity -period 1 -toggle_rate 0.000741141 -static_probability  \
0.00561523 [get_pins {mem1/last_n_reg[1]/QN}]
set_switching_activity -period 1 -toggle_rate 0.00174386 -static_probability   \
0.986633 [get_pins {mem1/xn_reg[4]/QN}]
set_switching_activity -period 1 -toggle_rate 0.00948225 -static_probability   \
0.884354 [get_pins {mem1/tmp_reg[4]/QN}]
set_switching_activity -period 1 -toggle_rate 0.000697545 -static_probability  \
0.999756 [get_pins {mem1/one_reg[4]/QN}]
set_switching_activity -period 1 -toggle_rate 0.000697545 -static_probability  \
0.999756 [get_pins {mem1/last_n_reg[4]/QN}]
set_switching_activity -period 1 -toggle_rate 0.00104632 -static_probability   \
0.995758 [get_pins {mem1/n_reg[4]/QN}]
set_switching_activity -period 1 -toggle_rate 0.000697545 -static_probability  \
0.999756 [get_pins {mem1/xn1_reg[4]/QN}]
set_switching_activity -period 1 -toggle_rate 0.00174386 -static_probability   \
0.986633 [get_pins {mem1/xn_reg[3]/QN}]
set_switching_activity -period 1 -toggle_rate 0.00948225 -static_probability   \
0.884354 [get_pins {mem1/tmp_reg[3]/QN}]
set_switching_activity -period 1 -toggle_rate 0.000697545 -static_probability  \
0.999756 [get_pins {mem1/one_reg[3]/QN}]
set_switching_activity -period 1 -toggle_rate 0.00104632 -static_probability   \
0.995758 [get_pins {mem1/n_reg[3]/QN}]
set_switching_activity -period 1 -toggle_rate 0.000697545 -static_probability  \
0.999756 [get_pins {mem1/xn1_reg[3]/QN}]
set_switching_activity -period 1 -toggle_rate 0.000741141 -static_probability  \
0.00561523 [get_pins {mem1/last_n_reg[3]/QN}]
set_switching_activity -period 1 -toggle_rate 0.000697545 -static_probability  \
0.999756 [get_pins {mem1/n_reg[7]/QN}]
set_switching_activity -period 1 -toggle_rate 0.00104632 -static_probability   \
0.995758 [get_pins {mem1/n_reg[0]/QN}]
set_switching_activity -period 1 -toggle_rate 0.000697545 -static_probability  \
0.999756 [get_pins {mem1/last_n_reg[7]/QN}]
set_switching_activity -period 1 -toggle_rate 0.000697545 -static_probability  \
0.999756 [get_pins {mem1/last_n_reg[0]/QN}]
set_switching_activity -period 1 -toggle_rate 0.00174386 -static_probability   \
0.986633 [get_pins {mem1/xn_reg[7]/QN}]
set_switching_activity -period 1 -toggle_rate 0.000697545 -static_probability  \
0.999756 [get_pins {mem1/tmp_reg[7]/QN}]
set_switching_activity -period 1 -toggle_rate 0.00948225 -static_probability   \
0.884354 [get_pins {mem1/tmp_reg[0]/QN}]
set_switching_activity -period 1 -toggle_rate 0.000697545 -static_probability  \
0.999756 [get_pins {mem1/one_reg[7]/QN}]
set_switching_activity -period 1 -toggle_rate 0.000741141 -static_probability  \
0.00561523 [get_pins {mem1/one_reg[0]/QN}]
set_switching_activity -period 1 -toggle_rate 0.000697545 -static_probability  \
0.999756 [get_pins {mem1/xn1_reg[7]/QN}]
set_switching_activity -period 1 -toggle_rate 0.000741141 -static_probability  \
0.00561523 [get_pins {mem1/xn1_reg[0]/QN}]
set_switching_activity -period 1 -toggle_rate 0.00178746 -static_probability   \
0.0187378 [get_pins {mem1/xn_reg[0]/QN}]
set_switching_activity -period 1 -toggle_rate 0.0357056 -static_probability    \
0.773621 [get_pins {top_mc1/acc1/acc_out_reg[2]/QN}]
set_switching_activity -period 1 -toggle_rate 0.0399126 -static_probability    \
0.747955 [get_pins {top_mc1/mdr1/mdr_out_reg[2]/QN}]
set_switching_activity -period 1 -toggle_rate 0.00514439 -static_probability   \
0.981491 [get_pins {top_mc1/acc1/acc_out_reg[6]/QN}]
set_switching_activity -period 1 -toggle_rate 0.0376238 -static_probability    \
0.863266 [get_pins {top_mc1/acc1/acc_out_reg[5]/QN}]
set_switching_activity -period 1 -toggle_rate 0.0421579 -static_probability    \
0.848038 [get_pins {top_mc1/mdr1/mdr_out_reg[5]/QN}]
set_switching_activity -period 1 -toggle_rate 0.0398036 -static_probability    \
0.845596 [get_pins {top_mc1/acc1/acc_out_reg[1]/QN}]
set_switching_activity -period 1 -toggle_rate 0.0399126 -static_probability    \
0.733765 [get_pins {top_mc1/mdr1/mdr_out_reg[1]/QN}]
set_switching_activity -period 1 -toggle_rate 0.035662 -static_probability     \
0.759888 [get_pins {top_mc1/acc1/acc_out_reg[4]/QN}]
set_switching_activity -period 1 -toggle_rate 0.035662 -static_probability     \
0.759888 [get_pins {top_mc1/acc1/acc_out_reg[3]/QN}]
set_switching_activity -period 1 -toggle_rate 0.0399126 -static_probability    \
0.733765 [get_pins {top_mc1/mdr1/mdr_out_reg[3]/QN}]
set_switching_activity -period 1 -toggle_rate 0.00117711 -static_probability   \
0.994354 [get_pins {top_mc1/pc_logic1/pc_out_reg[3]/QN}]
set_switching_activity -period 1 -toggle_rate 0.0856236 -static_probability    \
0.766052 [get_pins {top_mc1/ir1/ir_out_reg[3]/QN}]
set_switching_activity -period 1 -toggle_rate 0.0398472 -static_probability    \
0.849701 [get_pins {top_mc1/acc1/acc_out_reg[7]/QN}]
set_switching_activity -period 1 -toggle_rate 0.0359236 -static_probability    \
0.784286 [get_pins {top_mc1/acc1/acc_out_reg[0]/QN}]
set_switching_activity -period 1 -toggle_rate 0.040414 -static_probability     \
0.856476 [get_pins {top_mc1/mdr1/mdr_out_reg[0]/QN}]
create_clock [get_ports clk]  -name CLK  -period 1.4  -waveform {0 0.7}
set_clock_latency 0.15  [get_clocks CLK]
set_clock_latency -source 0.1  [get_clocks CLK]
set_clock_uncertainty -setup 0.04  [get_clocks CLK]
set_clock_uncertainty -hold 0.02  [get_clocks CLK]
set_clock_transition -max -rise 0.14 [get_clocks CLK]
set_clock_transition -max -fall 0.14 [get_clocks CLK]
set_clock_transition -min -rise 0.14 [get_clocks CLK]
set_clock_transition -min -fall 0.14 [get_clocks CLK]
create_generated_clock [get_pins clk_gen1/p_clk] -name P_CLK -source           \
[get_ports clk] -combinational
set_clock_latency 0.15  [get_clocks P_CLK]
set_clock_uncertainty -setup 0.04  [get_clocks P_CLK]
set_clock_uncertainty -hold 0.02  [get_clocks P_CLK]
set_clock_transition -max -rise 0.14 [get_clocks P_CLK]
set_clock_transition -max -fall 0.14 [get_clocks P_CLK]
set_clock_transition -min -rise 0.14 [get_clocks P_CLK]
set_clock_transition -min -fall 0.14 [get_clocks P_CLK]
create_generated_clock [get_pins clk_gen1/n_clk] -name N_CLK -source           \
[get_ports clk] -invert -combinational
set_clock_latency 0.15  [get_clocks N_CLK]
set_clock_uncertainty -setup 0.04  [get_clocks N_CLK]
set_clock_uncertainty -hold 0.02  [get_clocks N_CLK]
set_clock_transition -max -rise 0.14 [get_clocks N_CLK]
set_clock_transition -max -fall 0.14 [get_clocks N_CLK]
set_clock_transition -min -rise 0.14 [get_clocks N_CLK]
set_clock_transition -min -fall 0.14 [get_clocks N_CLK]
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
