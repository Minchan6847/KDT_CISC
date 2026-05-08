################################################################################
#
# Created by icc2 write_floorplan on Fri May  1 19:05:38 2026
#
################################################################################


set _dirName__0 [file dirname [file normalize [info script]]]

################################################################################
# Rows
################################################################################

remove_site_arrays -all

remove_site_rows -all

################################################################################
# Pins
################################################################################

set __pins [get_terminals -quiet]
if {[sizeof_collection $__pins] > 0} {
set __termShapes [get_shapes -of_objects [get_terminals * -quiet] -quiet]
if {[sizeof_collection $__termShapes] > 0} {
remove_shapes $__termShapes -force
}
set __termVias [get_vias -of_objects [get_terminals * -quiet] -quiet]
if {[sizeof_collection $__termVias] > 0} {
remove_vias $__termVias -force
}
set __termShapePatterns [get_shape_patterns -of_objects [get_terminals * -quiet] -quiet]
if {[sizeof_collection $__termShapePatterns] > 0} {
remove_shape_patterns $__termShapePatterns
}
}

################################################################################
# Net shapes and vias
################################################################################

set __netshapes [get_shapes -quiet]
if {[sizeof_collection $__netshapes] > 0} {
remove_shapes $__netshapes -force
}

set __netShapePatterns [get_shape_patterns -quiet]
if {[sizeof_collection $__netShapePatterns] > 0} {
remove_shape_patterns $__netShapePatterns
}

set __vias [get_vias -quiet]
if {[sizeof_collection $__vias] > 0} {
remove_vias $__vias -force
}

################################################################################
# Read DEF
################################################################################

read_def  ${_dirName__0}/floorplan.def

################################################################################
# Voltage areas
################################################################################

remove_voltage_areas -all



################################################################################
# User attributes of voltage areas
################################################################################

################################################################################
# Site arrays
################################################################################

create_site_array -name unit_row -site unit -default -boundary { {42.5440 \
    65.1920} {42.5440 30.0800} {56.0720 30.0800} {56.0720 5.0000} {5.0000 \
    5.0000} {5.0000 65.1920} } -flip_first_row true -flip_alternate_row true \
    -transparent false -direction horizontal -x_margin 0.0000 -y_margin 0.0000 \
    -core_offset { 5.0000 5.0000 } -aligned true

################################################################################
# User attributes of site arrays
################################################################################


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

remove_routing_guides -all



################################################################################
# Blockages
################################################################################

remove_routing_blockages -all -force

remove_placement_blockages -all -force

remove_pin_blockages -all

remove_shaping_blockages -all

################################################################################
# User attributes of blockages
################################################################################

################################################################################
# Module Boundaries
################################################################################

set hbCells [get_cells -quiet -filter hierarchy_type==boundary -hierarchical]
if [sizeof_collection $hbCells] {
   set_cell_hierarchy_type -type normal $hbCells
}


################################################################################
# User_shapes not written out by the def part
################################################################################

################################################################################
# Placment_Attractions
################################################################################

set _placementAttractions [get_placement_attractions * -quiet]
if [sizeof_collection $_placementAttractions] {
remove_placement_attractions $_placementAttractions -force
}

################################################################################
# User attributes of placement attractions
################################################################################


################################################################################
# Bump regions
################################################################################

remove_bump_regions -all

remove_pseudo_tsv_defs -all

remove_bump_regions -all

remove_bump_region_patterns -all

################################################################################
# set attributes of pseudo bumps
################################################################################

################################################################################
# set attributes of pseudo tsvs
################################################################################

################################################################################
# User attributes of bump region
################################################################################

################################################################################
# Bundles
################################################################################

set _bundles [get_bundles * -quiet]
if [sizeof_collection $_bundles] {
remove_bundles $_bundles
}


################################################################################
# User attributes of bundles
################################################################################


################################################################################
# I/O guides
################################################################################

remove_io_guides -all


################################################################################
# User attributes of I/O guides
################################################################################


################################################################################
# Edit groups
################################################################################

remove_edit_groups -all -force


################################################################################
# User attributes of edit groups
################################################################################


################################################################################
# PG regions
################################################################################

remove_pg_regions -all


################################################################################
# User attributes of pg regions
################################################################################


################################################################################
# Routing corridors
################################################################################

remove_routing_corridors -all


################################################################################
# Routing directions
################################################################################

