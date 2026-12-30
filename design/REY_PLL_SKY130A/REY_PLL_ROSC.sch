v {xschem version=3.4.7 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
T {REY_PLL_ROSC: TRIM sets the bias, VCTRL steers a part of the ring's current (f falls as VCTRL rises)} -1450 -820 0 0 0.5 0.5 {}
C {devices/ipin.sym} -1400 -740 0 0 {name=p0 lab=VDD_1V8}
C {devices/ipin.sym} -1240 -740 0 0 {name=p1 lab=VSS}
C {devices/ipin.sym} -1080 -740 0 0 {name=p2 lab=TRIM0}
C {devices/ipin.sym} -920 -740 0 0 {name=p3 lab=TRIM1}
C {devices/ipin.sym} -760 -740 0 0 {name=p4 lab=TRIM2}
C {devices/ipin.sym} -600 -740 0 0 {name=p5 lab=VCTRL}
C {devices/opin.sym} -440 -740 0 0 {name=p6 lab=CK}
C {devices/opin.sym} -280 -740 0 0 {name=p7 lab=VBP}
C {REY_PLL_SKY130A/REY_PLL_ROSC_BIAS.sym} -1150 -350 0 0 {name=xbias}
C {devices/lab_pin.sym} -1300 -460 0 0 {name=l1 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} -1300 -440 0 0 {name=l2 sig_type=std_logic lab=TRIM0}
C {devices/lab_pin.sym} -1300 -420 0 0 {name=l3 sig_type=std_logic lab=TRIM1}
C {devices/lab_pin.sym} -1300 -400 0 0 {name=l4 sig_type=std_logic lab=TRIM2}
C {devices/lab_pin.sym} -1000 -460 2 0 {name=l5 sig_type=std_logic lab=VBP}
C {devices/lab_pin.sym} -1300 -380 0 0 {name=l6 sig_type=std_logic lab=VX}
C {devices/lab_pin.sym} -1300 -360 0 0 {name=l7 sig_type=std_logic lab=XST}
C {devices/lab_pin.sym} -1000 -440 2 0 {name=l8 sig_type=std_logic lab=VG}
C {REY_PLL_SKY130A/REY_PLL_ROSC_MIR.sym} -600 -350 0 0 {name=xmir}
C {devices/lab_pin.sym} -750 -420 0 0 {name=l9 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -750 -400 0 0 {name=l10 sig_type=std_logic lab=VCTRL}
C {devices/lab_pin.sym} -750 -380 0 0 {name=l11 sig_type=std_logic lab=VG}
C {devices/lab_pin.sym} -450 -420 2 0 {name=l12 sig_type=std_logic lab=VBP}
C {devices/lab_pin.sym} -450 -400 2 0 {name=l13 sig_type=std_logic lab=VX}
C {devices/lab_pin.sym} -450 -380 2 0 {name=l14 sig_type=std_logic lab=XST}
C {devices/lab_pin.sym} -450 -360 2 0 {name=l15 sig_type=std_logic lab=VS}
C {REY_PLL_SKY130A/REY_PLL_RING.sym} -50 -350 0 0 {name=xring}
C {devices/lab_pin.sym} -200 -400 0 0 {name=l16 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -200 -380 0 0 {name=l17 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} -200 -360 0 0 {name=l18 sig_type=std_logic lab=VS}
C {devices/lab_pin.sym} 100 -400 2 0 {name=l19 sig_type=std_logic lab=CK}
P 4 5 -1520 -860 180 -860 180 -180 -1520 -180 -1520 -860 {dash=4}
