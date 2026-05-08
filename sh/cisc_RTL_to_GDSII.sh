#!/bin/sh

# Run: ./cisc_RTL_to_GDSII.sh | tee -i cisc_RTL_to_GDSII.log

echo "***************** Start: cisc_RTL_to_GDSII.sh *****************"

#==================================================================================#
# MCMM: on/off
# DC mode: topo/WLM
#==================================================================================#

#source ./mode_setting.tcl
MCMM_on_off=MCMM_on
TOPO_WLM=topo

#==================================================================================#
# Path
#==================================================================================#

TOOLS_CISC_PATH="/home/user/Desktop/all_lab_student/tools_cisc"

#==================================================================================#
# Run Selection
#==================================================================================#

RUN_FS=0       # Functional Simulation
RUN_FS_VERDI=0 # Open Verdi for Functional Simulation

RUN_DC=0
RUN_FM_post_DC=0
RUN_GLS_post_DC=0
RUN_GLS_post_DC_VERDI=0 # Open Verdi for Gate-level Simulation after DC

RUN_ICC2_LM=0 # Library Manager
RUN_ICC2_DL=0 # Design Library # must remove a .nlib folder
RUN_ICC2_PNR=0

RUN_STAR_RC=0

# PT ECO: Physical-aware Timing ECOs
RUN_PT_ECO=0
RUN_ICC2_PT_ECO=0
RUN_STAR_RC_post_PT_ECO=0
RUN_PT_post_PT_ECO=0
RUN_FM_post_PT_ECO=0

RUN_GLS_post_PT_ECO=0       # Gate-level Simulation after PT ECO
RUN_GLS_post_PT_ECO_VERDI=1 # Open Verdi for Gate-level Simulation after PT ECO

RUN_ICC2_FILLER=0

#==================================================================================#
# VCS: Functional Simulation
#==================================================================================#

run_vcs() {
  stage="$1"    # rtl | post_dc | post_layout
  scenario="$2" # none | max | min | func_0p85v
  OUTROOT="$MCMM_on_off/$TOPO_WLM"

  cd "$TOOLS_CISC_PATH/vcs" || exit 1

  case "$stage" in
  rtl)
    case_name="rtl"
    target="test"
    ;;
  post_dc)
    target="gate_test"
    case "$scenario" in
    max) case_name="post_dc_func_0p78v" ;;
    func_0p85v) case_name="post_dc_func_0p85v" ;;
    min) case_name="post_dc_func_1p05v" ;;
    *)
      echo "[ERROR] post_dc requires max|min"
      exit 1
      ;;
    esac
    ;;
  post_layout)
    target="gate_test"
    case "$scenario" in
    max) case_name="post_layout_max" ;;
    min) case_name="post_layout_min" ;;
    *)
      echo "[ERROR] post_layout requires max|min"
      exit 1
      ;;
    esac
    ;;
  *)
    echo "[ERROR] unknown stage: $stage"
    exit 1
    ;;
  esac

  echo "***************** Start VCS ($case_name / $target) *****************"

  make clean CASE="$case_name" OUTROOT="$OUTROOT" || exit 1
  make "$target" CASE="$case_name" OUTROOT="$OUTROOT" || exit 1

  echo "***************** Finish VCS ($case_name / $target) *****************"
}

open_verdi() {
  case_name="$1"
  OUTROOT="$MCMM_on_off/$TOPO_WLM"

  cd "$TOOLS_CISC_PATH/vcs" || exit 1

  make verdi CASE="$case_name" OUTROOT="$OUTROOT"
}

if [ $RUN_FS -eq 1 ]; then
  run_vcs rtl
fi

if [ $RUN_FS_VERDI -eq 1 ]; then
  open_verdi rtl
fi

#==================================================================================#
# DC
# Synthesis
#==================================================================================#

func_dc() {
  cd $TOOLS_CISC_PATH/dc
  pwd

  echo "***************** Start the Synthesis using DC *****************"

  dc_shell -topo -f Tcl/dc.tcl | tee -i $MCMM_on_off/dc-$TOPO_WLM.log

  echo "***************** Finish the Synthesis using DC *****************"
  # error check
}

if [ $RUN_DC -eq 1 ]; then
  func_dc
fi

#==================================================================================#
# Formality
# LEC(Logic Equivalence check) between RTL and gate-level netlist after DC
#==================================================================================#

