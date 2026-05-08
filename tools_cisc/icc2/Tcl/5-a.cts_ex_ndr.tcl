# Use CTS GUI and have a look at the Clock Tree Object List, as outlined in the lab guide

# ================================================================================== #
# Set variables
# ================================================================================== #

set STAGE "5.CTS"

#==================================================================================#
# Clock Tree Balance Points
#==================================================================================#

#foreach_in_collection mode [all_modes] { \
   current_mode $mode \
   set_clock_balance_points \
      -consider_for_balancing true \
      -balance_points [get_pins "I_SDRAM_TOP/I_SDRAM_IF/sd_mux_*/S0"] \
}

#report_clock_balance_points
#report_clock_qor -type structure

#==================================================================================#
# Dont Touch
#==================================================================================#

#set_dont_touch [get_cells "I_SDRAM_TOP/I_SDRAM_IF/sd_mux_*"]
#report_dont_touch I_SDRAM_TOP/I_SDRAM_IF/sd_mux_*

# Instruct CTS to not change the register that is used as the clock divider.
#set_dont_touch [get_cells "I_CLOCKING/sys_clk_in_reg"]
#report_dont_touch I_CLOCKING/sys_clk_in_reg

#==================================================================================#
# Clock Tree Targets
#==================================================================================#

#remove_clock_tree_options -all -target_skew -target_latency

#    Default target for maximum skew is 0ns, and for latency it is the minimum achievable
#    For the CCD flow, Target skew is not relevant, because the goal is to intentionally introduce skew to meet timing
#set_clock_tree_options -target_skew 0.05 -corners [get_corners virtual_scenario]
#set_clock_tree_options -target_skew 0.02 -corners [get_corners virtual_scenario_bc]
#set_clock_tree_options -target_skew 0.05 -corners [get_corners ss*]
#set_clock_tree_options -target_skew 0.02 -corners [get_corners ff*]

redirect -tee -file $MCMM_on_off/$TOPO_WLM/$STAGE/pre_CTS-report_clock_tree_options.rpt \
  {report_clock_tree_options}

#==================================================================================#
# Control CTS Cell Selection
#==================================================================================#

