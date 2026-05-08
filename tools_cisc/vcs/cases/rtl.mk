DIR := /home/user/Desktop/all_lab_student/rtl/cisc

RTL := $(DIR)/cisc.v
tb_file := $(DIR)/cisc_tb.v
tb_top := cisc_tb

#RUN_OPTS :=
FSDB_FILE := rtl.fsdb

VCS_DEFINES := +define+CLK_PERIOD=1.4
VCS_DEFINES += +define+SIM_DESC=\"RTL_simulation\"
VCS_DEFINES += +define+FSDB_FILE=\"$(FSDB_FILE)\"
VCS_DEFINES += +define+DUMP_SAIF