set_attribute -objects [get_layers PO] -name routing_direction -value vertical
set_attribute -objects [get_layers M1] -name routing_direction -value horizontal
set_attribute -objects [get_layers M2] -name routing_direction -value vertical
set_attribute -objects [get_layers M3] -name routing_direction -value horizontal
set_attribute -objects [get_layers M4] -name routing_direction -value vertical
set_attribute -objects [get_layers M5] -name routing_direction -value horizontal
set_attribute -objects [get_layers M6] -name routing_direction -value vertical
set_attribute -objects [get_layers M7] -name routing_direction -value horizontal
set_attribute -objects [get_layers M8] -name routing_direction -value vertical
set_attribute -objects [get_layers M9] -name routing_direction -value horizontal
set_attribute -objects [get_layers MRDL] -name routing_direction -value vertical

################################################################################
# Tracks and their user attributes
################################################################################

remove_tracks -all

set track [create_track -layer M1 -count 231 -dir Y -space 0.1520 -coord \
    35.0960 -bbox {{0.0000 35.0960 } {47.5440 70.0560 }}]
set track [create_track -layer M1 -count 312 -dir X -space 0.1520 -coord 0.1360 \
    -bbox {{0.1360 35.0800 } {47.4080 70.1920 }}]
set track [create_track -layer M2 -count 231 -dir Y -space 0.1520 -coord \
    35.0960 -bbox {{0.0000 35.0960 } {47.5440 70.0560 }}]
set track [create_track -layer M2 -count 312 -dir X -space 0.1520 -coord 0.1360 \
    -bbox {{0.1360 35.0800 } {47.4080 70.1920 }}]
set track [create_track -layer M3 -count 116 -dir Y -space 0.3040 -coord \
    35.0960 -bbox {{0.0000 35.0960 } {47.5440 70.0560 }}]
set track [create_track -layer M3 -count 156 -dir X -space 0.3040 -coord 0.1360 \
    -bbox {{0.1360 35.0800 } {47.2560 70.1920 }}]
set track [create_track -layer M4 -count 116 -dir Y -space 0.3040 -coord \
    35.0960 -bbox {{0.0000 35.0960 } {47.5440 70.0560 }}]
set track [create_track -layer M4 -count 156 -dir X -space 0.3040 -coord 0.1360 \
    -bbox {{0.1360 35.0800 } {47.2560 70.1920 }}]
set track [create_track -layer M5 -count 58 -dir Y -space 0.6080 -coord 35.4000 \
    -bbox {{0.0000 35.4000 } {47.5440 70.0560 }}]
set track [create_track -layer M5 -count 78 -dir X -space 0.6080 -coord 0.1360 \
    -bbox {{0.1360 35.0800 } {46.9520 70.1920 }}]
set track [create_track -layer M6 -count 58 -dir Y -space 0.6080 -coord 35.4000 \
    -bbox {{0.0000 35.4000 } {47.5440 70.0560 }}]
set track [create_track -layer M6 -count 78 -dir X -space 0.6080 -coord 0.1360 \
    -bbox {{0.1360 35.0800 } {46.9520 70.1920 }}]
set track [create_track -layer M7 -count 29 -dir Y -space 1.2160 -coord 35.4000 \
    -bbox {{0.0000 35.4000 } {47.5440 69.4480 }}]
set track [create_track -layer M7 -count 39 -dir X -space 1.2160 -coord 0.1360 \
    -bbox {{0.1360 35.0800 } {46.3440 70.1920 }}]
set track [create_track -layer M8 -count 29 -dir Y -space 1.2160 -coord 35.4000 \
    -bbox {{0.0000 35.4000 } {47.5440 69.4480 }}]
set track [create_track -layer M8 -count 39 -dir X -space 1.2160 -coord 0.1360 \
    -bbox {{0.1360 35.0800 } {46.3440 70.1920 }}]
set track [create_track -layer M9 -count 14 -dir Y -space 2.4320 -coord 36.6160 \
    -bbox {{0.0000 36.6160 } {47.5440 68.2320 }}]
set track [create_track -layer M9 -count 20 -dir X -space 2.4320 -coord 0.1360 \
    -bbox {{0.1360 35.0800 } {46.3440 70.1920 }}]
set track [create_track -layer MRDL -count 7 -dir Y -space 4.8640 -coord \
    39.0480 -bbox {{0.0000 39.0480 } {47.5440 68.2320 }}]
