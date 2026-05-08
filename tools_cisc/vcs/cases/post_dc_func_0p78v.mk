DIR := /home/user/Desktop/all_lab_student/rtl/cisc

Netlist := /home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/mapped/cisc-topo.v
tb_file := $(DIR)/cisc_tb.v
tb_top := cisc_tb

scenario := func_0p78v

#RUN_OPTS := +neg_tchk
FSDB_FILE := post_dc_$(scenario).fsdb

VCS_DEFINES := +define+CLK_PERIOD=1.4
VCS_DEFINES += +define+SIM_DESC=\"Post_synthesis_GLS_$(scenario)\"
VCS_DEFINES += +define+USE_SDF
VCS_DEFINES += +define+SDF_FILE=\"/home/user/Desktop/all_lab_student/tools_cisc/dc/MCMM_on/write/sdf/cisc-topo-$(scenario)-2.1.sdf\"
VCS_DEFINES += +define+SDF_LOG=\"logs/sdf_post_dc_$(scenario).log\"
VCS_DEFINES += +define+SDF_MODE=\"MAXIMUM\"
VCS_DEFINES += +define+FSDB_FILE=\"$(FSDB_FILE)\"