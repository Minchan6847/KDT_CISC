#dc_shell -f Tcl/dc-WLM.tcl | tee -i dc-WLM.log

set_svf write/cisc-WLM.svf

read_verilog cisc.v
current_design cisc
redirect -tee -file report-WLM/precompile-link.rpt {link}
redirect -tee -file report-WLM/precompile-check_design.rpt {check_design}

redirect -tee -file report-WLM/precompile-source-echo-verbose+cisc.con.rpt {source -echo -verbose cisc.con}
#redirect -tee -file report-WLM/precompile-source-echo-verbose+cisc.pcon.rpt {source -echo -verbose cisc.pcon}
write_script -output Tcl/cisc-WLM.wscr
redirect -tee -file report-WLM/precompile-check_timing.rpt {check_timing}

#extract_physical_constraints floorplan.def

#redirect -tee -file report-WLM/precompile-report_physical_constraints.rpt {report_physical_constraints}
redirect -tee -file report-WLM/precompile-report_port-verbose.rpt {report_port -verbose}
redirect -tee -file report-WLM/precompile-report_clock-skew-attributes.rpt {report_clock -skew -attributes}
redirect -tee -file report-WLM/precompile-report_timing_requirements.rpt {report_timing_requirements}
redirect -tee -file report-WLM/precompile-report_auto_ungroup.rpt {report_auto_ungroup}
redirect -tee -file report-WLM/precompile-report_interclock_relation.rpt {report_interclock_relation}

redirect -tee -file report-WLM/precompile-list_libs.rpt {list_libs}

group_path -weight 1 -critical_range 0.00 -name INPUTS -from [all_inputs]
group_path -weight 1 -critical_range 0.00 -name OUTPUTS -to [all_outputs]
group_path -weight 1 -critical_range 0.00 -name COMBO -from [all_inputs] -to [all_outputs]
group_path -weight 1 -critical_range 0.14 -name CLK
group_path -weight 1 -critical_range 0.14 -name P_CLK
group_path -weight 1 -critical_range 0.14 -name N_CLK
#group_path -weight 1 -critical_range 0.7 -name N_CLK

redirect -tee -file report-WLM/precompile-report_path_group.rpt {report_path_group}


####Task 1-11 save ddc
write_file -hierarchy -format ddc -output unmapped/cisc-WLM.ddc

####Task 1-12 multi-core optimization
set_host_options -max_cores 16
redirect -tee -file report-WLM/precompile-report_host_options.rpt {report_host_options}

redirect -tee -file report-WLM/compile_ultra-spg-retime.rpt {compile_ultra -retime}
#compile_ultra -retime -incremental
#redirect -tee -file report-WLM/optimize_netlist-area.rpt {optimize_netlist -area}

#list_licenses
#report_hierarchy -noleaf
#get_cells -hierarchical R_*

#rc is alias of "report_constraint -all_violators"
redirect -tee -file report-WLM/postcomile-rc.rpt {rc}
#rt is alias of "report_timing"
redirect -tee -file report-WLM/postcomile-rt.rpt {rt}
redirect -tee -file report-WLM/postcomile-rt-delay_type+min.rpt {rt -delay_type min}

redirect -tee -file report-WLM/postcomile-check_design.rpt {check_design}
redirect -tee -file report-WLM/postcomile-report_resources.rpt {report_resources}
redirect -tee -file report-WLM/postcomile-report_qor.rpt {report_qor}
redirect -tee -file report-WLM/postcomile-report_area.rpt {report_area}
#redirect -tee -file report-WLM/postcomile-report_congestion.rpt {report_congestion}

redirect -tee -file report-WLM/postcomile-report_threshold_voltage_group.rpt {report_threshold_voltage_group}

printvar register_replication_naming_style
filter_collection [all_registers] "full_name =~ *_rep*"


write_file -hierarchy -format ddc -output mapped/cisc-WLM.ddc
write_file -hierarchy -format verilog -output mapped/cisc-WLM.v
write_sdc write/cisc-WLM.sdc
write_sdf write/cisc-WLM.sdf
write_icc2_files -output write/cisc_icc2-WLM -force

set_svf off

#group_path -weight 5 -critical_range 0.3 -name N_CLK
#report_path_group
#compile_ultra -retime -incremental

#exit

