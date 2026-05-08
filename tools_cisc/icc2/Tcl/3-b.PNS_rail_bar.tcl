########################################################################################
# [PNS Flow]
# 1. Reset setting and PG routing
# 2. Create Top Ring(H: M3, V: M4)
# 3. Create Mesh(H: M3, V: M4), which is connected to Ring(M3, M4)
# 4. Create STD Cell Rails(H: M1), which are connected to Mesh(V: M4) and Ring(V: M4)
# 5. Create Mesh(V: M2), which is connected to Rails(H: M1), Mesh(H: M3) and Ring(H: M3)
# 6. Report some check
# 7. Reture
########################################################################################

# ================================================================================== #
# Set variables
# ================================================================================== #

set STAGE "3-b.PNS"

#==================================================================================#
# Reset setting and PG routing
#==================================================================================#

remove_pg_strategies -all
remove_pg_patterns -all
remove_pg_regions -all
remove_pg_via_master_rules -all
remove_pg_strategy_via_rules -all
remove_routes -net_types {power ground} -ring -stripe -macro_pin_connect -lib_cell_pin_connect > /dev/null

#==================================================================================#
# Top ring
#==================================================================================#

set_pg_via_master_rule -contact_code VIA34SQ_C pg_via_VIA34SQ_C

create_pg_ring_pattern TOP_ring_pattern \
  -horizontal_layer M3 -vertical_layer M4 \
  -horizontal_width {1.5} -vertical_width {1.5} -horizontal_spacing {0.6} -vertical_spacing {0.6} \
  -corner_bridge true \
  -via_rule {{intersection : adjacent} {via_master : pg_via_VIA34SQ_C}}

set_pg_strategy Top_ring_S \
  -core \
  -pattern {{name : TOP_ring_pattern}{nets : {VDD VSS}}{offset : {0.7 0.7}}}

compile_pg -strategies {Top_ring_S}

#==================================================================================#
# Mesh M3_M4
#==================================================================================#

#3.344 * 3 = 10.032-hold
create_pg_mesh_pattern mesh_M3_M4_pattern \
  -layers {{{horizontal_layer : M3} {width : 1} {spacing : interleaving} {pitch : 10.032} {trim : true} {track_alignment : track}} \
          {{vertical_layer : M4} {width : 1} {spacing : interleaving} {pitch : 10.032} {trim : true} {track_alignment : track}}} \
  -via_rule {{intersection : adjacent} {via_master : default}}

set_pg_strategy pg_mesh_M3_M4_S \
  -core \
  -pattern {{name : mesh_M3_M4_pattern}{nets : {VDD VSS}}{offset : {0 0}}} \
  -extension {{stop : innermost_ring}}

# mesh(M3, M4) is connected to ring(M3, M4)
set_pg_strategy_via_rule Top_ring_mesh_via_rule_S \
  -via_rule \
  { \
  { \
    { {strategies : {pg_mesh_M3_M4_S}} {layers : {M3 M4}} } \
    { {existing: {ring}} {layers : {M3 M4}} } \
    {via_master : default} \
  } \
  {{intersection : undefined}{via_master : NIL}} \
}

compile_pg -strategies {pg_mesh_M3_M4_S} -via_rule {Top_ring_mesh_via_rule_S}

#==================================================================================#
# std cell rail
#==================================================================================#

create_pg_std_cell_conn_pattern rail_pattern ;# -layers M1

# or stop : outermost_ring
set_pg_strategy M1_rails_S -core -pattern {{name: rail_pattern}{nets: VDD VSS}} -extension {{{direction : L R T B}{stop : innermost_ring}}}

#------ version 1 ------#

set_pg_via_master_rule -contact_code {VIA12BAR_C VIA23BAR_C VIA34BAR_C} -via_array_dimension {11 1} pg_via_stack14_11x1
set_pg_via_master_rule -contact_code {VIA12BAR_C VIA23BAR_C VIA34BAR_C} -via_array_dimension {7 1} pg_via_stack14_7x1

