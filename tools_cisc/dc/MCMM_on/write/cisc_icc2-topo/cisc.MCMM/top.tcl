## created by write_timing_context -format icc2 -output MCMM_on/write/cisc_icc2-topo/cisc.MCMM
puts "Information: sourcing [info script]";
remove_modes -all;remove_corners -all;remove_scenarios -all;
namespace eval 69F47A6D {
  variable _search_path $::search_path;
  set ::search_path [linsert $_search_path 0 [file normalize [file dirname [info script]]] ];

  source helper_script.tcl;
}


## IC Compiler Scenario: func_0p78v
create_mode func_0p78v;
create_corner func_0p78v;
create_scenario -mode func_0p78v -corner func_0p78v -name func_0p78v;
set_app_options -list { time.convert_constraint_from_bc_wc wc_only};
namespace eval 69F47A6D {
  variable _se [get_message_info -limit CMD-005];set_message_info -id CMD-005 -limit 1;redirect -variable _tmp {catch {slarty;bartvast;};};unset _tmp;
  source -continue_on_error scenario_func_0p78v.tcl;
  set_message_info -id CMD-005 -limit $_se; unset _se
}
create_mode func_0p78v_bc;
create_corner func_0p78v_bc;
create_scenario -mode func_0p78v_bc -corner func_0p78v_bc -name func_0p78v_bc;
set_app_options -list { time.convert_constraint_from_bc_wc bc_only};
namespace eval 69F47A6D {
  variable _se [::get_message_info -limit CMD-005];set_message_info -id CMD-005 -limit 1;redirect -variable _tmp {catch {slarty;bartvast;};};unset _tmp;
  source -continue_on_error scenario_func_0p78v.tcl;
  ::set_message_info -id CMD-005 -limit $_se; unset _se
}
## Scenario Status
## Test Power UI
set_scenario_status -none -setup true -hold {false} func_0p78v;
if [string length [get_defined_attributes -class scenario {dynamic_power}]] {
  set_scenario_status -dynamic_power true -leakage_power true func_0p78v;
} else {
  set_scenario_status -power [expr true || true] func_0p78v;
}
set_scenario_status -none -setup {false} -hold true func_0p78v_bc;
if [string length [get_defined_attributes -class scenario {dynamic_power}]] {
  set_scenario_status -dynamic_power true -leakage_power true func_0p78v_bc;
} else {
  set_scenario_status -power [expr true || true] func_0p78v_bc;
}

## IC Compiler Scenario: func_0p85v
create_mode func_0p85v;
create_corner func_0p85v;
create_scenario -mode func_0p85v -corner func_0p85v -name func_0p85v;
set_app_options -list { time.convert_constraint_from_bc_wc wc_only};
namespace eval 69F47A6D {
  variable _se [get_message_info -limit CMD-005];set_message_info -id CMD-005 -limit 1;redirect -variable _tmp {catch {slarty;bartvast;};};unset _tmp;
  source -continue_on_error scenario_func_0p85v.tcl;
  set_message_info -id CMD-005 -limit $_se; unset _se
}
create_mode func_0p85v_bc;
create_corner func_0p85v_bc;
create_scenario -mode func_0p85v_bc -corner func_0p85v_bc -name func_0p85v_bc;
set_app_options -list { time.convert_constraint_from_bc_wc bc_only};
namespace eval 69F47A6D {
  variable _se [::get_message_info -limit CMD-005];set_message_info -id CMD-005 -limit 1;redirect -variable _tmp {catch {slarty;bartvast;};};unset _tmp;
  source -continue_on_error scenario_func_0p85v.tcl;
  ::set_message_info -id CMD-005 -limit $_se; unset _se
}
## Scenario Status
## Test Power UI
set_scenario_status -none -setup true -hold {false} func_0p85v;
if [string length [get_defined_attributes -class scenario {dynamic_power}]] {
  set_scenario_status -dynamic_power true -leakage_power true func_0p85v;
} else {
  set_scenario_status -power [expr true || true] func_0p85v;
}
set_scenario_status -none -setup {false} -hold true func_0p85v_bc;
if [string length [get_defined_attributes -class scenario {dynamic_power}]] {
  set_scenario_status -dynamic_power true -leakage_power true func_0p85v_bc;
} else {
  set_scenario_status -power [expr true || true] func_0p85v_bc;
}

