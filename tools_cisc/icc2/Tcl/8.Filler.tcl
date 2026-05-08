#icc2_shell -f Tcl/8.Filler.tcl | tee -i MCMM_off/topo/icc2_shell-8.Filler.log
#icc2_shell -f Tcl/8.Filler.tcl | tee -i MCMM_on/topo/icc2_shell-8.Filler.log

#icc2_shell -f Tcl/8.Filler.tcl | tee -i MCMM_off/WLM/icc2_shell-8.Filler.log
#icc2_shell -f Tcl/8.Filler.tcl | tee -i MCMM_on/WLM/icc2_shell-8.Filler.log

#==================================================================================#
# MCMM: on/off
# DC mode: topo/WLM
#==================================================================================#

source -echo -verbose ../../tcl/mode_setting.tcl

#==================================================================================#
# Set variables
#==================================================================================#

set STAGE "8.Filler"
set PATH_STAGE $MCMM_on_off/$TOPO_WLM/$STAGE

#==================================================================================#
# Procedures
# proc_report / proc_check_post_route
#==================================================================================#

source -echo -verbose scripts/icc2_procs.tcl

#==================================================================================#
# Open block(clock_opt)
#==================================================================================#

open_block $MCMM_on_off/$TOPO_WLM/cisc.nlib:cisc/PT_ECO

#==================================================================================#
# SVF recording ON
#==================================================================================#

source -echo -verbose Tcl/svf_setting.tcl

#==================================================================================#
# Report (Pre-PT_ECO)
#==================================================================================#

proc_report "pre_Filler_Insertion"

#==================================================================================#
# Routing Setting Confirm
# report_app_options
#==================================================================================#

#-------- Confirm Limit LVt cell (25%) --------#
report_multi_vth_constraint

#redirect -tee -file $PATH_STAGE/pre_Filler_Insertion-report_app_options.rpt \
  {report_app_options}
report_app_options > $PATH_STAGE/pre_Filler_Insertion-report_app_options.rpt
redirect -tee -file $PATH_STAGE/pre_Filler_Insertion-report_app_options-non_default.rpt \
  {report_app_options -non_default}

#==================================================================================#
# Report Scenarios
#==================================================================================#

redirect -tee -file $PATH_STAGE/pre_Filler_Insertion-report_scenarios.rpt \
  {report_scenarios}

#==================================================================================#
# Insert Filler Cells
#==================================================================================#

####################################
# Optional: Lecture 10 steps

####################  ICV In-Design DRC ####################
#set_app_options -name signoff.check_drc.runset -value ../ref/icv_runsets/saed32nm_1p9m_drc_rules.rs
#set_app_options -name signoff.check_drc.max_errors_per_rule -value 1000
#set_app_options -name signoff.check_drc.run_dir -value "z_icvDRC_run"

# To reduce runtime, we only check a few layers
#signoff_check_drc -select_rules { "M2*" "M3*" "M4*" "M5*" "M6*" }

#set_app_options -list {signoff.fix_drc.init_drc_error_db "z_icvDRC_run"}
#signoff_fix_drc

# DFM steps

#      Insert filler cells
#set SH_FILLERS [list \
  saed32_hvt_std/SHFILL128_HVT \
  saed32_hvt_std/SHFILL64_HVT \
  saed32_hvt_std/SHFILL3_HVT \
  saed32_hvt_std/SHFILL2_HVT \
  saed32_hvt_std/SHFILL1_HVT]

# HVT filler
set FILLER_HVT [list \
  SHFILL128_HVT \
  SHFILL64_HVT \
  SHFILL3_HVT \
  SHFILL2_HVT \
  SHFILL1_HVT]

create_stdcell_fillers -lib_cells [get_lib_cells $FILLER_HVT]

# must explicitly connect P/G pins to supply nets(logical connections, not physical metal routes)
redirect -tee -file $PATH_STAGE/post_PT_ECO-connect_pg_net.rpt \
  {connect_pg_net}

remove_stdcell_fillers_with_violation

####################  ICV In-Design Metal Fill ####################

#set_app_options -name signoff.create_metal_fill.runset -value ../ref/icv_runsets/saed32nm_1p9m_mfill_rules.rs

#signoff_create_metal_fill

# Or to perform track fill:
# signoff_create_metal_fill -track_fill generic

#==================================================================================#
# CHECK
#==================================================================================#

proc_check_post_route "post_Filler_Insertion"

#==================================================================================#
# Report (Post-Filler_Insertion)
#==================================================================================#

proc_report "post_Filler_Insertion"

#==================================================================================#
# Write
# LEF(tech, STD cell) / netlist / UPF / DEF(floorplan)
# library STD cell spacing rules / SDC / write_script(for PT)
#==================================================================================#

source -echo -verbose Tcl/write_post_Routing.tcl

#==================================================================================#
# Save block
#==================================================================================#

rename_block -to_block cisc/Filler
save_block

#==================================================================================#
# SVF recording OFF
#==================================================================================#

set_svf -off

#==================================================================================#
# Exit
#==================================================================================#

exit
