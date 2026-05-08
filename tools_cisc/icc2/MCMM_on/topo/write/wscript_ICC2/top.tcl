################################################################################
#
# Design name:  cisc
#
# Created by icc2 write_script on Fri May  1 19:05:31 2026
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


set dirName [file dirname [file normalize [info script]]]
set extName "tcl"
set_user_units -input -type time -value 1ns
set_user_units -input -type resistance -value 1MOhm
set_user_units -input -type capacitance -value 1fF
set_user_units -input -type voltage -value 1V
set_user_units -input -type current -value 1uA
set_user_units -output -type time -value 1ns
set_user_units -output -type resistance -value 1MOhm
set_user_units -output -type capacitance -value 1fF
set_user_units -output -type voltage -value 1V
set_user_units -output -type current -value 1uA

set cornerNames [list func_0p78v func_0p78v_bc func_0p85v func_0p85v_bc \
    func_1p05v func_1p05v_bc]
foreach cornerName $cornerNames {
  create_corner $cornerName
}

set modeNames [list func_1p05v]
foreach modeName $modeNames {
  create_mode $modeName
}

create_scenario -name func_0p78v -mode func_1p05v -corner func_0p78v
set_scenario_status func_0p78v -setup true -hold false -leakage_power true \
    -dynamic_power true -max_transition true -max_capacitance true \
    -min_capacitance false -cell_em false -signal_em false -active true
set_scenario_si_filtering func_0p78v -si_xtalk_composite_aggr_mode statistical

create_scenario -name func_0p78v_bc -mode func_1p05v -corner func_0p78v_bc
set_scenario_status func_0p78v_bc -setup false -hold true -leakage_power true \
    -dynamic_power true -max_transition false -max_capacitance false \
    -min_capacitance true -cell_em false -signal_em false -active true
set_scenario_si_filtering func_0p78v_bc -si_xtalk_composite_aggr_mode \
    statistical

create_scenario -name func_0p85v -mode func_1p05v -corner func_0p85v
set_scenario_status func_0p85v -setup true -hold false -leakage_power true \
    -dynamic_power true -max_transition true -max_capacitance true \
    -min_capacitance false -cell_em false -signal_em false -active true
set_scenario_si_filtering func_0p85v -si_xtalk_composite_aggr_mode statistical

create_scenario -name func_0p85v_bc -mode func_1p05v -corner func_0p85v_bc
set_scenario_status func_0p85v_bc -setup false -hold true -leakage_power true \
    -dynamic_power true -max_transition false -max_capacitance false \
    -min_capacitance true -cell_em false -signal_em false -active true
set_scenario_si_filtering func_0p85v_bc -si_xtalk_composite_aggr_mode \
    statistical

create_scenario -name func_1p05v -mode func_1p05v -corner func_1p05v
set_scenario_status func_1p05v -setup true -hold false -leakage_power true \
    -dynamic_power true -max_transition true -max_capacitance true \
    -min_capacitance false -cell_em false -signal_em false -active true
set_scenario_si_filtering func_1p05v -si_xtalk_composite_aggr_mode statistical

create_scenario -name func_1p05v_bc -mode func_1p05v -corner func_1p05v_bc
set_scenario_status func_1p05v_bc -setup false -hold true -leakage_power true \
    -dynamic_power true -max_transition false -max_capacitance false \
    -min_capacitance true -cell_em false -signal_em false -active true
set_scenario_si_filtering func_1p05v_bc -si_xtalk_composite_aggr_mode \
    statistical

foreach cornerName $cornerNames {
  current_corner $cornerName
  source ${dirName}/corner_${cornerName}.${extName}
}

foreach modeName $modeNames {
  current_mode $modeName
  source ${dirName}/mode_${modeName}.${extName}
}

current_scenario func_0p78v
source ${dirName}/scenario_func_0p78v.${extName}
if {[file exists ${dirName}/func_0p78v_act.${extName}]} {
  source ${dirName}/func_0p78v_act.${extName}
}
current_scenario func_0p78v_bc
source ${dirName}/scenario_func_0p78v_bc.${extName}
if {[file exists ${dirName}/func_0p78v_bc_act.${extName}]} {
  source ${dirName}/func_0p78v_bc_act.${extName}
}
current_scenario func_0p85v
source ${dirName}/scenario_func_0p85v.${extName}
if {[file exists ${dirName}/func_0p85v_act.${extName}]} {
  source ${dirName}/func_0p85v_act.${extName}
}
current_scenario func_0p85v_bc
source ${dirName}/scenario_func_0p85v_bc.${extName}
if {[file exists ${dirName}/func_0p85v_bc_act.${extName}]} {
  source ${dirName}/func_0p85v_bc_act.${extName}
}
current_scenario func_1p05v
source ${dirName}/scenario_func_1p05v.${extName}
if {[file exists ${dirName}/func_1p05v_act.${extName}]} {
  source ${dirName}/func_1p05v_act.${extName}
}
current_scenario func_1p05v_bc
source ${dirName}/scenario_func_1p05v_bc.${extName}
if {[file exists ${dirName}/func_1p05v_bc_act.${extName}]} {
  source ${dirName}/func_1p05v_bc_act.${extName}
}

source ${dirName}/design.${extName}

if {[file exists ${dirName}/cts.${extName}]} {
  source ${dirName}/cts.${extName}
}
current_mode func_1p05v
current_corner func_1p05v
# End of script
# MD5_SIGNATURE: B729A4EAD67CC21339E3F2DDF493D1F3 