func_fm() {
  cd $TOOLS_CISC_PATH/fm
  pwd

  PATH_COMP_TARGET="Tcl/comparison_target"
  rm -rf $PATH_COMP_TARGET/comparison_target.tcl
  cp $PATH_COMP_TARGET/$1.tcl $PATH_COMP_TARGET/comparison_target.tcl

  echo "***************** Start the LEC using Formality ($1) *****************"

  fm_shell -f Tcl/fm.tcl | tee -i $MCMM_on_off/$TOPO_WLM/$1/fm_shell.log

  echo "***************** Finish the LEC using Formality ($1) *****************"
  # error check
}

if [ $RUN_FM_post_DC -eq 1 ]; then
  func_fm "DC"
fi

#==================================================================================#
# VCS: Gate-level Simulation
# Post DC
#==================================================================================#

# func_vcs() {
#   cd $TOOLS_CISC_PATH/vcs
#   pwd

#   echo "***************** Start the Gate-level Simulation using VCS (Post DC) *****************"

#   make clean     # | tee -i make_clean.log
#   make gate_test # | tee -i make_gate_test.log
#   make verdi     # | tee -i make_verdi.log

#   echo "***************** Finish the Gate-level Simulation using VCS (Post DC) *****************"
#   # error check
# }

if [ $RUN_GLS_post_DC -eq 1 ]; then
  run_vcs post_dc max
  run_vcs post_dc func_0p85v
  run_vcs post_dc min
fi

if [ $RUN_GLS_post_DC_VERDI -eq 1 ]; then
  open_verdi post_dc_func_0p78v
  open_verdi post_dc_func_0p85v
  open_verdi post_dc_func_1p05v
fi

#==================================================================================#
# ICC II
# Library Manager
#==================================================================================#

if [ $RUN_ICC2_LM -eq 1 ]; then
  cd $TOOLS_CISC_PATH/icc2
  pwd

  ICC2_LM_STAGES=(
    "1-2.NDM"
  )

  for icc2_lm_stage in "${ICC2_LM_STAGES[@]}"; do
    echo "***************** Start the $icc2_lm_stage stage *****************"
    icc2_lm_shell -f Tcl/$icc2_lm_stage.tcl | tee -i $MCMM_on_off/$TOPO_WLM/icc2_shell-$icc2_lm_stage.log
    echo "***************** Finish the $icc2_lm_stage stage *****************"
    # error check
  done
fi

#==================================================================================#
# ICC II
# Create Design Library
#==================================================================================#

if [ $RUN_ICC2_DL -eq 1 ]; then
  cd $TOOLS_CISC_PATH/icc2
  pwd

  icc2_dl_stage="2.Design_Library"
  echo "***************** Start the $icc2_dl_stage stage *****************"
  icc2_shell -f Tcl/$icc2_dl_stage.tcl | tee -i $MCMM_on_off/$TOPO_WLM/icc2_shell-$icc2_dl_stage.log
  echo "***************** Finish the $icc2_dl_stage stage *****************"
  # error check
fi

#==================================================================================#
# ICC II
# Place and Route
#==================================================================================#

if [ $RUN_ICC2_PNR -eq 1 ]; then
  cd $TOOLS_CISC_PATH/icc2
  pwd

  ICC2_PNR_STAGES=(
    "3.Floorplan"
    "4.Placement"
    "5.CTS"
    "6.Routing"
  )

  for icc2_pnr_stage in "${ICC2_PNR_STAGES[@]}"; do
    echo "***************** Start the $icc2_pnr_stage stage *****************"
    icc2_shell -f Tcl/$icc2_pnr_stage.tcl | tee -i $MCMM_on_off/$TOPO_WLM/icc2_shell-$icc2_pnr_stage.log
    echo "***************** Finish the $icc2_pnr_stage stage *****************"
    # error check
  done
fi

#==================================================================================#
# STAR RC
#==================================================================================#

func_star_rc() {
  cd $TOOLS_CISC_PATH/starrc/STARRC-RM_Q-2019.12-SP4
  pwd

  echo "***************** Start the STAR RC Extraction ($1) *****************"

  #./rm_setup/run_starrc | tee -i run_starrc.log
  #./rm_setup/run_starrc

  PATH_STARRC_SCRIPTS="./rm_starrc_scripts"
  StarXtract -clean $PATH_STARRC_SCRIPTS/$1 $PATH_STARRC_SCRIPTS/star_cmd_gate

  echo "***************** Finish the STAR RC Extraction ($1) *****************"
}

if [ $RUN_STAR_RC -eq 1 ]; then
  func_star_rc "6.Routing"
fi

#==================================================================================#
# PrimeTime
# Physical-aware ECOs
#==================================================================================#

