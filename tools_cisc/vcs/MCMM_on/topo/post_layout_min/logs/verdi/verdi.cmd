simSetSimulator "-vcssv" -exec "simv" -args
debImport "-dbdir" "simv.daidir"
debLoadSimResult \
           /home/user/Desktop/all_lab_student/tools_cisc/vcs/MCMM_on/topo/post_layout_min/post_layout_min.fsdb
wvCreateWindow
verdiSetActWin -dock widgetDock_MTB_SOURCE_TAB_1
verdiDockWidgetSetCurTab -dock widgetDock_<Inst._Tree>
verdiSetActWin -dock widgetDock_<Inst._Tree>
srcHBSelect "cisc_tb.U0" -win $_nTrace1
srcSetScope "cisc_tb.U0" -delim "." -win $_nTrace1
srcHBSelect "cisc_tb.U0" -win $_nTrace1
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
wvSetCursor -win $_nWave2 783978.940428 -snap {("G2" 0)}
wvZoom -win $_nWave2 0.000000 805104.121457
wvSelectGroup -win $_nWave2 {G2}
wvSelectSignal -win $_nWave2 {( "U0" 17 )} 
wvSetPosition -win $_nWave2 {("U0" 17)}
wvExpandBus -win $_nWave2
wvSetPosition -win $_nWave2 {("U0" 23)}
wvSelectSignal -win $_nWave2 {( "U0" 16 )} 
wvSetPosition -win $_nWave2 {("U0" 16)}
wvExpandBus -win $_nWave2
wvSetPosition -win $_nWave2 {("U0" 31)}
wvSelectGroup -win $_nWave2 {G2}
wvSetCursor -win $_nWave2 304533.311413 -snap {("G2" 0)}
wvSelectSignal -win $_nWave2 {( "U0" 7 )} 
wvSelectSignal -win $_nWave2 {( "U0" 7 )} 
wvSelectSignal -win $_nWave2 {( "U0" 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 \
           22 23 24 25 26 27 28 29 30 31 )} 
wvSelectSignal -win $_nWave2 {( "U0" 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 \
           22 23 24 25 26 27 28 29 30 31 )} 
wvSetRadix -win $_nWave2 -format UDec
wvSetCursor -win $_nWave2 104304.987395 -snap {("G2" 0)}
wvSelectGroup -win $_nWave2 {G2}
wvSelectSignal -win $_nWave2 {( "U0" 16 )} 
wvSetPosition -win $_nWave2 {("U0" 16)}
wvCollapseBus -win $_nWave2
wvSetPosition -win $_nWave2 {("U0" 16)}
wvSetPosition -win $_nWave2 {("U0" 23)}
wvSelectSignal -win $_nWave2 {( "U0" 16 )} 
wvSetPosition -win $_nWave2 {("U0" 16)}
wvExpandBus -win $_nWave2
wvSetPosition -win $_nWave2 {("U0" 31)}
wvSelectSignal -win $_nWave2 {( "U0" 25 )} 
wvSetPosition -win $_nWave2 {("U0" 25)}
wvCollapseBus -win $_nWave2
wvSetPosition -win $_nWave2 {("U0" 25)}
wvSetPosition -win $_nWave2 {("U0" 26)}
wvSelectSignal -win $_nWave2 {( "U0" 25 )} 
wvSetPosition -win $_nWave2 {("U0" 25)}
wvExpandBus -win $_nWave2
wvSetPosition -win $_nWave2 {("U0" 31)}
wvSelectGroup -win $_nWave2 {G2}
wvSelectGroup -win $_nWave2 {G2}
verdiWindowResize -win $_Verdi_1 "732" "230" "1440" "752"
wvZoom -win $_nWave2 0.000000 63328.028061
wvZoom -win $_nWave2 0.000000 53182.357863
wvSetCursor -win $_nWave2 45677.155250 -snap {("G2" 0)}
wvZoom -win $_nWave2 0.000000 48137.877418
wvZoomOut -win $_nWave2
wvZoom -win $_nWave2 0.000000 48388.450522
wvZoomOut -win $_nWave2
wvZoom -win $_nWave2 0.000000 46442.721458
wvZoomOut -win $_nWave2
wvZoom -win $_nWave2 0.000000 50096.844213
wvZoomOut -win $_nWave2
wvZoom -win $_nWave2 0.000000 49715.396160
verdiWindowResize -win $_Verdi_1 "840" "290" "1440" "752"
wvSetCursor -win $_nWave2 283.907719 -snap {("U0" 1)}
wvSetCursor -win $_nWave2 1419.538596 -snap {("U0" 2)}
wvSetCursor -win $_nWave2 4479.432903 -snap {("U0" 1)}
wvSetCursor -win $_nWave2 16277.375900 -snap {("G2" 0)}
wvZoomAll -win $_nWave2
wvZoom -win $_nWave2 0.000000 807298.703680
verdiWindowResize -win $_Verdi_1 "665" "273" "1440" "752"
debExit
