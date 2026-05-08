simSetSimulator "-vcssv" -exec "simv" -args
debImport "-dbdir" "simv.daidir"
debLoadSimResult \
           /home/user/Desktop/all_lab_student/tools_cisc/vcs/MCMM_on/topo/post_layout_max/post_layout_max.fsdb
wvCreateWindow
verdiSetActWin -dock widgetDock_MTB_SOURCE_TAB_1
verdiWindowResize -win $_Verdi_1 "386" "168" "1440" "752"
srcHBSelect "cisc_tb.U0" -win $_nTrace1
srcSetScope "cisc_tb.U0" -delim "." -win $_nTrace1
srcHBSelect "cisc_tb.U0" -win $_nTrace1
verdiSetActWin -dock widgetDock_<Inst._Tree>
srcHBAddObjectToWave -clipboard
wvDrop -win $_nWave2
srcDeselectAll -win $_nTrace1
verdiSetActWin -dock widgetDock_MTB_SOURCE_TAB_1
srcSelect -win $_nTrace1 -range {27 39 1 1 1 1} -backward
srcAddSelectedToWave -clipboard -win $_nTrace1
wvDrop -win $_nWave2
verdiDockWidgetMaximize -dock windowDock_nWave_2
wvZoomAll -win $_nWave2
verdiSetActWin -win $_nWave2
wvSetCursor -win $_nWave2 780458.076923 -snap {("G2" 0)}
wvSelectSignal -win $_nWave2 {( "U0" 7 )} 
wvSelectSignal -win $_nWave2 {( "U0" 7 8 9 10 11 12 13 14 15 16 17 18 )} 
wvSelectSignal -win $_nWave2 {( "U0" 7 8 9 10 11 12 13 14 15 16 17 18 )} 
wvSetRadix -win $_nWave2 -format UDec
wvSetCursor -win $_nWave2 466514.414401 -snap {("G2" 0)}
wvSetCursor -win $_nWave2 482358.300174 -snap {("G2" 0)}
wvSetCursor -win $_nWave2 703585.890399 -snap {("G2" 0)}
wvSetCursor -win $_nWave2 407246.545402 -snap {("U0" 0)}
wvSetCursor -win $_nWave2 401378.439560 -snap {("G2" 0)}
wvSelectGroup -win $_nWave2 {G2}
wvSelectGroup -win $_nWave2 {G2}
wvSelectSignal -win $_nWave2 {( "U0" 13 )} 
wvSetPosition -win $_nWave2 {("U0" 13)}
wvExpandBus -win $_nWave2
wvSetPosition -win $_nWave2 {("U0" 20)}
wvSelectSignal -win $_nWave2 {( "U0" 16 )} 
wvSetPosition -win $_nWave2 {("U0" 16)}
wvExpandBus -win $_nWave2
wvSetPosition -win $_nWave2 {("U0" 23)}
wvSelectSignal -win $_nWave2 {( "U0" 20 )} 
wvSetPosition -win $_nWave2 {("U0" 20)}
wvExpandBus -win $_nWave2
wvSetPosition -win $_nWave2 {("U0" 31)}
wvSelectSignal -win $_nWave2 {( "U0" 20 )} 
wvSetPosition -win $_nWave2 {("U0" 20)}
wvCollapseBus -win $_nWave2
wvSetPosition -win $_nWave2 {("U0" 20)}
wvSetPosition -win $_nWave2 {("U0" 23)}
wvSelectSignal -win $_nWave2 {( "U0" 16 )} 
wvSetPosition -win $_nWave2 {("U0" 16)}
wvCollapseBus -win $_nWave2
wvSetPosition -win $_nWave2 {("U0" 16)}
wvSetPosition -win $_nWave2 {("U0" 20)}
wvSelectSignal -win $_nWave2 {( "U0" 13 )} 
wvSetPosition -win $_nWave2 {("U0" 13)}
wvCollapseBus -win $_nWave2
wvSetPosition -win $_nWave2 {("U0" 13)}
wvSetPosition -win $_nWave2 {("U0" 18)}
wvSelectSignal -win $_nWave2 {( "U0" 16 )} 
wvSetPosition -win $_nWave2 {("U0" 16)}
wvExpandBus -win $_nWave2
wvSetPosition -win $_nWave2 {("U0" 26)}
wvSelectSignal -win $_nWave2 {( "U0" 25 )} 
wvSetPosition -win $_nWave2 {("U0" 25)}
wvExpandBus -win $_nWave2
wvSetPosition -win $_nWave2 {("U0" 31)}
wvSelectSignal -win $_nWave2 {( "U0" 31 )} 
wvExpandBus -win $_nWave2
wvSelectSignal -win $_nWave2 {( "U0" 31 )} 
wvSetPosition -win $_nWave2 {("U0" 31)}
wvCollapseBus -win $_nWave2
wvSetPosition -win $_nWave2 {("U0" 31)}
wvZoom -win $_nWave2 0.000000 805228.314538
wvSetCursor -win $_nWave2 412571.007068 -snap {("G2" 0)}
wvSelectGroup -win $_nWave2 {G2}
wvSetCursor -win $_nWave2 142459.543282 -snap {("G2" 0)}
wvSelectGroup -win $_nWave2 {G2}
verdiWindowResize -win $_Verdi_1 "199" "199" "1440" "752"
wvZoom -win $_nWave2 0.000000 49528.945155
wvSetCursor -win $_nWave2 1444.725096 -snap {("U0" 2)}
wvSetCursor -win $_nWave2 376.884808 -snap {("U0" 1)}
verdiWindowResize -win $_Verdi_1 "712" "163" "1440" "752"
wvSetCursor -win $_nWave2 1036.433221 -snap {("U0" 1)}
wvSetCursor -win $_nWave2 376.884808 -snap {("U0" 1)}
wvSetCursor -win $_nWave2 1319.096827 -snap {("U0" 2)}
wvSetCursor -win $_nWave2 4648.245963 -snap {("U0" 1)}
verdiWindowResize -win $_Verdi_1 "606" "166" "1440" "752"
verdiWindowResize -win $_Verdi_1 "310" "588" "1440" "752"
debExit
