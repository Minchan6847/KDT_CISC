# icc2_lm_shell -f Tcl/1-2.NDM.tcl | tee -i icc2_lm_shell-1-2.NDM.log

# source rm_setup/common_setup.tcl

set TECH_FILE "../../tech/milkyway/saed32nm_1p9m_mw.tf"

create_workspace EXPLORE -flow exploration -technology $TECH_FILE

#read_db [glob ../../lib/stdcell_hvt/db_nldm_gm/*tt*125*.db]
#read_db [glob ../../lib/stdcell_rvt/db_nldm/*tt*125*.db]
#read_db [glob ../../lib/stdcell_lvt/db_nldm/*tt*125*.db]
read_db [glob ../../lib/dbs_nwell/saed32*.db]

read_lef [glob ../../lib/stdcell_hvt/lef/*.lef]
read_lef [glob ../../lib/stdcell_rvt/lef/*.lef]
read_lef [glob ../../lib/stdcell_lvt/lef/*.lef]

group_libs
write_workspace -file Tcl/lib_template.tcl

#set_pvt_configuration -clear_filter all -add -name tt_0p78_0p85_1p05_125 \
  -process_numbers {1} -voltages {0.78 0.85 1.05} -temperatures {125}
#set_app_options -name lib.logic_model.auto_remove_incompatible_timing_designs -value true

#start_gui
set_app_options -name lib.workspace.explore_create_aggregate -value true

process_workspaces -check_options "-details all" -directory ndm -output saed32nm.ndm -force
#process_workspaces -check_options "-allow_missing -details all" -output saed32nm.ndm -force
# check_workspace
# commit_workspace

exit
