#==================================================================================#
# Enable/Disable MCMM
#==================================================================================#


# 1: enable / 0: disable
#set ENABLE_MCMM 1
set ENABLE_MCMM 0

if {$ENABLE_MCMM == 1} {
  set MCMM_on_off MCMM_on
} else {
  set MCMM_on_off MCMM_off
}


#==================================================================================#
# Enable/Disable topo or WLM mode
#==================================================================================#


# 1: topo mode / 0: WLM mode
set ENABLE_TOPO 1
#set ENABLE_TOPO 0

if {$ENABLE_TOPO == 1} {
  set TOPO_WLM topo
} else {
  set TOPO_WLM WLM
}


return