func_pt_eco() {
  cd $TOOLS_CISC_PATH/pt
  pwd

  # set DESIGN_REF_DATA_PATH "../icc2/MCMM_on/topo/write_6.Routing"
  # set SPEF_PATH "../starrc/STARRC-RM_Q-2019.12-SP4/MCMM_on/topo/6.Routing/spef"
  # or
  # set DESIGN_REF_DATA_PATH "../icc2/MCMM_on/topo/write_7.PT_ECO"
  # set SPEF_PATH "../starrc/STARRC-RM_Q-2019.12-SP4/MCMM_on/topo/7.PT_ECO/spef"
  PATH_DESIGN_REF="rm_setup/design_ref_data_path"
  rm -rf $PATH_DESIGN_REF/design_ref_data_path.tcl
  cp $PATH_DESIGN_REF/${1}.tcl $PATH_DESIGN_REF/design_ref_data_path.tcl

  # set REPORTS_DIR "MCMM_on/topo/6.Routing/"
  # or
  # set REPORTS_DIR "MCMM_on/topo/7.PT_ECO/"
  PATH_REPORTS="Tcl/reports_dir_setting"
  rm -rf $PATH_REPORTS/reports_dir_setting.tcl
  cp $PATH_REPORTS/${1}.tcl $PATH_REPORTS/reports_dir_setting.tcl

  for min_max in "min" "max"; do
    echo "***************** Start the PT with ${min_max} condition ($1) *****************"

    rm -rf Tcl/min_max_setting/min_max_setting.tcl
    cp Tcl/min_max_setting/enable_${min_max}.tcl Tcl/min_max_setting/min_max_setting.tcl

    pt_shell -f Tcl/pt.tcl | tee -i $MCMM_on_off/$TOPO_WLM/$1/pt-${min_max}.log

    echo "***************** Finish the PT with ${min_max} condition ($1) *****************"
  done

  echo "***************** Start the PT(in DMSA mode) ECO ($1) *****************"
  pt_shell -multi_scenario -f Tcl/master_pt.tcl | tee -i $MCMM_on_off/$TOPO_WLM/$1/master_pt.log
  echo "***************** Finish the PT(in DMSA mode) ECO ($1) *****************"
}

if [ $RUN_PT_ECO -eq 1 ]; then
  func_pt_eco "6.Routing"
fi

#==================================================================================#
# ICC II
# Apply PT ECO
#==================================================================================#

if [ $RUN_ICC2_PT_ECO -eq 1 ]; then
  cd $TOOLS_CISC_PATH/icc2
  pwd

  icc2_pt_eco_stage="7.PT_ECO"

  echo "***************** Start the $icc2_pt_eco_stage stage *****************"

  icc2_shell -f Tcl/$icc2_pt_eco_stage.tcl | tee -i $MCMM_on_off/$TOPO_WLM/icc2_shell-$icc2_pt_eco_stage.log

  echo "***************** Finish the $icc2_pt_eco_stage stage *****************"
  # error check

fi

#==================================================================================#
# STAR RC
# Post PT ECO
#==================================================================================#

if [ $RUN_STAR_RC_post_PT_ECO -eq 1 ]; then
  func_star_rc "7.PT_ECO"
fi

#==================================================================================#
# PrimeTime
# Post PT ECO
#==================================================================================#

if [ $RUN_PT_post_PT_ECO -eq 1 ]; then
  func_pt_eco "7.PT_ECO"
fi

#==================================================================================#
# Formality
# LEC(Logic Equivalence check) between RTL and gate-level netlist after PT ECO
#==================================================================================#

if [ $RUN_FM_post_PT_ECO -eq 1 ]; then
  func_fm "ICC2_7.PT_ECO"
fi

#==================================================================================#
# VCS: Gate-level Simulation
# Post PT ECO
#==================================================================================#

if [ $RUN_GLS_post_PT_ECO -eq 1 ]; then
  run_vcs post_layout max
  run_vcs post_layout min
fi

if [ $RUN_GLS_post_PT_ECO_VERDI -eq 1 ]; then
  open_verdi post_layout_max
  open_verdi post_layout_min
fi

#==================================================================================#
# ICC II
# Insert Filler cells
#==================================================================================#

if [ $RUN_ICC2_FILLER -eq 1 ]; then
  cd $TOOLS_CISC_PATH/icc2
  pwd

  icc2_pt_eco_stage="8.Filler"

  echo "***************** Start the $icc2_pt_eco_stage stage *****************"

  icc2_shell -f Tcl/$icc2_pt_eco_stage.tcl | tee -i $MCMM_on_off/$TOPO_WLM/icc2_shell-$icc2_pt_eco_stage.log

  echo "***************** Finish the $icc2_pt_eco_stage stage *****************"
  # error check
fi

#==================================================================================#
# Exit
#==================================================================================#

echo "***************** Exit: cisc_RTL_to_GDSII.sh *****************"

exit 0