## IC Compiler Scenario: func_1p05v
create_mode func_1p05v;
create_corner func_1p05v;
create_scenario -mode func_1p05v -corner func_1p05v -name func_1p05v;
set_app_options -list { time.convert_constraint_from_bc_wc wc_only};
namespace eval 69F47A6D {
  variable _se [get_message_info -limit CMD-005];set_message_info -id CMD-005 -limit 1;redirect -variable _tmp {catch {slarty;bartvast;};};unset _tmp;
  source -continue_on_error scenario_func_1p05v.tcl;
  set_message_info -id CMD-005 -limit $_se; unset _se
}
create_mode func_1p05v_bc;
create_corner func_1p05v_bc;
create_scenario -mode func_1p05v_bc -corner func_1p05v_bc -name func_1p05v_bc;
set_app_options -list { time.convert_constraint_from_bc_wc bc_only};
namespace eval 69F47A6D {
  variable _se [::get_message_info -limit CMD-005];set_message_info -id CMD-005 -limit 1;redirect -variable _tmp {catch {slarty;bartvast;};};unset _tmp;
  source -continue_on_error scenario_func_1p05v.tcl;
  ::set_message_info -id CMD-005 -limit $_se; unset _se
}
## Scenario Status
## Test Power UI
set_scenario_status -none -setup true -hold {false} func_1p05v;
if [string length [get_defined_attributes -class scenario {dynamic_power}]] {
  set_scenario_status -dynamic_power true -leakage_power true func_1p05v;
} else {
  set_scenario_status -power [expr true || true] func_1p05v;
}
set_scenario_status -none -setup {false} -hold true func_1p05v_bc;
if [string length [get_defined_attributes -class scenario {dynamic_power}]] {
  set_scenario_status -dynamic_power true -leakage_power true func_1p05v_bc;
} else {
  set_scenario_status -power [expr true || true] func_1p05v_bc;
}
## have the max drc costing follow the setup costing and min drc costing follow the hold costing
if [sizeof_collection [get_scenarios -quiet -filter setup]] {set_scenario_status -max_cap true -max_tran true [get_scenarios -filter setup];}
if [sizeof_collection [get_scenarios -quiet -filter hold]] {set_scenario_status -min_cap true [get_scenarios -filter hold];}
set_app_options -list { time.convert_constraint_from_bc_wc none};

## these were the acive and current scenarios in the generation session
namespace eval 69F47A6D {
  variable inactive_scenarios [::remove_from_collection [::get_scenarios] [::get_scenarios [list func_0p78v func_0p78v_bc func_0p85v func_0p85v_bc func_1p05v func_1p05v_bc]]];
  ::set_scenario_status -active true *;
  if [::sizeof_collection $inactive_scenarios] {
    ::set_scenario_status -active false $inactive_scenarios;
  }
  if [::sizeof_collection [::get_scenarios -quiet func_1p05v]] {
    ::current_scenario func_1p05v;
  } else {
    puts "Warning: dc_shell current_scenario (func_1p05v) does not exist";
  }
}
namespace eval 69F47A6D {
  proc set_tlu_plus_files {args} {}; ## Do not want these applied globally
  variable _se [get_message_info -limit CMD-005];set_message_info -id CMD-005 -limit 1;redirect -variable _tmp {catch {slarty;bartvast;};};unset _tmp;
  source -continue_on_error design.tcl;
  set_message_info -id CMD-005 -limit $_se; unset _se
  set ::search_path $_search_path;
}
namespace delete 69F47A6D;
puts "Information: sourced [info script]";
