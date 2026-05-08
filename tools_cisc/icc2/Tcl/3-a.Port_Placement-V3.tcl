########################################################################
# Recommended top port placement for cisc
# Die shape : {{0 0} {0 84} {56 84} {56 42} {72 42} {72 0}}
# Avoid inner notch edges:
#   (56,84)-(56,42), (56,42)-(72,42)
########################################################################

# ================================================================================== #
# Set variables
# ================================================================================== #

set STAGE "3-a.Port_Placement"

# ==================================================================================#
# 0. basic option
#    top/bottom pins -> M4
#    left/right pins -> M3
# ==================================================================================#

set_block_pin_constraints -self \
  -allowed_layers {M3 M4}

# remove_ports [get_ports "VDD VSS"]

# ==================================================================================#
# 1. helper proc
# ==================================================================================#

proc place_bus_bottom { base x_start pitch y layer } {
  for { set i 0 } { $i < 8 } { incr i } {
    set p [get_ports "${base}\[$i\]"]
    set x [expr { $x_start + $i * $pitch }]
    set_individual_pin_constraints \
      -ports $p \
      -location [list $x $y] \
      -allowed_layers $layer
  }
}

proc place_bus_left_right { base y_start pitch x layer } {
  for { set i 0 } { $i < 8 } { incr i } {
    set p [get_ports "${base}\[$i\]"]
    set y [expr { $y_start + $i * $pitch }]
    set_individual_pin_constraints \
      -ports $p \
      -location [list $x $y] \
      -allowed_layers $layer
  }
}

# ==================================================================================#
# 2. single-bit ports
# ==================================================================================#

# clock / reset : top edge left side
set_individual_pin_constraints \
  -ports [get_ports clk] \
  -location {7 83.4} \
  -allowed_layers M4 \
  -width 0.11

set_individual_pin_constraints \
  -ports [get_ports reset] \
  -location {13 83.4} \
  -allowed_layers M4

# VDD / VSS : left edge lower side
set_individual_pin_constraints \
  -ports [get_ports VDD] \
  -location {0 8} \
  -allowed_layers M3

set_individual_pin_constraints \
  -ports [get_ports VSS] \
  -location {0 14} \
  -allowed_layers M3

# ==================================================================================#
# 3. bus ports
# ==================================================================================#

# bottom-left : mem_data_in[7:0]
place_bus_bottom mem_data_out 16 2 0 M4

# bottom-right : mem_data_out[7:0]
place_bus_bottom mem_data1 34 2 0 M4

# left-lower : mem_data2[7:0]
place_bus_left_right mem_data2 26 2 0 M3

# left-higher : mem_data1[7:0]
place_bus_left_right mem_data_in 44 2 0 M3

# ==================================================================================#
# 4. execute pin placement
# ==================================================================================#

redirect -tee -file $MCMM_on_off/$TOPO_WLM/$STAGE/place_pins-self.rpt \
  {place_pins -self}

# ==================================================================================#
# 5. optional reports
# ==================================================================================#

redirect -tee -file $MCMM_on_off/$TOPO_WLM/$STAGE/report_pin_placement-self.rpt \
  {report_pin_placement -self}
redirect -tee -file $MCMM_on_off/$TOPO_WLM/$STAGE/check_pin_placement.rpt \
  {check_pin_placement}

# ==================================================================================#
# 6. return
# ==================================================================================#

return
