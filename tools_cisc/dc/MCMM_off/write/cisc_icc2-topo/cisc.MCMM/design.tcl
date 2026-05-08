if { [namespace current] != {::69DDBC4A} } { error {This script [file tail [info script]] should not be sourced directly}; }
###################################################################

# Created by write_script -format dctcl for global constraints on Tue Apr 14   \
13:02:18 2026

###################################################################

# Set the current_design #
current_design cisc

set_units -time ns -resistance MOhm -capacitance fF -voltage V -current uA
set_flatten -effort 0 -design [current_design]
set_flatten -minimize 0 -design [current_design]
set_structure false
set_auto_disable_drc_nets
set_local_link_library                                                         \
{saed32hvt_tt0p78v125c.db,saed32hvt_tt0p85v125c.db,saed32hvt_tt1p05v125c.db,saed32hvt_ulvl_tt0p78v125c_i0p78v.db,saed32hvt_ulvl_tt0p85v125c_i0p85v.db,saed32hvt_ulvl_tt1p05v125c_i0p78v.db,saed32hvt_dlvl_tt0p78v125c_i0p78v.db,saed32hvt_dlvl_tt0p85v125c_i0p85v.db,saed32hvt_pg_tt0p78v125c.db,saed32hvt_pg_tt0p85v125c.db,saed32hvt_pg_tt1p05v125c.db,saed32rvt_tt0p78v125c.db,saed32rvt_tt0p85v125c.db,saed32rvt_tt1p05v125c.db,saed32rvt_ulvl_tt0p78v125c_i0p78v.db,saed32rvt_ulvl_tt0p85v125c_i0p85v.db,saed32rvt_ulvl_tt1p05v125c_i0p78v.db,saed32rvt_dlvl_tt0p78v125c_i0p78v.db,saed32rvt_dlvl_tt0p85v125c_i0p85v.db,saed32rvt_pg_tt0p78v125c.db,saed32rvt_pg_tt0p85v125c.db,saed32rvt_pg_tt1p05v125c.db,saed32lvt_tt0p78v125c.db,saed32lvt_tt0p85v125c.db,saed32lvt_tt1p05v125c.db,saed32lvt_ulvl_tt0p78v125c_i0p78v.db,saed32lvt_ulvl_tt0p85v125c_i0p85v.db,saed32lvt_ulvl_tt1p05v125c_i0p78v.db,saed32lvt_dlvl_tt0p78v125c_i0p78v.db,saed32lvt_dlvl_tt0p85v125c_i0p85v.db,saed32lvt_pg_tt0p78v125c.db,saed32lvt_pg_tt0p85v125c.db,saed32lvt_pg_tt1p05v125c.db}
set_register_merging [current_design] 17
set_register_merging [get_cells {mem1/mem_data2_reg[6]}] 17
set_register_merging [get_cells {mem1/mem_data2_reg[5]}] 17
set_register_merging [get_cells {mem1/mem_data2_reg[0]}] 17
set_register_merging [get_cells {mem1/mem_data2_reg[1]}] 17
set_register_merging [get_cells {top_mc1/ir1/ir_out_reg[1]}] 17
set_register_merging [get_cells {top_mc1/pc_logic1/pc_out_reg[0]}] 17
set_register_merging [get_cells {top_mc1/ir1/ir_out_reg[7]}] 17
set_register_merging [get_cells R_1] 17
set_register_merging [get_cells {top_mc1/pc_logic1/pc_out_reg[1]}] 17
set_register_merging [get_cells {top_mc1/state1/state_out_reg[1]_rep1}] 0
set_register_merging [get_cells {top_mc1/mdr1/mdr_out_reg[7]}] 17
set_register_merging [get_cells {top_mc1/mdr1/mdr_out_reg[6]}] 17
set_register_merging [get_cells {top_mc1/mdr1/mdr_out_reg[4]}] 17
set_register_merging [get_cells {top_mc1/state1/state_out_reg[1]}] 0
set_register_merging [get_cells {top_mc1/ir1/ir_out_reg[5]}] 17
set_register_merging [get_cells {top_mc1/ir1/ir_out_reg[6]}] 17
set_register_merging [get_cells {top_mc1/ir1/ir_out_reg[0]}] 17
set_register_merging [get_cells {top_mc1/ir1/ir_out_reg[4]}] 17
set_register_merging [get_cells {top_mc1/pc_logic1/pc_out_reg[2]}] 17
set_register_merging [get_cells {top_mc1/ir1/ir_out_reg[2]}] 17
set_register_merging [get_cells {top_mc1/pc_logic1/pc_out_reg[4]}] 17
set_register_merging [get_cells R_0] 17
set_register_merging [get_cells {mem1/mem_data2_reg[3]}] 17
set_register_merging [get_cells {mem1/mem_data2_reg[2]}] 17
set_register_merging [get_cells {mem1/mem_data2_reg[4]}] 17
set_register_merging [get_cells {mem1/mem_data2_reg[7]}] 17
set_register_merging [get_cells {top_mc1/mdr1/mdr_out_reg[0]_rep1}] 0
set_register_merging [get_cells {top_mc1/acc1/acc_out_reg[0]_rep1}] 0
set_register_merging [get_cells mem1/temp_reg] 17
set_register_merging [get_cells R_5] 17
set_register_merging [get_cells R_4] 17
set_register_merging [get_cells R_3] 17
set_register_merging [get_cells R_2] 17
set_register_merging [get_cells {top_mc1/state1/state_out_reg[0]}] 17
set_register_merging [get_cells {mem1/xn_reg[2]}] 17
set_register_merging [get_cells {mem1/tmp_reg[2]}] 17
set_register_merging [get_cells {mem1/one_reg[2]}] 17
set_register_merging [get_cells {mem1/last_n_reg[2]}] 17
set_register_merging [get_cells {mem1/n_reg[2]}] 17
set_register_merging [get_cells {mem1/xn1_reg[2]}] 17
set_register_merging [get_cells {mem1/xn_reg[6]}] 17
set_register_merging [get_cells {mem1/tmp_reg[6]}] 17
set_register_merging [get_cells {mem1/one_reg[6]}] 17
set_register_merging [get_cells {mem1/last_n_reg[6]}] 17
set_register_merging [get_cells {mem1/n_reg[6]}] 17
set_register_merging [get_cells {mem1/xn1_reg[6]}] 17
set_register_merging [get_cells {mem1/xn_reg[5]}] 17
set_register_merging [get_cells {mem1/tmp_reg[5]}] 17
set_register_merging [get_cells {mem1/one_reg[5]}] 17
set_register_merging [get_cells {mem1/last_n_reg[5]}] 17
set_register_merging [get_cells {mem1/n_reg[5]}] 17
set_register_merging [get_cells {mem1/xn1_reg[5]}] 17
set_register_merging [get_cells {mem1/xn_reg[1]}] 17
set_register_merging [get_cells {mem1/tmp_reg[1]}] 17
set_register_merging [get_cells {mem1/one_reg[1]}] 17
set_register_merging [get_cells {mem1/n_reg[1]}] 17
set_register_merging [get_cells {mem1/xn1_reg[1]}] 17
set_register_merging [get_cells {mem1/last_n_reg[1]}] 17
set_register_merging [get_cells {mem1/xn_reg[4]}] 17
set_register_merging [get_cells {mem1/tmp_reg[4]}] 17
set_register_merging [get_cells {mem1/one_reg[4]}] 17
set_register_merging [get_cells {mem1/last_n_reg[4]}] 17
set_register_merging [get_cells {mem1/n_reg[4]}] 17
set_register_merging [get_cells {mem1/xn1_reg[4]}] 17
set_register_merging [get_cells {mem1/xn_reg[3]}] 17
set_register_merging [get_cells {mem1/tmp_reg[3]}] 17
set_register_merging [get_cells {mem1/one_reg[3]}] 17
set_register_merging [get_cells {mem1/n_reg[3]}] 17
set_register_merging [get_cells {mem1/xn1_reg[3]}] 17
set_register_merging [get_cells {mem1/last_n_reg[3]}] 17
set_register_merging [get_cells {mem1/n_reg[7]}] 17
set_register_merging [get_cells {mem1/n_reg[0]}] 17
set_register_merging [get_cells {mem1/last_n_reg[7]}] 17
set_register_merging [get_cells {mem1/last_n_reg[0]}] 17
set_register_merging [get_cells {mem1/xn_reg[7]}] 17
set_register_merging [get_cells {mem1/tmp_reg[7]}] 17
set_register_merging [get_cells {mem1/tmp_reg[0]}] 17
set_register_merging [get_cells {mem1/one_reg[7]}] 17
set_register_merging [get_cells {mem1/one_reg[0]}] 17
set_register_merging [get_cells {mem1/xn1_reg[7]}] 17
set_register_merging [get_cells {mem1/xn1_reg[0]}] 17
set_register_merging [get_cells {mem1/xn_reg[0]}] 17
set_register_merging [get_cells {top_mc1/acc1/acc_out_reg[2]}] 17
set_register_merging [get_cells {top_mc1/mdr1/mdr_out_reg[2]}] 17
set_register_merging [get_cells {top_mc1/acc1/acc_out_reg[6]}] 17
set_register_merging [get_cells {top_mc1/acc1/acc_out_reg[5]}] 17
set_register_merging [get_cells {top_mc1/mdr1/mdr_out_reg[5]}] 17
set_register_merging [get_cells {top_mc1/acc1/acc_out_reg[1]}] 17
set_register_merging [get_cells {top_mc1/mdr1/mdr_out_reg[1]}] 17
set_register_merging [get_cells {top_mc1/acc1/acc_out_reg[4]}] 17
set_register_merging [get_cells {top_mc1/acc1/acc_out_reg[3]}] 17
set_register_merging [get_cells {top_mc1/mdr1/mdr_out_reg[3]}] 17
set_register_merging [get_cells {top_mc1/pc_logic1/pc_out_reg[3]}] 17
set_register_merging [get_cells {top_mc1/ir1/ir_out_reg[3]}] 17
set_register_merging [get_cells {top_mc1/acc1/acc_out_reg[7]}] 17
set_register_merging [get_cells {top_mc1/acc1/acc_out_reg[0]}] 0
set_register_merging [get_cells {top_mc1/mdr1/mdr_out_reg[0]}] 0
