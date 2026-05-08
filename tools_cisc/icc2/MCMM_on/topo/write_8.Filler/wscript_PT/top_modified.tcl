################################################################################
#
# Design name:  cisc
#
# Created by icc2 write_script on Fri May  1 19:10:24 2026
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
set scenarioNames [list func_0p78v func_0p78v_bc func_0p85v func_0p85v_bc \
    func_1p05v func_1p05v_bc]
set     modeNames [list func func func func func func]
set   cornerNames [list 0p78v 0p78v_bc 0p85v 0p85v_bc 1p05v 1p05v_bc]

foreach scenarioName $scenarioNames \
          modeName   $modeNames \
          cornerName $cornerNames {
  if {$scenarioName == "default"} {
    current_scenario $scenarioName
    source ${dirName}/mode_${modeName}.${extName}
    source ${dirName}/corner_${cornerName}.${extName}
    source ${dirName}/scenario_${scenarioName}.${extName}
    source ${dirName}/design.${extName}
    if {[file exists ${dirName}/${scenarioName}_act.${extName}]} {
        source ${dirName}/${scenarioName}_act.${extName}
    }
  } else {
    create_scenario -name $scenarioName \
      -specific_data [list ${dirName}/mode_${modeName}.${extName} \
                      ${dirName}/corner_${cornerName}.${extName} \
                      ${dirName}/scenario_${scenarioName}.${extName}] \
      -common_data   ${dirName}/design.${extName}
    if {[file exists ${dirName}/${scenarioName}_act.${extName}]} {
        source ${dirName}/${scenarioName}_act.${extName}
    }
  }
}
# MD5_SIGNATURE: 7F7BC66E5197178B522BB9B1116B0405 

