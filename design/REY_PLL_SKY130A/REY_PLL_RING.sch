v {xschem version=3.4.7 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
T {REY_PLL_RING: 7 inverters on VS, and the output buffer} -1450 -820 0 0 0.5 0.5 {}
C {devices/ipin.sym} -1400 -740 0 0 {name=p0 lab=VDD_1V8}
C {devices/ipin.sym} -1240 -740 0 0 {name=p1 lab=VSS}
C {devices/ipin.sym} -1080 -740 0 0 {name=p2 lab=VS}
C {devices/opin.sym} -920 -740 0 0 {name=p3 lab=CK}
T {Stage k: N<k-1> -> N<k>} -1450 -620 0 0 0.4 0.4 {}
C {REY_PLL_SKY130A/REY_PLL_RINV.sym} -410 -220 0 0 {name=xring2}
C {devices/lab_pin.sym} -560 -290 0 0 {name=l1 sig_type=std_logic lab=N5}
C {devices/lab_pin.sym} -260 -290 2 0 {name=l2 sig_type=std_logic lab=N6}
C {devices/lab_pin.sym} -560 -270 0 0 {name=l3 sig_type=std_logic lab=VS}
C {devices/lab_pin.sym} -560 -250 0 0 {name=l4 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -560 -230 0 0 {name=l5 sig_type=std_logic lab=VSS}
C {REY_PLL_SKY130A/REY_PLL_RINV.sym} -1250 -480 0 0 {name=xring3}
C {devices/lab_pin.sym} -1400 -550 0 0 {name=l6 sig_type=std_logic lab=N6}
C {devices/lab_pin.sym} -1100 -550 2 0 {name=l7 sig_type=std_logic lab=N0}
C {devices/lab_pin.sym} -1400 -530 0 0 {name=l8 sig_type=std_logic lab=VS}
C {devices/lab_pin.sym} -1400 -510 0 0 {name=l9 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -1400 -490 0 0 {name=l10 sig_type=std_logic lab=VSS}
C {REY_PLL_SKY130A/REY_PLL_RINV.sym} -830 -220 0 0 {name=xring4}
C {devices/lab_pin.sym} -980 -290 0 0 {name=l11 sig_type=std_logic lab=N4}
C {devices/lab_pin.sym} -680 -290 2 0 {name=l12 sig_type=std_logic lab=N5}
C {devices/lab_pin.sym} -980 -270 0 0 {name=l13 sig_type=std_logic lab=VS}
C {devices/lab_pin.sym} -980 -250 0 0 {name=l14 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -980 -230 0 0 {name=l15 sig_type=std_logic lab=VSS}
C {REY_PLL_SKY130A/REY_PLL_RINV.sym} -830 -480 0 0 {name=xring5}
C {devices/lab_pin.sym} -980 -550 0 0 {name=l16 sig_type=std_logic lab=N0}
C {devices/lab_pin.sym} -680 -550 2 0 {name=l17 sig_type=std_logic lab=N1}
C {devices/lab_pin.sym} -980 -530 0 0 {name=l18 sig_type=std_logic lab=VS}
C {devices/lab_pin.sym} -980 -510 0 0 {name=l19 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -980 -490 0 0 {name=l20 sig_type=std_logic lab=VSS}
C {REY_PLL_SKY130A/REY_PLL_RINV.sym} -1250 -220 0 0 {name=xring6}
C {devices/lab_pin.sym} -1400 -290 0 0 {name=l21 sig_type=std_logic lab=N3}
C {devices/lab_pin.sym} -1100 -290 2 0 {name=l22 sig_type=std_logic lab=N4}
C {devices/lab_pin.sym} -1400 -270 0 0 {name=l23 sig_type=std_logic lab=VS}
C {devices/lab_pin.sym} -1400 -250 0 0 {name=l24 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -1400 -230 0 0 {name=l25 sig_type=std_logic lab=VSS}
C {REY_PLL_SKY130A/REY_PLL_RINV.sym} -410 -480 0 0 {name=xring7}
C {devices/lab_pin.sym} -560 -550 0 0 {name=l26 sig_type=std_logic lab=N1}
C {devices/lab_pin.sym} -260 -550 2 0 {name=l27 sig_type=std_logic lab=N2}
C {devices/lab_pin.sym} -560 -530 0 0 {name=l28 sig_type=std_logic lab=VS}
C {devices/lab_pin.sym} -560 -510 0 0 {name=l29 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -560 -490 0 0 {name=l30 sig_type=std_logic lab=VSS}
C {REY_PLL_SKY130A/REY_PLL_RINV.sym} 10 -480 0 0 {name=xring8}
C {devices/lab_pin.sym} -140 -550 0 0 {name=l31 sig_type=std_logic lab=N2}
C {devices/lab_pin.sym} 160 -550 2 0 {name=l32 sig_type=std_logic lab=N3}
C {devices/lab_pin.sym} -140 -530 0 0 {name=l33 sig_type=std_logic lab=VS}
C {devices/lab_pin.sym} -140 -510 0 0 {name=l34 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -140 -490 0 0 {name=l35 sig_type=std_logic lab=VSS}
T {Output buffer} -1450 40 0 0 0.4 0.4 {}
C {REY_TR_SKY130A/REYTR_IVX1_CV.sym} -1250 160 0 0 {name=xring1}
C {devices/lab_pin.sym} -1250 160 0 0 {name=l36 sig_type=std_logic lab=N6}
C {devices/lab_pin.sym} -1170 160 2 0 {name=l37 sig_type=std_logic lab=CKN}
C {devices/lab_pin.sym} -1210 120 1 0 {name=l38 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -1210 200 3 0 {name=l39 sig_type=std_logic lab=VSS}
C {REY_TR_SKY130A/REYTR_IVX4_CV.sym} -950 160 0 0 {name=xring0}
C {devices/lab_pin.sym} -950 160 0 0 {name=l40 sig_type=std_logic lab=CKN}
C {devices/lab_pin.sym} -870 160 2 0 {name=l41 sig_type=std_logic lab=CK}
C {devices/lab_pin.sym} -910 120 1 0 {name=l42 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -910 200 3 0 {name=l43 sig_type=std_logic lab=VSS}
P 4 5 -1520 -860 240 -860 240 290 -1520 290 -1520 -860 {dash=4}
