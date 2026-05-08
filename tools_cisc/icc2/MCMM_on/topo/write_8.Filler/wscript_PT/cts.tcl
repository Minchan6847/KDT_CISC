################################################################################
#
# Created by icc2 write_script on Fri May  1 19:10:24 2026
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


current_mode func
create_clock_balance_group -name grp1 -objects { CLK P_CLK N_CLK }
set_clock_routing_rules -rules cts_w2_s2_vlg -min_routing_layer M3 \
    -max_routing_layer M4
set_clock_tree_options -target_skew 0.21 -clocks [get_clocks -mode func CLK] \
    -corners 0p78v
set_clock_tree_options -target_skew 0.21 -clocks [get_clocks -mode func CLK] \
    -corners 0p78v_bc
set_clock_tree_options -target_skew 0.21 -clocks [get_clocks -mode func CLK] \
    -corners 0p85v
set_clock_tree_options -target_skew 0.21 -clocks [get_clocks -mode func CLK] \
    -corners 0p85v_bc
set_clock_tree_options -target_skew 0.21 -clocks [get_clocks -mode func CLK] \
    -corners 1p05v
set_clock_tree_options -target_skew 0.21 -clocks [get_clocks -mode func CLK] \
    -corners 1p05v_bc
