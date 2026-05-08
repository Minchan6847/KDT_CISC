#==================================================================================#
# Used in 6.Routing.tcl and 7.PT_ECO.tcl
#==================================================================================#

#-------- Write the technology information to LEF --------#
write_lef -library saed32_1p9m_tech $MCMM_on_off/$TOPO_WLM/write_$STAGE/lef/saed32_tech.lef

#-------- Write LEF reference libraries --------#
#write_lef -library [get_libs saed32hvt_c] $MCMM_on_off/$TOPO_WLM/write_$STAGE/lef/stdcell_hvt.lef
#write_lef -library [get_libs saed32rvt_c] $MCMM_on_off/$TOPO_WLM/write_$STAGE/lef/stdcell_rvt.lef
#write_lef -library [get_libs saed32lvt_c] $MCMM_on_off/$TOPO_WLM/write_$STAGE/lef/stdcell_lvt.lef

foreach lib [collection_to_list [get_libs *] -name_only -no_braces] {
  write_lef -library $lib $MCMM_on_off/$TOPO_WLM/write_$STAGE/lef/stdcell-$lib.lef
}
#sh rm -rf $lib $MCMM_on_off/$TOPO_WLM/write_$STAGE/lef/stdcell-saed32_1p9m_tech.lef
#sh rm -rf $lib $MCMM_on_off/$TOPO_WLM/write_$STAGE/lef/stdcell-cisc.nlib.lef

#-------- Save netlist, UPF, and DEF --------#
write_verilog $MCMM_on_off/$TOPO_WLM/write_$STAGE/netlist/cisc.v
save_upf $MCMM_on_off/$TOPO_WLM/write_$STAGE/upf/cisc.upf
write_floorplan -format icc -output $MCMM_on_off/$TOPO_WLM/write_$STAGE/cisc_fp_dir -compress gzip -force
#    writes DEF and Tcl for VAs. "icc format" makes VAs compatible with PT

#-------- Write out library standard cell spacing rules --------#
export_advanced_technology_rules $MCMM_on_off/$TOPO_WLM/write_$STAGE/lib_spacing_rules.tcl.enc

#-------- Write SDC files for each scenario --------#
# version 2.0 for PT
foreach scenario [collection_to_list [all_scenarios] -name_only -no_braces] {
  echo $scenario
  write_sdc -output $MCMM_on_off/$TOPO_WLM/write_$STAGE/sdc/cisc_$scenario.sdc -scenario $scenario -version 2.0
}

#-------- Write script files for PT --------#
write_script -output $MCMM_on_off/$TOPO_WLM/write_$STAGE/wscript_PT -format pt -force
write_script -output $MCMM_on_off/$TOPO_WLM/write_$STAGE/wscript_PT_dont_touch -format pt -force -include dont_touch

set infile "$MCMM_on_off/$TOPO_WLM/write_$STAGE/wscript_PT/top.tcl"
set outfile "$MCMM_on_off/$TOPO_WLM/write_$STAGE/wscript_PT/top_modified.tcl"

#### read ####
set fp [open $infile r]
set data [read $fp]
close $fp
##############

# replace: {~~} -> [list ~~]
set replace_map {
  "-specific_data {" "-specific_data [list "
  "${dirName}/scenario_${scenarioName}.${extName}}" "${dirName}/scenario_${scenarioName}.${extName}]"
}
set data [string map $replace_map $data]

#### write ####
set fp [open $outfile w]
puts $fp $data
close $fp
###############