set track [create_track -layer MRDL -count 10 -dir X -space 4.8640 -coord \
    0.1360 -bbox {{0.1360 35.0800 } {43.9120 70.1920 }}]
set track [create_track -layer M1 -count 230 -dir Y -space 0.1520 -coord 0.1360 \
    -bbox {{0.0000 0.1360 } {61.0720 34.9440 }}]
set track [create_track -layer M1 -count 401 -dir X -space 0.1520 -coord 0.1360 \
    -bbox {{0.1360 0.0000 } {60.9360 35.0800 }}]
set track [create_track -layer M2 -count 230 -dir Y -space 0.1520 -coord 0.1360 \
    -bbox {{0.0000 0.1360 } {61.0720 34.9440 }}]
set track [create_track -layer M2 -count 401 -dir X -space 0.1520 -coord 0.1360 \
    -bbox {{0.1360 0.0000 } {60.9360 35.0800 }}]
set track [create_track -layer M3 -count 115 -dir Y -space 0.3040 -coord 0.1360 \
    -bbox {{0.0000 0.1360 } {61.0720 34.7920 }}]
set track [create_track -layer M3 -count 201 -dir X -space 0.3040 -coord 0.1360 \
    -bbox {{0.1360 0.0000 } {60.9360 35.0800 }}]
set track [create_track -layer M4 -count 115 -dir Y -space 0.3040 -coord 0.1360 \
    -bbox {{0.0000 0.1360 } {61.0720 34.7920 }}]
set track [create_track -layer M4 -count 201 -dir X -space 0.3040 -coord 0.1360 \
    -bbox {{0.1360 0.0000 } {60.9360 35.0800 }}]
set track [create_track -layer M5 -count 58 -dir Y -space 0.6080 -coord 0.1360 \
    -bbox {{0.0000 0.1360 } {61.0720 34.7920 }}]
set track [create_track -layer M5 -count 101 -dir X -space 0.6080 -coord 0.1360 \
    -bbox {{0.1360 0.0000 } {60.9360 35.0800 }}]
set track [create_track -layer M6 -count 58 -dir Y -space 0.6080 -coord 0.1360 \
    -bbox {{0.0000 0.1360 } {61.0720 34.7920 }}]
set track [create_track -layer M6 -count 101 -dir X -space 0.6080 -coord 0.1360 \
    -bbox {{0.1360 0.0000 } {60.9360 35.0800 }}]
set track [create_track -layer M7 -count 29 -dir Y -space 1.2160 -coord 0.1360 \
    -bbox {{0.0000 0.1360 } {61.0720 34.1840 }}]
set track [create_track -layer M7 -count 51 -dir X -space 1.2160 -coord 0.1360 \
    -bbox {{0.1360 0.0000 } {60.9360 35.0800 }}]
set track [create_track -layer M8 -count 29 -dir Y -space 1.2160 -coord 0.1360 \
    -bbox {{0.0000 0.1360 } {61.0720 34.1840 }}]
set track [create_track -layer M8 -count 51 -dir X -space 1.2160 -coord 0.1360 \
    -bbox {{0.1360 0.0000 } {60.9360 35.0800 }}]
set track [create_track -layer M9 -count 15 -dir Y -space 2.4320 -coord 0.1360 \
    -bbox {{0.0000 0.1360 } {61.0720 34.1840 }}]
set track [create_track -layer M9 -count 26 -dir X -space 2.4320 -coord 0.1360 \
    -bbox {{0.1360 0.0000 } {60.9360 35.0800 }}]
set track [create_track -layer MRDL -count 8 -dir Y -space 4.8640 -coord 0.1360 \
    -bbox {{0.0000 0.1360 } {61.0720 34.1840 }}]
set track [create_track -layer MRDL -count 13 -dir X -space 4.8640 -coord \
    0.1360 -bbox {{0.1360 0.0000 } {58.5040 35.0800 }}]

################################################################################
# Terminals/shapes/vias of ports with user attributes
################################################################################

################################################################################
# User attributes of ports
################################################################################


################################################################################
# Shapes and vias of net and their user attributes
################################################################################


################################################################################
# User attributes of routing rules
################################################################################


################################################################################
# User attributes of pins
################################################################################


################################################################################
# User attributes of nets
################################################################################


################################################################################
# Anchors
################################################################################

################################################################################
# User attributes of current block
################################################################################