# rails(M1) are connected to mesh(M4) and ring(M4)
set_pg_strategy_via_rule via_rule_S \
  -via_rule \
  { \
  { \
    { {strategies : {M1_rails_S}} {layers : {M1}} } \
    { {existing: {strap}} {layers : {M4}} } \
    {via_master : pg_via_stack14_7x1} \
  } \
  { \
    { {strategies : {M1_rails_S}} {layers : {M1}} } \
    { {existing: {ring}} {layers : {M4}} } \
    {via_master : pg_via_stack14_11x1} \
  } \

  {{intersection : undefined}{via_master : NIL}} \
}
#set_pg_strategy_via_rule via_rule_S -via_rule { {intersection : all} {via_master : default} }
#set_pg_strategy_via_rule via_rule_S -via_rule { {intersection : all} {via_master : default} {between_parallel: true} }

compile_pg -strategies {M1_rails_S} -via_rule {via_rule_S} -show_phantom

#------ version 2 ------#

#set_pg_strategy_via_rule via_rule_S \
-via_rule \
{ \
  { \
    {{strategies : {M1_rails_S}}{layers : {M1}}} \
    {{strategies : {pg_mesh_M3_M4_S Top_ring_S}}{layers : {M4}}} \
    {via_master : default} \
  } \
  {{intersection : undefined}{via_master : NIL}} \
}

#compile_pg -strategies {M1_rails_S pg_mesh_M3_M4_S Top_ring_S} -via_rule {via_rule_S} -ignore_via_drc

#==================================================================================#
# mesh M2
#==================================================================================#

create_pg_mesh_pattern mesh_M2_pattern \
  -layers {{vertical_layer : M2} {width : 0.44} {spacing : interleaving} {pitch : 20.064} {trim : true} {track_alignment : track}}

set_pg_strategy pg_mesh_M2_S \
  -core \
  -pattern {{name : mesh_M2_pattern}{nets : {VDD VSS}}{offset : {2 0}}} \
  -extension {{stop : innermost_ring}}

set_pg_via_master_rule -contact_code {VIA12BAR_C} -via_array_dimension {3 1} pg_via12_3x1
set_pg_via_master_rule -contact_code {VIA23BAR_C} -via_array_dimension {3 5} pg_via23_3x5
set_pg_via_master_rule -contact_code {VIA23BAR_C} -via_array_dimension {3 8} pg_via23_3x8

# mesh(M2) is connected to rail(M1), mesh(M3), ring(M3)
set_pg_strategy_via_rule mesh_M2_via_rule_S \
  -via_rule \
  { \
  { \
    { {strategies : {pg_mesh_M2_S}} {layers : {M2}} } \
    { {existing: {std_conn}} {layers : {M1}} } \
    {via_master : pg_via12_3x1} \
  } \
  { \
    { {strategies : {pg_mesh_M2_S}} {layers : {M2}} } \
    { {existing: {strap}} {layers : {M3}} } \
    {via_master : pg_via23_3x5} \
  } \
  { \
    { {strategies : {pg_mesh_M2_S}} {layers : {M2}} } \
    { {existing: {ring}} {layers : {M3}} } \
    {via_master : pg_via23_3x8} \
  } \
  {{intersection : undefined}{via_master : NIL}} \
}

compile_pg -strategies {pg_mesh_M2_S} -via_rule {mesh_M2_via_rule_S} -show_phantom

#==================================================================================#
# check
#==================================================================================#

redirect -tee -file $MCMM_on_off/$TOPO_WLM/$STAGE/check_pg_missing_vias.rpt \
  {check_pg_missing_vias}
redirect -tee -file $MCMM_on_off/$TOPO_WLM/$STAGE/check_pg_drc-ignore_std_cells.rpt \
  {check_pg_drc -ignore_std_cells}
redirect -tee -file $MCMM_on_off/$TOPO_WLM/$STAGE/check_pg_connectivity-check_std_cell_pins+none.rpt \
  {check_pg_connectivity -check_std_cell_pins none}

#remove_vias [get_vias -filter "via_def_name == VIA34SQ_C"]

#==================================================================================#
# return
#==================================================================================#

return
