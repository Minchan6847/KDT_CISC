DIR := /home/user/Desktop/all_lab_student/rtl/cisc

Netlist := /home/user/Desktop/all_lab_student/tools_cisc/icc2/MCMM_on/topo/write_7.PT_ECO/netlist/cisc.v
tb_file := $(DIR)/cisc_tb.v
tb_top := cisc_tb

#RUN_OPTS := +neg_tchk
FSDB_FILE := post_layout_min.fsdb

VCS_DEFINES := +define+CLK_PERIOD=1.4
VCS_DEFINES += +define+MIN
VCS_DEFINES += +define+SIM_DESC=\"Post_layout_GLS_MIN\"
VCS_DEFINES += +define+USE_SDF
VCS_DEFINES += +define+SDF_FILE=\"/home/user/Desktop/all_lab_student/tools_cisc/pt/MCMM_on/topo/7.PT_ECO/sdf/cisc-min-3.0.sdf\"
VCS_DEFINES += +define+SDF_LOG=\"logs/sdf_post_layout_min.log\"
VCS_DEFINES += +define+SDF_MODE=\"MINIMUM\"
VCS_DEFINES += +define+FSDB_FILE=\"$(FSDB_FILE)\"