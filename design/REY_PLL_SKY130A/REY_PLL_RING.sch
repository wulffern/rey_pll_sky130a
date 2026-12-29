v {xschem version=3.4.7 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
T {REY_PLL_RING: seven current starved stages, xstg[k] drives N<k>} -1450 -820 0 0 0.5 0.5 {}
C {devices/ipin.sym} -1400 -740 0 0 {name=p0 lab=VDD_1V8}
C {devices/ipin.sym} -1240 -740 0 0 {name=p1 lab=VSS}
C {devices/ipin.sym} -1080 -740 0 0 {name=p2 lab=VBP}
C {devices/ipin.sym} -920 -740 0 0 {name=p3 lab=VCTRL}
C {devices/opin.sym} -760 -740 0 0 {name=p4 lab=N6}
C {REY_PLL_SKY130A/REY_PLL_ROSC_STAGE.sym} -400 -350 0 0 {name=xstg[6:0]}
C {devices/lab_pin.sym} -550 -440 0 0 {name=l1 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -550 -420 0 0 {name=l2 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} -550 -400 0 0 {name=l3 sig_type=std_logic lab=VBP}
C {devices/lab_pin.sym} -550 -380 0 0 {name=l4 sig_type=std_logic lab=VCTRL}
C {devices/lab_pin.sym} -550 -360 0 0 {name=l5 sig_type=std_logic lab=N5,N4,N3,N2,N1,N0,N6}
C {devices/lab_pin.sym} -250 -440 2 0 {name=l6 sig_type=std_logic lab=N6,N5,N4,N3,N2,N1,N0}
P 4 5 -1520 -860 -20 -860 -20 -200 -1520 -200 -1520 -860 {dash=4}
