################################################################################
#
# Created by icc2 write_floorplan on Fri May  1 19:10:24 2026
#
################################################################################

set _dirName__0 [file dirname [file normalize [info script]]]

################################################################################
# Rows
################################################################################

cut_row -all

################################################################################
# Pins
################################################################################

if {![string equal "icc_shell" $synopsys_program_name]} {
remove_terminal *

}
if {[string equal "icc_shell" $synopsys_program_name] && [sizeof_collection  [get_terminals  -quiet *]] > 0}  {
remove_terminal [get_terminals  -quiet *]

}
################################################################################
# Net shapes and vias
################################################################################

if {![string equal "icc_shell" $synopsys_program_name]} {
remove_net_shape *
}

if {[string equal "icc_shell" $synopsys_program_name] && [sizeof_collection [get_net_shapes *]] > 0} {
remove_net_shape [get_net_shapes *]
}

if {![string equal "icc_shell" $synopsys_program_name]} {
remove_user_shape *
}

if {[string equal "icc_shell" $synopsys_program_name] && [sizeof_collection [get_user_shapes *]] > 0} {
remove_user_shape [get_user_shapes *]
}

if {![string equal "icc_shell" $synopsys_program_name]} {
remove_via *
}

if {[string equal "icc_shell" $synopsys_program_name] && [sizeof_collection [get_vias *]] > 0} {
remove_via [get_vias *]
}

################################################################################
# Read DEF
################################################################################

set_app_var def_enable_no_legalize_name true
read_def  -snet_no_shape_as_detail_route ${_dirName__0}/floorplan.def.gz

################################################################################
# Site rows cycle and offset attributes
################################################################################

################################################################################
# User attributes of site rows
################################################################################


################################################################################
# Keepouts
################################################################################


################################################################################
# User attributes of cells
################################################################################


################################################################################
# Bounds and user attributes of bound shapes
################################################################################

remove_bounds -all


################################################################################
# User attributes of bounds
################################################################################


################################################################################
# Pin guides
################################################################################

remove_pin_guides -all


################################################################################
# Route guides and their user attributes
################################################################################

remove_route_guide -all

if {[string equal "icc_shell" $synopsys_program_name]} {
}


if {[string equal "icc_shell" $synopsys_program_name]} {
}


################################################################################
# Blockages
################################################################################

remove_placement_blockage -all

################################################################################
# User attributes of blockages
################################################################################

################################################################################
# User_shapes not written out by the def part
################################################################################

################################################################################
# Bundles
################################################################################

################################################################################
# User attributes of bundles
################################################################################


################################################################################
# Voltage areas
################################################################################

remove_voltage_area -all



################################################################################
# User attributes of voltage areas
################################################################################

################################################################################
# I/O guides
################################################################################


################################################################################
# User attributes of I/O guides
################################################################################

################################################################################
# Edit groups
################################################################################

remove_edit_groups -all


################################################################################
# User attributes of edit groups
################################################################################


################################################################################
# PG regions
################################################################################

################################################################################
# User attributes of pg regions
################################################################################

################################################################################
# Routing corridors
################################################################################

remove_routing_corridor -all


################################################################################
# Routing directions
################################################################################

set_preferred_routing_direction -layers [get_layers PO] -direction vertical
set_preferred_routing_direction -layers [get_layers M1] -direction horizontal
set_preferred_routing_direction -layers [get_layers M2] -direction vertical
set_preferred_routing_direction -layers [get_layers M3] -direction horizontal
set_preferred_routing_direction -layers [get_layers M4] -direction vertical
set_preferred_routing_direction -layers [get_layers M5] -direction horizontal
set_preferred_routing_direction -layers [get_layers M6] -direction vertical
set_preferred_routing_direction -layers [get_layers M7] -direction horizontal
set_preferred_routing_direction -layers [get_layers M8] -direction vertical
set_preferred_routing_direction -layers [get_layers M9] -direction horizontal
set_preferred_routing_direction -layers [get_layers MRDL] -direction vertical

################################################################################
# Tracks and their user attributes
################################################################################

remove_track -all

set track [create_track -layer M1 -count 231 -dir Y -space 0.1520 -coord \
    35.0960 -return_object]
set track [create_track -layer M1 -count 312 -dir X -space 0.1520 -coord 0.1360 \
    -return_object]
set track [create_track -layer M2 -count 231 -dir Y -space 0.1520 -coord \
    35.0960 -return_object]
set track [create_track -layer M2 -count 312 -dir X -space 0.1520 -coord 0.1360 \
    -return_object]
set track [create_track -layer M3 -count 116 -dir Y -space 0.3040 -coord \
    35.0960 -return_object]
set track [create_track -layer M3 -count 156 -dir X -space 0.3040 -coord 0.1360 \
    -return_object]
set track [create_track -layer M4 -count 116 -dir Y -space 0.3040 -coord \
    35.0960 -return_object]
