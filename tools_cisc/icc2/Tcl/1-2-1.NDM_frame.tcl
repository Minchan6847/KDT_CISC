#icc2_lm_shell -f Tcl/1-2-1.NDM_frame.tcl | tee -i icc2_lm_shell-1-2-1.NDM_frame.log

set search_path "\
. \
../../lib/stdcell_hvt/ndms \
../../lib/stdcell_rvt/ndms \
../../lib/stdcell_lvt/ndms \
../../lib/sram/ndms\
"

set REFERENCE_LIBRARY "\
saed32hvt_dlvl_tt0p_v.ndm \
saed32hvt_pg_tt_v125c.ndm \
saed32hvt_tt_v125c.ndm \
saed32hvt_pg_v125c.ndm \
saed32hvt_dlvl_v.ndm \
saed32hvt_ulvl_tt_v.ndm \
saed32hvt_v125c.ndm \
saed32hvt_tt0p_v125c.ndm \
\
saed32lvt_pg_c.ndm \
saed32lvt_c.ndm \
saed32lvt_dlvl_v.ndm \
saed32lvt_ulvl_v.ndm \
\
saed32rvt_pg_c.ndm \
saed32rvt_c.ndm \
saed32rvt_dlvl_v.ndm \
saed32rvt_ulvl_v.ndm \
\
sram2rw16x4_tt1p_v125c.ndm\
"

#source rm_setup/common_setup.tcl

set TECH_FILE "../../tech/milkyway/saed32nm_1p9m_mw.tf"

create_workspace EXPLORE -flow exploration -technology $TECH_FILE

#foreach frame [glob ../../lib/stdcell_hvt/ndms/*.ndm] {read_ndm $frame}
#foreach frame [glob ../../lib/stdcell_rvt/ndms/*.ndm] {read_ndm $frame}
#foreach frame [glob ../../lib/stdcell_lvt/ndms/*.ndm] {read_ndm $frame}

foreach frame $REFERENCE_LIBRARY {read_ndm $frame}

group_libs
#write_workspace -file Tcl/lib_template.tcl

#set_app_options -name lib.workspace.explore_create_aggregate -value true
#process_workspaces -check_options "-details all" -directory ndm -output saed32nm.ndm -force

#process_workspaces -check_options "-allow_missing -details all" -output saed32nm.ndm
#check_workspace
#commit_workspace

#exit

