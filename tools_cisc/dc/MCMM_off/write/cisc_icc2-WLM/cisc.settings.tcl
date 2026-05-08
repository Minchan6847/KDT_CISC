
##################################################################
# Created by :	Design Compiler
# Version    :	L-2016.03-SP5-8 Jul 24, 2017
# Date       :	Tue Apr 14 13:30:04 2026
# Command    :	write_icc2_files -environment_only	\
#		-o MCMM_off/write/cisc_icc2-WLM/cisc.settings.tcl 
##################################################################

##################################################################
# Set application variables for app 
##################################################################
set_app_var search_path "$search_path . ../../rtl/cisc ../../sdc/cisc          \
../../lib/stdcell_hvt/db_nldm_gm ../../lib/stdcell_rvt/db_nldm                 \
../../lib/stdcell_lvt/db_nldm ../../tech/star_rcxt ../../tech/star_rcxt .      \
/tools/synopsys/syn/L-2016.03-SP5-8/libraries/syn                              \
/tools/synopsys/syn/L-2016.03-SP5-8/minpower/syn                               \
/tools/synopsys/syn/L-2016.03-SP5-8/dw/syn_ver                                 \
/tools/synopsys/syn/L-2016.03-SP5-8/dw/sim_ver "

##################################################################
# Set application variables for design 
##################################################################
set_app_options -name design.bus_delimiters -value {[]}

##################################################################
# Set application variables for mv 
##################################################################
set_app_options -name mv.cells.no_main_power_violations -value true 

##################################################################
# Set application variables for power 
##################################################################
set_app_options -name power.default_static_probability -value 0.5 
set_app_options -name power.default_toggle_rate -value 0.1 
set_app_options -name power.default_toggle_rate_reference_clock -value fastest

##################################################################
# Set application variables for time 
##################################################################
set_app_options -name time.enable_clock_to_data_analysis -value false 
set_app_options -name time.high_fanout_net_pin_capacitance -value 1.000000pF
set_app_options -name time.high_fanout_net_threshold -value 1000 
set_app_options -name time.use_special_default_path_groups -value false 
set_app_options -name time.remove_clock_reconvergence_pessimism -value false 
set_app_options -name time.gclock_source_network_num_master_registers -value   \
10000000 
set_app_options -name time.enable_non_sequential_checks -value false 
set_app_options -name time.edge_specific_source_latency -value false 
set_app_options -name time.disable_recovery_removal_checks -value true 
set_app_options -name time.disable_cond_default_arcs -value false 
set_app_options -name time.crpr_remove_clock_to_data_crp -value false 
set_app_options -name time.clock_reconvergence_pessimism -value normal 
set_app_options -name time.clock_gating_propagate_enable -value false 
set_app_options -name time.case_analysis_sequential_propagation -value never 
set_app_options -name place_opt.flow.do_spg -value false 

##################################################################
# Set attributes 
##################################################################

##################################################################
# Commands 
##################################################################

current_design cisc

set_threshold_voltage_group_type -type low_vt {saed32cell_lvt}  
set_max_lvth_percentage 25 
##################################################################
