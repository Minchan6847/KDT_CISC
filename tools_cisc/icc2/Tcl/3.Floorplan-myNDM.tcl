#icc2_shell -f Tcl/3.Floorplan-myNDM.tcl | tee -i icc2_Tcl_log/icc2_shell-3.Floorplan-myNDM.log

#icc2_shell -gui


#====================================#
# Open block(Desing Library)
#====================================#


open_block cisc-myNDM.nlib:cisc/init_design


#====================================#
# Floorplan
#====================================#


#--------- Initial Floorplaning ---------#

# offset: up to 3~5um
initialize_floorplan -control_type die -shape L -keep_all -side_length {56 42 16 42} -core_offset {5}

#--------- block shaping ---------#

# automatically create (shape) voltage areas
set_shaping_options -guard_band_size 10

#--------- placement(for Non SPG) ---------#

#create_placement -floorplan

#--------- Place the block ports ---------#

source Tcl/3-a.Port_Placement-myNDM.tcl

#change_selection [get_ports *clk]
#gui_zoom -window [gui_get_current_window -view] -selection

#set_individual_pin_constraints -ports [get_ports *clk] -length 0.1
#place_pins -self

#--------- congestion analysis ---------#

# Examine the congestion map
#set_ignored_layers -max_routing_layer M5

# Examine connectivity using Data Flow Flylines
#set_locked_objects [get_cells -hierarchical -filter "is_hard_macro"]

#--------- PNS ---------#

source -echo Tcl/3-b.PNS-myNDM.tcl


#====================================#
# Write & Save
#====================================#

# Write out the floorplan for ICC II
# Capture all floorplan information for later re-use in ICC II
write_floorplan -force -output write/cisc.fp

# Write out floorplan information for DC-G
write_floorplan -force -format icc -output write/cisc-myNDM.fp.dc -net_types {power ground} -include_physical_status {fixed locked}

rename_block -to_block cisc/floorplan
save_block


#====================================#
# Exit
#====================================#


exit