#-------- set_dont_touch / set_lib_cell_purpose --------#
# CG: Clock Gating / AO: Always On
set CTS_LIB_CELL_PATTERN_LIST [list \
  */NBUFF*LVT \
  */NBUFF*RVT \
  */INVX*_LVT \
  */INVX*_RVT \
  */CG* \
  */AOBUFX*_LVT \
  */AOINV* \
  */*DFF* \
  INVX1_HVT]
set CTS_CELLS [get_lib_cells $CTS_LIB_CELL_PATTERN_LIST]
set_dont_touch $CTS_CELLS false
suppress_message ATTR-12
set_lib_cell_purpose -exclude cts [get_lib_cells]
set_lib_cell_purpose -include cts $CTS_CELLS
unsuppress_message ATTR-12

#-------- Setting LEQs for CTS --------#
#    Generate a list of LEQ references for the clock gates and ICGs in the design and make it available for CTS
derive_clock_cell_references -output $MCMM_on_off/$TOPO_WLM/cts_leq_set.tcl
#    tailor "cts_leq_set.tcl" to my needs and
#    apply "cts_include_refs.tcl"
#source $MCMM_on_off/$TOPO_WLM/cts_include_refs.tcl

#-------- report_lib_cells --------#
suppress_message ATTR-11
redirect -tee -file $MCMM_on_off/$TOPO_WLM/$STAGE/pre_CTS-report_lib_cells-all.rpt \
  {report_lib_cells -objects [get_lib_cells] -columns {name:20 area valid_purposes dont_touch}}
redirect -tee -file $MCMM_on_off/$TOPO_WLM/$STAGE/pre_CTS-report_lib_cells-CTS_CELLS.rpt \
  {report_lib_cells -objects [get_lib_cells $CTS_CELLS] -columns {name:20 area valid_purposes dont_touch}}
unsuppress_message ATTR-11

#==================================================================================#
# Create Balancing Groups
#==================================================================================#

foreach_in_collection mode [all_modes] {
  current_mode $mode
  create_clock_balance_group -name grp1 \
  -objects [get_clocks "CLK P_CLK N_CLK"]
}

redirect -tee -file $MCMM_on_off/$TOPO_WLM/$STAGE/pre_CTS-report_clock_balance_groups.rpt \
  {report_clock_balance_groups}

#==================================================================================#
# CTS NDRs
#==================================================================================#

source -echo Tcl/5-b.cts_ndr.tcl

redirect -tee -file $MCMM_on_off/$TOPO_WLM/$STAGE/pre_CTS-report_routing_rules-verbose.rpt \
  {report_routing_rules -verbose}

redirect -tee -file $MCMM_on_off/$TOPO_WLM/$STAGE/pre_CTS-report_clock_routing_rules.rpt \
  {report_clock_routing_rules}

#==================================================================================#
# Timing and DRC Setup
#==================================================================================#

#----------------------------------------------------------------------------------#
# Ensure that driving cells are specified on all clock ports
#----------------------------------------------------------------------------------#

# set_driving_cell: scenario-specific
foreach_in_collection scen [all_scenarios] {
   current_scenario $scen
   set_driving_cell -lib_cell NBUFFX16_RVT [get_ports clk]
}
redirect -tee -file $MCMM_on_off/$TOPO_WLM/$STAGE/pre_CTS-report_ports-verbose+(get_ports+clk).rpt \
  {report_ports -verbose [get_ports clk]}

#----------------------------------------------------------------------------------#
# Change the uncertainty in all scenarios
# (Remove skew in uncertainty)
#----------------------------------------------------------------------------------#

#......................................................#
# Set variables
#......................................................#

set PERIOD 1.4

set JITTER 0.01
set SETUP_MARGIN 0.02
set MAX_UNCERTAINTY [expr { $JITTER + $SETUP_MARGIN }]
set MIN_UNCERTAINTY 0.02

set MAX_SETUP_TIME 0.1

#......................................................#
# Report(Pre-Chage)
#......................................................#

# report_clocks: mode-specific
redirect -tee -file $MCMM_on_off/$TOPO_WLM/$STAGE/pre_CTS-before_change_UC-report_clocks-skew.rpt \
  {report_clocks -skew -modes [get_modes]}

# report_exceptions: mode-specific
redirect -tee -file $MCMM_on_off/$TOPO_WLM/$STAGE/pre_CTS-before_change_UC-report_exceptions.rpt \
  {report_exceptions}

foreach scenario [collection_to_list [all_scenarios] -name_only -no_braces] {
  current_scenario $scenario
  redirect -tee -file $MCMM_on_off/$TOPO_WLM/$STAGE/pre_CTS-before_change_UC-report_ports-verbose-$scenario.rpt \
    {report_ports -verbose -nosplit}
}

#......................................................#
# Chage Uncertainty(Remove Skew)
#......................................................#

# set_clock_uncertainty, set_input_delay, set_output_delay: scenario-specific
foreach scen [collection_to_list [all_scenarios] -name_only -no_braces] {
  current_scenario $scen

  # Clocks
  set_clock_uncertainty $MAX_UNCERTAINTY -setup [get_clocks "CLK P_CLK N_CLK"]
  set_clock_uncertainty $MIN_UNCERTAINTY -hold [get_clocks "CLK P_CLK N_CLK"]

  # for not best condition scenario(setup analysis)
  if { ![string match "*_bc" $scen] } {
    # Input Ports
    set_input_delay [expr { $PERIOD - $MAX_UNCERTAINTY - $MAX_SETUP_TIME - 0.96 }] -clock P_CLK [get_ports reset*]
    set_input_delay [expr { $PERIOD - $MAX_UNCERTAINTY - $MAX_SETUP_TIME - 0.96 }] -clock N_CLK [get_ports reset*] -add_delay

    # Output Ports
    set_output_delay [expr { $PERIOD - $MAX_UNCERTAINTY - 0.86 }] -clock P_CLK [get_ports mem_*]
    set_output_delay [expr { $PERIOD - $MAX_UNCERTAINTY - 0.86 }] -clock N_CLK [get_ports mem_*] -add_delay
  }
}

#......................................................#
# Report(Post-Chage)
#......................................................#

redirect -tee -file $MCMM_on_off/$TOPO_WLM/$STAGE/pre_CTS-after_change_UC-report_clocks-skew.rpt \
  {report_clocks -skew -modes [get_modes]}

redirect -tee -file $MCMM_on_off/$TOPO_WLM/$STAGE/pre_CTS-after_change_UC-report_exceptions.rpt \
  {report_exceptions}

foreach scenario [collection_to_list [all_scenarios] -name_only -no_braces] {
  current_scenario $scenario
  redirect -tee -file $MCMM_on_off/$TOPO_WLM/$STAGE/pre_CTS-after_change_UC-report_ports-verbose-$scenario.rpt \
    {report_ports -verbose -nosplit}
}

#......................................................#
# Pre versus Post Change
#......................................................#

#foreach scenario [collection_to_list [all_scenarios] -name_only -no_braces] {
#  sh gvimdiff $MCMM_on_off/$TOPO_WLM/$STAGE/pre_CTS-before_change_UC-report_ports-verbose-$scenario.rpt \
#              $MCMM_on_off/$TOPO_WLM/$STAGE/pre_CTS-after_change_UC-report_ports-verbose-$scenario.rpt
#}

#----------------------------------------------------------------------------------#
# Set a max transition for the clocks
#----------------------------------------------------------------------------------#

#      sets a maximum transition limit of 0.14 units(ns here) on all pins in the clock network of CLK
#      Max transition: around 0.500 (default)
# set_max_transition: scenario-specific
foreach_in_collection mode [all_modes] {
	current_mode $mode
        set_max_transition 0.14 -clock_path [get_clocks "CLK P_CLK N_CLK"] -corners [all_corners]
}

redirect -tee -file $MCMM_on_off/$TOPO_WLM/$STAGE/pre_CTS-report_clock_settings.rpt \
  {report_clock_settings}

# Below: already set at DC
# specifies a rise transition time of 0.14 and fall transition time of 0.14 for register clock pins clocked by "CLK P_CLK N_CLK"
#set MAX_TRANSITION 0.14
#set MIN_TRANSITION 0.14
#set_clock_transition -max $MAX_TRANSITION [get_clocks "CLK P_CLK N_CLK"]
#set_clock_transition -min $MIN_TRANSITION [get_clocks "CLK P_CLK N_CLK"]

#==================================================================================#
# return
#==================================================================================#

return
