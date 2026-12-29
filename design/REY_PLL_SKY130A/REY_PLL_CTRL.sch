v {xschem version=3.4.7 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
T {REY_PLL_CTRL: power up, start-up kick and open loop modes} -1450 -820 0 0 0.5 0.5 {}
C {devices/ipin.sym} -1400 -740 0 0 {name=p0 lab=VDD_1V8}
C {devices/ipin.sym} -1240 -740 0 0 {name=p1 lab=VSS}
C {devices/ipin.sym} -1080 -740 0 0 {name=p2 lab=PWRUP_1V8}
C {devices/ipin.sym} -920 -740 0 0 {name=p3 lab=OLH}
C {devices/ipin.sym} -760 -740 0 0 {name=p4 lab=OLL}
C {devices/opin.sym} -600 -740 0 0 {name=p5 lab=KICK}
C {devices/opin.sym} -440 -740 0 0 {name=p6 lab=VHI_N}
C {devices/opin.sym} -280 -740 0 0 {name=p7 lab=VLO}
T {KICK: a pulse when PWRUP_1V8 rises. KD4 is PWRUP_1V8 delayed by five inverters, so NOR(PWRUP_N, KD4) is high} -1450 -660 0 0 0.3 0.3 {}
T {between the edge and KD4. PWRUP_NB is a second PWRUP_N, for the NORs} -1450 -630 0 0 0.3 0.3 {}
T {Open loop, for the per-die trim: VHI_N = PWRUP and not OLH parks VCTRL at VDD_1V8 (slowest), VLO = VHI_N and} -1450 -600 0 0 0.3 0.3 {}
T {OLL at VSS (fastest). Powered down is OLH} -1450 -570 0 0 0.3 0.3 {}
T {A: power up, kick, open loop} -1360 -440 0 0 0.35 0.35 {}
C {REY_TR_SKY130A/REYTR_IVX1_CV.sym} -1300 -290 0 0 {name=xpfda5}
C {devices/lab_pin.sym} -1300 -290 0 0 {name=l1 sig_type=std_logic lab=PWRUP_1V8}
C {devices/lab_pin.sym} -1220 -290 2 0 {name=l2 sig_type=std_logic lab=PWRUP_N}
C {devices/lab_pin.sym} -1260 -330 2 0 {name=l3 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -1260 -250 2 0 {name=l4 sig_type=std_logic lab=VSS}
T {xpfda5} -1360 -362.0 0 0 0.25 0.25 {}
C {REY_TR_SKY130A/REYTR_IVX1_CV.sym} -1300 -140 0 0 {name=xpfda6}
C {devices/lab_pin.sym} -1300 -140 0 0 {name=l5 sig_type=std_logic lab=PWRUP_N}
C {devices/lab_pin.sym} -1220 -140 2 0 {name=l6 sig_type=std_logic lab=KD0}
C {devices/lab_pin.sym} -1260 -180 2 0 {name=l7 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -1260 -100 2 0 {name=l8 sig_type=std_logic lab=VSS}
T {xpfda6} -1360 -212.0 0 0 0.25 0.25 {}
C {REY_TR_SKY130A/REYTR_IVX1_CV.sym} -1300 10 0 0 {name=xpfda7}
C {devices/lab_pin.sym} -1300 10 0 0 {name=l9 sig_type=std_logic lab=KD0}
C {devices/lab_pin.sym} -1220 10 2 0 {name=l10 sig_type=std_logic lab=KD1}
C {devices/lab_pin.sym} -1260 -30 2 0 {name=l11 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -1260 50 2 0 {name=l12 sig_type=std_logic lab=VSS}
T {xpfda7} -1360 -62.0 0 0 0.25 0.25 {}
C {REY_TR_SKY130A/REYTR_IVX1_CV.sym} -1300 160 0 0 {name=xpfda8}
C {devices/lab_pin.sym} -1300 160 0 0 {name=l13 sig_type=std_logic lab=KD1}
C {devices/lab_pin.sym} -1220 160 2 0 {name=l14 sig_type=std_logic lab=KD2}
C {devices/lab_pin.sym} -1260 120 2 0 {name=l15 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -1260 200 2 0 {name=l16 sig_type=std_logic lab=VSS}
T {xpfda8} -1360 88.0 0 0 0.25 0.25 {}
C {REY_TR_SKY130A/REYTR_IVX1_CV.sym} -1300 310 0 0 {name=xpfda9}
C {devices/lab_pin.sym} -1300 310 0 0 {name=l17 sig_type=std_logic lab=KD2}
C {devices/lab_pin.sym} -1220 310 2 0 {name=l18 sig_type=std_logic lab=KD3}
C {devices/lab_pin.sym} -1260 270 2 0 {name=l19 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -1260 350 2 0 {name=l20 sig_type=std_logic lab=VSS}
T {xpfda9} -1360 238.0 0 0 0.25 0.25 {}
C {REY_TR_SKY130A/REYTR_IVX1_CV.sym} -1300 460 0 0 {name=xpfda10}
C {devices/lab_pin.sym} -1300 460 0 0 {name=l21 sig_type=std_logic lab=KD3}
C {devices/lab_pin.sym} -1220 460 2 0 {name=l22 sig_type=std_logic lab=KD4}
C {devices/lab_pin.sym} -1260 420 2 0 {name=l23 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -1260 500 2 0 {name=l24 sig_type=std_logic lab=VSS}
T {xpfda10} -1360 388.0 0 0 0.25 0.25 {}
C {REY_TR_SKY130A/REYTR_IVX1_CV.sym} -1300 610 0 0 {name=xpfdb6}
C {devices/lab_pin.sym} -1300 610 0 0 {name=l25 sig_type=std_logic lab=PWRUP_1V8}
C {devices/lab_pin.sym} -1220 610 2 0 {name=l26 sig_type=std_logic lab=PWRUP_NB}
C {devices/lab_pin.sym} -1260 570 2 0 {name=l27 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -1260 650 2 0 {name=l28 sig_type=std_logic lab=VSS}
T {xpfdb6} -1360 538.0 0 0 0.25 0.25 {}
C {REY_TR_SKY130A/REYTR_NRX1_CV.sym} -1300 770 0 0 {name=xpfdb7}
C {devices/lab_pin.sym} -1300 750 0 0 {name=l29 sig_type=std_logic lab=PWRUP_NB}
C {devices/lab_pin.sym} -1300 770 0 0 {name=l30 sig_type=std_logic lab=KD4}
C {devices/lab_pin.sym} -1210 760 2 0 {name=l31 sig_type=std_logic lab=KICK}
C {devices/lab_pin.sym} -1260 720 2 0 {name=l32 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -1260 800 2 0 {name=l33 sig_type=std_logic lab=VSS}
T {xpfdb7} -1360 688.0 0 0 0.25 0.25 {}
C {REY_TR_SKY130A/REYTR_NRX1_CV.sym} -1300 920 0 0 {name=xpfdb8}
C {devices/lab_pin.sym} -1300 900 0 0 {name=l34 sig_type=std_logic lab=PWRUP_NB}
C {devices/lab_pin.sym} -1300 920 0 0 {name=l35 sig_type=std_logic lab=OLH}
C {devices/lab_pin.sym} -1210 910 2 0 {name=l36 sig_type=std_logic lab=VHI_N}
C {devices/lab_pin.sym} -1260 870 2 0 {name=l37 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -1260 950 2 0 {name=l38 sig_type=std_logic lab=VSS}
T {xpfdb8} -1360 838.0 0 0 0.25 0.25 {}
C {REY_TR_SKY130A/REYTR_ANX1_CV.sym} -1300 1070 0 0 {name=xpfdb9}
C {devices/lab_pin.sym} -1300 1050 0 0 {name=l39 sig_type=std_logic lab=VHI_N}
C {devices/lab_pin.sym} -1300 1070 0 0 {name=l40 sig_type=std_logic lab=OLL}
C {devices/lab_pin.sym} -1210 1060 2 0 {name=l41 sig_type=std_logic lab=VLO}
C {devices/lab_pin.sym} -1260 1020 2 0 {name=l42 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -1260 1100 2 0 {name=l43 sig_type=std_logic lab=VSS}
T {xpfdb9} -1360 988.0 0 0 0.25 0.25 {}
P 4 5 -1520 -860 -190 -860 -190 1160 -1520 1160 -1520 -860 {dash=4}
