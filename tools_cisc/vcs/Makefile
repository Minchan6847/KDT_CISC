# Makefile for SystemVerilog Testbench

SHELL := /bin/bash

CASE ?= rtl # rtl, post_dc_max, post_dc_min, post_layout_max, post_layout_min
# ?= : Conditional Assignment - If CASE is not set in the environment, it will default to "rtl".
OUTROOT ?= MCMC_on/topo # $MCMM_on_off/$TOPO_WLM

include cases/$(CASE).mk

WORKING_DIR := $(OUTROOT)/$(CASE)

.PHONY: clean prep test gate_test verdi

#########################################################################

default: test

prep:
	mkdir -p $(WORKING_DIR)/logs

clean:
	rm -rf $(WORKING_DIR)

test: prep compile run fsdb_to_saif

gate_test: prep gate_compile gate_run fsdb_to_saif

#########################################################################

compile:
	cd $(WORKING_DIR) && \
	pwd && \
	vcs $(RTL) $(tb_file) -top $(tb_top) \
	    -o simv \
	    -l logs/vcs_compile.log \
		$(VCS_DEFINES) \
		-sverilog -kdb -debug_access+all -full64
# -lca
# +vcs+vcdpluson # for VPD generation

run:
	cd $(WORKING_DIR) && \
	pwd && \
	./simv -l logs/simv.log +ntb_random_seed=10 $(run_opts) +tb_log_level=1

gate_compile:
	cd $(WORKING_DIR) && \
	pwd && \
	vcs $(Netlist) $(tb_file) -top $(tb_top) \
		-o simv \
		-l logs/vcs_compile.log \
		-v ../../../src/* \
		$(VCS_DEFINES) -timescale=1ns/1ps -negdelay +neg_tchk \
		-sverilog -kdb -debug_access+all -full64 
# -timescale=1ns/1fs
# -lca

#gate_compile:
#	vcs -l logs/vcs_gate.log -sverilog -kdb -debug_access+all -lca -full64 -top $(tb_top) -o simv $(Netlist) $(tb_file) +define+GATE_SIM -timescale=1ns/1ps -v ./src/* +vcs+vcdpluson -sdf typ:tb_top.dut:ase.sdf +sdfmax +sdfverbose +sdfnoerror

gate_run:
	cd $(WORKING_DIR) && \
	pwd && \
	./simv -l logs/simv.log +fsdb+autofly
#	./simv -l logs/simv.log +fsdb+autofly +fsdbfile+wave.fsdb
#	./simv -l logs/simv.log +fsdb+autofly +fsdbfile+wave.fsdb +fsdb+dumpvars+0
#	./simv -l logs/simv.log +ntb_random_seed=$(seed) $(run_opts)

fsdb_to_saif:
	cd $(WORKING_DIR) && \
	pwd && \
	fsdb2saif $(FSDB_FILE) -o activity_from_fsdb-$(CASE).saif -bt 5600ps -et 662900ps

verdi:
	cd $(WORKING_DIR) && \
	pwd && \
	verdi -ssf $(FSDB_FILE) \
	      -logfile logs/verdi/verdi.log \
		  -dbdir simv.daidir -nologo &
#	verdi -dbdir simv.daidir -ssf wave.fsdb -nologo &
#	verdi -dbdir simv.daidir -ssf wave.fsdb -undockWin -nologo &
#	verdi -ssf novas.fsdb -undockWin -nologo &

#########################################################################

dve:
	dve -vpd vcdplus.vpd -full64 &

verdi_debug:
	./simv -l logs/simv.log -gui=verdi +ntb_random_seed=$(seed) $(run_opts) +tb_log_level=1
#	./simv -l logs/simv.log -gui=verdi +ntb_random_seed=$(seed) $(run_opts) +tb_log_level=1

verdi_debug_gate:
	./simv -l logs/simv.log -gui=verdi +ntb_random_seed=$(seed) $(run_opts) +tb_log_level=1

debug:
	./simv -l logs/simv.log -gui=dve +ntb_random_seed=$(seed) $(run_opts)

saif:
	vcd2saif -i wave.vcd -o activity.saif

original: nuke copy

copy:
	cp ../../solutions/$(LAB_DIR)/*.sv .
	cp ../../solutions/$(LAB_DIR)/test.sv.orig test.sv

mycopy:
	cp ../lab1/*.sv .

solution: nuke
	cp ../../solutions/$(LAB_DIR)/*.sv .

nuke: clean
	rm -rf *.v* *.sv include .*.lock .*.old DVE* *.tcl *.h *.rc *.ses *.ses.* *.dat elab*

help:
	@echo ==========================================================================
	@echo  " 								       "
	@echo  " USAGE: make target <seed=xxx>                                         "
	@echo  " 								       "
	@echo  " ------------------------- Test TARGETS ------------------------------ "
	@echo  " test       => Compile TB and DUT files, runs the simulation.          "
	@echo  " compile    => Compile the TB and DUT. Generates dve and verdi output  "
	@echo  " bad        => Compile TB and BAD DUT files, Run the simulation.      "
	@echo  " run        => Run the simulation.                                     "
	@echo  " dve        => Run dve in post-processing mode.          "
	@echo  "                                                                       "
	@echo  " verdi      => Run verdi in post-processing mode.          "
	@echo  " verdi_gui  => Run simulation interactively with verdi.                "
	@echo  "               All verdi targets must have Verdi installed.            "
	@echo  "                                                                       "
	@echo  " debug      => Runs simulation interactively with dve.                 "
	@echo  " clean      => Remove all intermediate simv and log files.             "
	@echo  "                                                                       "
	@echo  " -------------------- ADMINISTRATIVE TARGETS ------------------------- "
	@echo  " help       => Displays this message.                                  "
	@echo  " solution   => Copies all files from solutions directory.              "
	@echo  " nuke       => Erase all files except Makefile. "
	@echo  " original   => Erase all files except Makefile. Restore files to original"
	@echo  " copy       => Copy files before starting this lab first time."
	@echo  " mycopy     => Copy files from last lab before starting this lab"
	@echo  "								       "
	@echo ==========================================================================

