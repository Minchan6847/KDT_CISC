source rm_setup/common_setup.tcl

create_workspace TECH_LIB -technology $TECH_FILE

read_parasitic_tech -tlup $TLUPLUS_MAX_FILE -name maxTLU
read_parasitic_tech -tlup $TLUPLUS_MIN_FILE -name minTLU

set_attribute [get_site_defs unit_st] is_default true
set_attribute [get_site_defs unit_st] symmetry Y

set_attribute [get_layers {M1 M3}] track_offset 0.03
set_attribute [get_layers {M2 M4}] track_offset 0.04
set_attribute [get_layers {M1 M3}] routing_direction horizontal
set_attribute [get_layers {M2 M4}] routing_direction vertical

commit_workspace



