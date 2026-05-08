###################################################################

# Created by write_sdc on Tue Apr 14 13:30:04 2026

###################################################################
set sdc_version 2.0

set_units -time ns -resistance MOhm -capacitance fF -voltage V -current uA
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
create_clock [get_ports clk]  -name CLK  -period 1.4  -waveform {0 0.7}
set_clock_latency 0.15  [get_clocks CLK]
set_clock_latency -source 0.1  [get_clocks CLK]
set_clock_uncertainty -setup 0.04  [get_clocks CLK]
set_clock_uncertainty -hold 0.02  [get_clocks CLK]
set_clock_transition -min -fall 0.14 [get_clocks CLK]
set_clock_transition -min -rise 0.14 [get_clocks CLK]
set_clock_transition -max -fall 0.14 [get_clocks CLK]
set_clock_transition -max -rise 0.14 [get_clocks CLK]
create_generated_clock [get_pins clk_gen1/p_clk] -name P_CLK -source [get_ports clk] -combinational
set_clock_latency 0.15  [get_clocks P_CLK]
set_clock_uncertainty -setup 0.04  [get_clocks P_CLK]
set_clock_uncertainty -hold 0.02  [get_clocks P_CLK]
set_clock_transition -min -fall 0.14 [get_clocks P_CLK]
set_clock_transition -min -rise 0.14 [get_clocks P_CLK]
set_clock_transition -max -fall 0.14 [get_clocks P_CLK]
set_clock_transition -max -rise 0.14 [get_clocks P_CLK]
create_generated_clock [get_pins clk_gen1/n_clk] -name N_CLK -source [get_ports clk] -invert -combinational
set_clock_latency 0.15  [get_clocks N_CLK]
set_clock_uncertainty -setup 0.04  [get_clocks N_CLK]
set_clock_uncertainty -hold 0.02  [get_clocks N_CLK]
set_clock_transition -min -fall 0.14 [get_clocks N_CLK]
set_clock_transition -min -rise 0.14 [get_clocks N_CLK]
set_clock_transition -max -fall 0.14 [get_clocks N_CLK]
set_clock_transition -max -rise 0.14 [get_clocks N_CLK]
group_path -weight 5  -name CLK  -to [get_clocks CLK]
group_path -weight 5  -name N_CLK  -to [get_clocks N_CLK]
group_path -weight 5  -name P_CLK  -to [get_clocks P_CLK]
group_path -name COMBO  -from [list [get_ports VDD] [get_ports VSS] [get_ports reset] [get_ports clk]]  -to [list [get_ports {mem_data_in[7]}] [get_ports {mem_data_in[6]}]           \
[get_ports {mem_data_in[5]}] [get_ports {mem_data_in[4]}] [get_ports           \
{mem_data_in[3]}] [get_ports {mem_data_in[2]}] [get_ports {mem_data_in[1]}]    \
[get_ports {mem_data_in[0]}] [get_ports {mem_data_out[7]}] [get_ports          \
{mem_data_out[6]}] [get_ports {mem_data_out[5]}] [get_ports {mem_data_out[4]}] \
[get_ports {mem_data_out[3]}] [get_ports {mem_data_out[2]}] [get_ports         \
{mem_data_out[1]}] [get_ports {mem_data_out[0]}] [get_ports {mem_data1[7]}]    \
[get_ports {mem_data1[6]}] [get_ports {mem_data1[5]}] [get_ports               \
{mem_data1[4]}] [get_ports {mem_data1[3]}] [get_ports {mem_data1[2]}]          \
[get_ports {mem_data1[1]}] [get_ports {mem_data1[0]}] [get_ports               \
{mem_data2[7]}] [get_ports {mem_data2[6]}] [get_ports {mem_data2[5]}]          \
[get_ports {mem_data2[4]}] [get_ports {mem_data2[3]}] [get_ports               \
{mem_data2[2]}] [get_ports {mem_data2[1]}] [get_ports {mem_data2[0]}]]
group_path -name INPUTS  -from [list [get_ports VDD] [get_ports VSS] [get_ports reset] [get_ports clk]]
group_path -name OUTPUTS  -to [list [get_ports {mem_data_in[7]}] [get_ports {mem_data_in[6]}]           \
[get_ports {mem_data_in[5]}] [get_ports {mem_data_in[4]}] [get_ports           \
{mem_data_in[3]}] [get_ports {mem_data_in[2]}] [get_ports {mem_data_in[1]}]    \
[get_ports {mem_data_in[0]}] [get_ports {mem_data_out[7]}] [get_ports          \
{mem_data_out[6]}] [get_ports {mem_data_out[5]}] [get_ports {mem_data_out[4]}] \
[get_ports {mem_data_out[3]}] [get_ports {mem_data_out[2]}] [get_ports         \
{mem_data_out[1]}] [get_ports {mem_data_out[0]}] [get_ports {mem_data1[7]}]    \
[get_ports {mem_data1[6]}] [get_ports {mem_data1[5]}] [get_ports               \
{mem_data1[4]}] [get_ports {mem_data1[3]}] [get_ports {mem_data1[2]}]          \
[get_ports {mem_data1[1]}] [get_ports {mem_data1[0]}] [get_ports               \
{mem_data2[7]}] [get_ports {mem_data2[6]}] [get_ports {mem_data2[5]}]          \
[get_ports {mem_data2[4]}] [get_ports {mem_data2[3]}] [get_ports               \
{mem_data2[2]}] [get_ports {mem_data2[1]}] [get_ports {mem_data2[0]}]]
set_false_path   -from [get_clocks P_CLK]  -through [list [get_ports reset]]  -to [get_clocks N_CLK]
set_false_path   -from [get_clocks N_CLK]  -through [list [get_ports reset]]  -to [get_clocks P_CLK]
set_false_path   -from [get_clocks P_CLK]  -through [list [get_ports {mem_data_in[7]}] [get_ports {mem_data_in[6]}]      \
[get_ports {mem_data_in[5]}] [get_ports {mem_data_in[4]}] [get_ports           \
{mem_data_in[3]}] [get_ports {mem_data_in[2]}] [get_ports {mem_data_in[1]}]    \
[get_ports {mem_data_in[0]}] [get_ports {mem_data_out[7]}] [get_ports          \
{mem_data_out[6]}] [get_ports {mem_data_out[5]}] [get_ports {mem_data_out[4]}] \
[get_ports {mem_data_out[3]}] [get_ports {mem_data_out[2]}] [get_ports         \
{mem_data_out[1]}] [get_ports {mem_data_out[0]}] [get_ports {mem_data1[7]}]    \
[get_ports {mem_data1[6]}] [get_ports {mem_data1[5]}] [get_ports               \
{mem_data1[4]}] [get_ports {mem_data1[3]}] [get_ports {mem_data1[2]}]          \
[get_ports {mem_data1[1]}] [get_ports {mem_data1[0]}] [get_ports               \
{mem_data2[7]}] [get_ports {mem_data2[6]}] [get_ports {mem_data2[5]}]          \
[get_ports {mem_data2[4]}] [get_ports {mem_data2[3]}] [get_ports               \
{mem_data2[2]}] [get_ports {mem_data2[1]}] [get_ports {mem_data2[0]}]]  -to [get_clocks N_CLK]
set_false_path   -from [get_clocks N_CLK]  -through [list [get_ports {mem_data_in[7]}] [get_ports {mem_data_in[6]}]      \
[get_ports {mem_data_in[5]}] [get_ports {mem_data_in[4]}] [get_ports           \
{mem_data_in[3]}] [get_ports {mem_data_in[2]}] [get_ports {mem_data_in[1]}]    \
[get_ports {mem_data_in[0]}] [get_ports {mem_data_out[7]}] [get_ports          \
{mem_data_out[6]}] [get_ports {mem_data_out[5]}] [get_ports {mem_data_out[4]}] \
[get_ports {mem_data_out[3]}] [get_ports {mem_data_out[2]}] [get_ports         \
{mem_data_out[1]}] [get_ports {mem_data_out[0]}] [get_ports {mem_data1[7]}]    \
[get_ports {mem_data1[6]}] [get_ports {mem_data1[5]}] [get_ports               \
{mem_data1[4]}] [get_ports {mem_data1[3]}] [get_ports {mem_data1[2]}]          \
[get_ports {mem_data1[1]}] [get_ports {mem_data1[0]}] [get_ports               \
{mem_data2[7]}] [get_ports {mem_data2[6]}] [get_ports {mem_data2[5]}]          \
[get_ports {mem_data2[4]}] [get_ports {mem_data2[3]}] [get_ports               \
{mem_data2[2]}] [get_ports {mem_data2[1]}] [get_ports {mem_data2[0]}]]  -to [get_clocks P_CLK]
set_input_delay -clock P_CLK  -max 0.3  [get_ports reset]
set_input_delay -clock P_CLK  -min 0.02  [get_ports reset]
set_input_delay -clock N_CLK  -max 0.3  -add_delay  [get_ports reset]
set_input_delay -clock N_CLK  -min 0.02  -add_delay  [get_ports reset]
set_output_delay -clock P_CLK  -max 0.5  [get_ports {mem_data_in[7]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data_in[7]}]
set_output_delay -clock N_CLK  -max 0.5  -add_delay  [get_ports {mem_data_in[7]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports {mem_data_in[7]}]
set_output_delay -clock P_CLK  -max 0.5  [get_ports {mem_data_in[6]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data_in[6]}]
set_output_delay -clock N_CLK  -max 0.5  -add_delay  [get_ports {mem_data_in[6]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports {mem_data_in[6]}]
set_output_delay -clock P_CLK  -max 0.5  [get_ports {mem_data_in[5]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data_in[5]}]
set_output_delay -clock N_CLK  -max 0.5  -add_delay  [get_ports {mem_data_in[5]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports {mem_data_in[5]}]
set_output_delay -clock P_CLK  -max 0.5  [get_ports {mem_data_in[4]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data_in[4]}]
set_output_delay -clock N_CLK  -max 0.5  -add_delay  [get_ports {mem_data_in[4]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports {mem_data_in[4]}]
set_output_delay -clock P_CLK  -max 0.5  [get_ports {mem_data_in[3]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data_in[3]}]
set_output_delay -clock N_CLK  -max 0.5  -add_delay  [get_ports {mem_data_in[3]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports {mem_data_in[3]}]
set_output_delay -clock P_CLK  -max 0.5  [get_ports {mem_data_in[2]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data_in[2]}]
set_output_delay -clock N_CLK  -max 0.5  -add_delay  [get_ports {mem_data_in[2]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports {mem_data_in[2]}]
set_output_delay -clock P_CLK  -max 0.5  [get_ports {mem_data_in[1]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data_in[1]}]
set_output_delay -clock N_CLK  -max 0.5  -add_delay  [get_ports {mem_data_in[1]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports {mem_data_in[1]}]
set_output_delay -clock P_CLK  -max 0.5  [get_ports {mem_data_in[0]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data_in[0]}]
set_output_delay -clock N_CLK  -max 0.5  -add_delay  [get_ports {mem_data_in[0]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports {mem_data_in[0]}]
set_output_delay -clock P_CLK  -max 0.5  [get_ports {mem_data_out[7]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data_out[7]}]
set_output_delay -clock N_CLK  -max 0.5  -add_delay  [get_ports {mem_data_out[7]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports {mem_data_out[7]}]
set_output_delay -clock P_CLK  -max 0.5  [get_ports {mem_data_out[6]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data_out[6]}]
set_output_delay -clock N_CLK  -max 0.5  -add_delay  [get_ports {mem_data_out[6]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports {mem_data_out[6]}]
set_output_delay -clock P_CLK  -max 0.5  [get_ports {mem_data_out[5]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data_out[5]}]
set_output_delay -clock N_CLK  -max 0.5  -add_delay  [get_ports {mem_data_out[5]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports {mem_data_out[5]}]
set_output_delay -clock P_CLK  -max 0.5  [get_ports {mem_data_out[4]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data_out[4]}]
set_output_delay -clock N_CLK  -max 0.5  -add_delay  [get_ports {mem_data_out[4]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports {mem_data_out[4]}]
set_output_delay -clock P_CLK  -max 0.5  [get_ports {mem_data_out[3]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data_out[3]}]
set_output_delay -clock N_CLK  -max 0.5  -add_delay  [get_ports {mem_data_out[3]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports {mem_data_out[3]}]
set_output_delay -clock P_CLK  -max 0.5  [get_ports {mem_data_out[2]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data_out[2]}]
set_output_delay -clock N_CLK  -max 0.5  -add_delay  [get_ports {mem_data_out[2]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports {mem_data_out[2]}]
set_output_delay -clock P_CLK  -max 0.5  [get_ports {mem_data_out[1]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data_out[1]}]
set_output_delay -clock N_CLK  -max 0.5  -add_delay  [get_ports {mem_data_out[1]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports {mem_data_out[1]}]
set_output_delay -clock P_CLK  -max 0.5  [get_ports {mem_data_out[0]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data_out[0]}]
set_output_delay -clock N_CLK  -max 0.5  -add_delay  [get_ports {mem_data_out[0]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports {mem_data_out[0]}]
set_output_delay -clock P_CLK  -max 0.5  [get_ports {mem_data1[7]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data1[7]}]
set_output_delay -clock N_CLK  -max 0.5  -add_delay  [get_ports {mem_data1[7]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports {mem_data1[7]}]
set_output_delay -clock P_CLK  -max 0.5  [get_ports {mem_data1[6]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data1[6]}]
set_output_delay -clock N_CLK  -max 0.5  -add_delay  [get_ports {mem_data1[6]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports {mem_data1[6]}]
set_output_delay -clock P_CLK  -max 0.5  [get_ports {mem_data1[5]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data1[5]}]
set_output_delay -clock N_CLK  -max 0.5  -add_delay  [get_ports {mem_data1[5]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports {mem_data1[5]}]
set_output_delay -clock P_CLK  -max 0.5  [get_ports {mem_data1[4]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data1[4]}]
set_output_delay -clock N_CLK  -max 0.5  -add_delay  [get_ports {mem_data1[4]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports {mem_data1[4]}]
set_output_delay -clock P_CLK  -max 0.5  [get_ports {mem_data1[3]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data1[3]}]
set_output_delay -clock N_CLK  -max 0.5  -add_delay  [get_ports {mem_data1[3]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports {mem_data1[3]}]
set_output_delay -clock P_CLK  -max 0.5  [get_ports {mem_data1[2]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data1[2]}]
set_output_delay -clock N_CLK  -max 0.5  -add_delay  [get_ports {mem_data1[2]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports {mem_data1[2]}]
set_output_delay -clock P_CLK  -max 0.5  [get_ports {mem_data1[1]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data1[1]}]
set_output_delay -clock N_CLK  -max 0.5  -add_delay  [get_ports {mem_data1[1]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports {mem_data1[1]}]
set_output_delay -clock P_CLK  -max 0.5  [get_ports {mem_data1[0]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data1[0]}]
set_output_delay -clock N_CLK  -max 0.5  -add_delay  [get_ports {mem_data1[0]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports {mem_data1[0]}]
set_output_delay -clock P_CLK  -max 0.5  [get_ports {mem_data2[7]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data2[7]}]
set_output_delay -clock N_CLK  -max 0.5  -add_delay  [get_ports {mem_data2[7]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports {mem_data2[7]}]
set_output_delay -clock P_CLK  -max 0.5  [get_ports {mem_data2[6]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data2[6]}]
set_output_delay -clock N_CLK  -max 0.5  -add_delay  [get_ports {mem_data2[6]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports {mem_data2[6]}]
set_output_delay -clock P_CLK  -max 0.5  [get_ports {mem_data2[5]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data2[5]}]
set_output_delay -clock N_CLK  -max 0.5  -add_delay  [get_ports {mem_data2[5]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports {mem_data2[5]}]
set_output_delay -clock P_CLK  -max 0.5  [get_ports {mem_data2[4]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data2[4]}]
set_output_delay -clock N_CLK  -max 0.5  -add_delay  [get_ports {mem_data2[4]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports {mem_data2[4]}]
set_output_delay -clock P_CLK  -max 0.5  [get_ports {mem_data2[3]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data2[3]}]
set_output_delay -clock N_CLK  -max 0.5  -add_delay  [get_ports {mem_data2[3]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports {mem_data2[3]}]
set_output_delay -clock P_CLK  -max 0.5  [get_ports {mem_data2[2]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data2[2]}]
set_output_delay -clock N_CLK  -max 0.5  -add_delay  [get_ports {mem_data2[2]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports {mem_data2[2]}]
set_output_delay -clock P_CLK  -max 0.5  [get_ports {mem_data2[1]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data2[1]}]
set_output_delay -clock N_CLK  -max 0.5  -add_delay  [get_ports {mem_data2[1]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports {mem_data2[1]}]
set_output_delay -clock P_CLK  -max 0.5  [get_ports {mem_data2[0]}]
set_output_delay -clock P_CLK  -min -0.02  [get_ports {mem_data2[0]}]
set_output_delay -clock N_CLK  -max 0.5  -add_delay  [get_ports {mem_data2[0]}]
set_output_delay -clock N_CLK  -min -0.02  -add_delay  [get_ports {mem_data2[0]}]