set track [create_track -layer M4 -count 156 -dir X -space 0.3040 -coord 0.1360 \
    -return_object]
set track [create_track -layer M5 -count 58 -dir Y -space 0.6080 -coord 35.4000 \
    -return_object]
set track [create_track -layer M5 -count 78 -dir X -space 0.6080 -coord 0.1360 \
    -return_object]
set track [create_track -layer M6 -count 58 -dir Y -space 0.6080 -coord 35.4000 \
    -return_object]
set track [create_track -layer M6 -count 78 -dir X -space 0.6080 -coord 0.1360 \
    -return_object]
set track [create_track -layer M7 -count 29 -dir Y -space 1.2160 -coord 35.4000 \
    -return_object]
set track [create_track -layer M7 -count 39 -dir X -space 1.2160 -coord 0.1360 \
    -return_object]
set track [create_track -layer M8 -count 29 -dir Y -space 1.2160 -coord 35.4000 \
    -return_object]
set track [create_track -layer M8 -count 39 -dir X -space 1.2160 -coord 0.1360 \
    -return_object]
set track [create_track -layer M9 -count 14 -dir Y -space 2.4320 -coord 36.6160 \
    -return_object]
set track [create_track -layer M9 -count 20 -dir X -space 2.4320 -coord 0.1360 \
    -return_object]
set track [create_track -layer MRDL -count 7 -dir Y -space 4.8640 -coord \
    39.0480 -return_object]
set track [create_track -layer MRDL -count 10 -dir X -space 4.8640 -coord \
    0.1360 -return_object]
set track [create_track -layer M1 -count 230 -dir Y -space 0.1520 -coord 0.1360 \
    -return_object]
set track [create_track -layer M1 -count 401 -dir X -space 0.1520 -coord 0.1360 \
    -return_object]
set track [create_track -layer M2 -count 230 -dir Y -space 0.1520 -coord 0.1360 \
    -return_object]
set track [create_track -layer M2 -count 401 -dir X -space 0.1520 -coord 0.1360 \
    -return_object]
set track [create_track -layer M3 -count 115 -dir Y -space 0.3040 -coord 0.1360 \
    -return_object]
set track [create_track -layer M3 -count 201 -dir X -space 0.3040 -coord 0.1360 \
    -return_object]
set track [create_track -layer M4 -count 115 -dir Y -space 0.3040 -coord 0.1360 \
    -return_object]
set track [create_track -layer M4 -count 201 -dir X -space 0.3040 -coord 0.1360 \
    -return_object]
set track [create_track -layer M5 -count 58 -dir Y -space 0.6080 -coord 0.1360 \
    -return_object]
set track [create_track -layer M5 -count 101 -dir X -space 0.6080 -coord 0.1360 \
    -return_object]
set track [create_track -layer M6 -count 58 -dir Y -space 0.6080 -coord 0.1360 \
    -return_object]
set track [create_track -layer M6 -count 101 -dir X -space 0.6080 -coord 0.1360 \
    -return_object]
set track [create_track -layer M7 -count 29 -dir Y -space 1.2160 -coord 0.1360 \
    -return_object]
set track [create_track -layer M7 -count 51 -dir X -space 1.2160 -coord 0.1360 \
    -return_object]
set track [create_track -layer M8 -count 29 -dir Y -space 1.2160 -coord 0.1360 \
    -return_object]
set track [create_track -layer M8 -count 51 -dir X -space 1.2160 -coord 0.1360 \
    -return_object]
set track [create_track -layer M9 -count 15 -dir Y -space 2.4320 -coord 0.1360 \
    -return_object]
set track [create_track -layer M9 -count 26 -dir X -space 2.4320 -coord 0.1360 \
    -return_object]
set track [create_track -layer MRDL -count 8 -dir Y -space 4.8640 -coord 0.1360 \
    -return_object]
set track [create_track -layer MRDL -count 13 -dir X -space 4.8640 -coord \
    0.1360 -return_object]

################################################################################
# Terminals/shapes/vias of ports with user attributes
################################################################################

#user attribute definitions from ICC2's terminal
#user attribute definitions from ICC2's shape
#user attribute definitions from ICC2's via
################################################################################
# User attributes of ports
################################################################################

define_user_attribute -class port -type int PORT_PERSIST_FLAG

################################################################################
# Shapes and vias of net and their user attributes
################################################################################


################################################################################
# User attributes of pins
################################################################################

define_user_attribute -class pin -type int CONN_PERSIST_FLAG

################################################################################
# User attributes of nets
################################################################################


################################################################################
# User attributes of current block
################################################################################

define_user_attribute -class design -type double achieved_target_routing_density
define_user_attribute -class design -type int buf_inv_counts
define_user_attribute -class design -type double expanded_util
define_user_attribute -class design -type int ldp_flow_stage
set_attribute [current_design] achieved_target_routing_density 0.85
set_attribute [current_design] expanded_util 0.88

