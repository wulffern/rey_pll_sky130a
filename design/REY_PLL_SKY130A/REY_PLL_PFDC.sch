v {xschem version=3.4.7 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
T {REY_PLL_PFDC: a block of the layout} -1450 -820 0 0 0.5 0.5 {}
C {devices/ipin.sym} -1400 -740 0 0 {name=p0 lab=VDD_1V8}
C {devices/ipin.sym} -1240 -740 0 0 {name=p1 lab=VSS}
C {devices/ipin.sym} -1080 -740 0 0 {name=p2 lab=PWRUP_1V8}
C {devices/ipin.sym} -920 -740 0 0 {name=p3 lab=CK_REF}
C {devices/opin.sym} -760 -740 0 0 {name=p4 lab=CK_FB}
C {devices/opin.sym} -600 -740 0 0 {name=p5 lab=UP}
C {devices/opin.sym} -440 -740 0 0 {name=p6 lab=DN_N}
C {devices/ipin.sym} -280 -740 0 0 {name=p7 lab=OLH}
C {devices/ipin.sym} -120 -740 0 0 {name=p8 lab=OLL}
C {devices/opin.sym} 40 -740 0 0 {name=p9 lab=KICK}
C {devices/opin.sym} 200 -740 0 0 {name=p10 lab=VHI_N}
C {devices/opin.sym} 360 -740 0 0 {name=p11 lab=VLO}
T {The same instances as in the schematics of REY_PLL, put together as they stand in the layout} -1450 -660 0 0 0.3 0.3 {}
T {A, from the bottom} -1360 -530 0 0 0.35 0.35 {}
C {REY_TR_SKY130A/REYTR_DFRNQNX1_CV.sym} -1300 -330 0 0 {name=XA0}
C {devices/lab_pin.sym} -1300 -390 0 0 {name=l1 sig_type=std_logic lab=PWRUP_1V8}
C {devices/lab_pin.sym} -1300 -330 0 0 {name=l2 sig_type=std_logic lab=CK_REF}
C {devices/lab_pin.sym} -1270 -300 0 0 {name=l3 sig_type=std_logic lab=PFD_RN_U}
C {devices/lab_pin.sym} -1200 -390 2 0 {name=l4 sig_type=std_logic lab=UP}
C {devices/lab_pin.sym} -1200 -330 2 0 {name=l5 sig_type=std_logic lab=PFD_UP_N}
C {devices/lab_pin.sym} -1240 -420 2 0 {name=l6 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -1240 -300 3 0 {name=l7 sig_type=std_logic lab=VSS}
T {XA0} -1360 -452.0 0 0 0.25 0.25 {}
C {REY_TR_SKY130A/REYTR_NRX1_CV.sym} -1300 -180 0 0 {name=XA1}
C {devices/lab_pin.sym} -1300 -200 0 0 {name=l8 sig_type=std_logic lab=PFD_HU}
C {devices/lab_pin.sym} -1300 -180 0 0 {name=l9 sig_type=std_logic lab=PFD_PWRUP_N}
C {devices/lab_pin.sym} -1210 -190 2 0 {name=l10 sig_type=std_logic lab=PFD_RN_U}
C {devices/lab_pin.sym} -1260 -230 2 0 {name=l11 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -1260 -150 2 0 {name=l12 sig_type=std_logic lab=VSS}
T {XA1} -1360 -262.0 0 0 0.25 0.25 {}
C {REY_TR_SKY130A/REYTR_ANX1_CV.sym} -1300 -30 0 0 {name=XA2}
C {devices/lab_pin.sym} -1300 -50 0 0 {name=l13 sig_type=std_logic lab=PFD_DN}
C {devices/lab_pin.sym} -1300 -30 0 0 {name=l14 sig_type=std_logic lab=UP}
C {devices/lab_pin.sym} -1210 -40 2 0 {name=l15 sig_type=std_logic lab=PFD_RST}
C {devices/lab_pin.sym} -1260 -80 2 0 {name=l16 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -1260 0 2 0 {name=l17 sig_type=std_logic lab=VSS}
T {XA2} -1360 -112.0 0 0 0.25 0.25 {}
C {REY_TR_SKY130A/REYTR_ORX1_CV.sym} -1300 120 0 0 {name=XA3}
C {devices/lab_pin.sym} -1300 100 0 0 {name=l18 sig_type=std_logic lab=PFD_RST}
C {devices/lab_pin.sym} -1300 120 0 0 {name=l19 sig_type=std_logic lab=PFD_HAU}
C {devices/lab_pin.sym} -1210 110 2 0 {name=l20 sig_type=std_logic lab=PFD_HU}
C {devices/lab_pin.sym} -1260 70 2 0 {name=l21 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -1260 150 2 0 {name=l22 sig_type=std_logic lab=VSS}
T {XA3} -1360 38.0 0 0 0.25 0.25 {}
C {REY_TR_SKY130A/REYTR_ANX1_CV.sym} -1300 270 0 0 {name=XA4}
C {devices/lab_pin.sym} -1300 250 0 0 {name=l23 sig_type=std_logic lab=PFD_HU}
C {devices/lab_pin.sym} -1300 270 0 0 {name=l24 sig_type=std_logic lab=CK_REF}
C {devices/lab_pin.sym} -1210 260 2 0 {name=l25 sig_type=std_logic lab=PFD_HAU}
C {devices/lab_pin.sym} -1260 220 2 0 {name=l26 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -1260 300 2 0 {name=l27 sig_type=std_logic lab=VSS}
T {XA4} -1360 188.0 0 0 0.25 0.25 {}
C {REY_TR_SKY130A/REYTR_IVX1_CV.sym} -1300 410 0 0 {name=XA5}
C {devices/lab_pin.sym} -1300 410 0 0 {name=l28 sig_type=std_logic lab=PWRUP_1V8}
C {devices/lab_pin.sym} -1220 410 2 0 {name=l29 sig_type=std_logic lab=CTRL_PWRUP_N}
C {devices/lab_pin.sym} -1260 370 2 0 {name=l30 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -1260 450 2 0 {name=l31 sig_type=std_logic lab=VSS}
T {XA5} -1360 338.0 0 0 0.25 0.25 {}
C {REY_TR_SKY130A/REYTR_IVX1_CV.sym} -1300 560 0 0 {name=XA6}
C {devices/lab_pin.sym} -1300 560 0 0 {name=l32 sig_type=std_logic lab=CTRL_PWRUP_N}
C {devices/lab_pin.sym} -1220 560 2 0 {name=l33 sig_type=std_logic lab=CTRL_KD0}
C {devices/lab_pin.sym} -1260 520 2 0 {name=l34 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -1260 600 2 0 {name=l35 sig_type=std_logic lab=VSS}
T {XA6} -1360 488.0 0 0 0.25 0.25 {}
C {REY_TR_SKY130A/REYTR_IVX1_CV.sym} -1300 710 0 0 {name=XA7}
C {devices/lab_pin.sym} -1300 710 0 0 {name=l36 sig_type=std_logic lab=CTRL_KD0}
C {devices/lab_pin.sym} -1220 710 2 0 {name=l37 sig_type=std_logic lab=CTRL_KD1}
C {devices/lab_pin.sym} -1260 670 2 0 {name=l38 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -1260 750 2 0 {name=l39 sig_type=std_logic lab=VSS}
T {XA7} -1360 638.0 0 0 0.25 0.25 {}
C {REY_TR_SKY130A/REYTR_IVX1_CV.sym} -1300 860 0 0 {name=XA8}
C {devices/lab_pin.sym} -1300 860 0 0 {name=l40 sig_type=std_logic lab=CTRL_KD1}
C {devices/lab_pin.sym} -1220 860 2 0 {name=l41 sig_type=std_logic lab=CTRL_KD2}
C {devices/lab_pin.sym} -1260 820 2 0 {name=l42 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -1260 900 2 0 {name=l43 sig_type=std_logic lab=VSS}
T {XA8} -1360 788.0 0 0 0.25 0.25 {}
C {REY_TR_SKY130A/REYTR_IVX1_CV.sym} -1300 1010 0 0 {name=XA9}
C {devices/lab_pin.sym} -1300 1010 0 0 {name=l44 sig_type=std_logic lab=CTRL_KD2}
C {devices/lab_pin.sym} -1220 1010 2 0 {name=l45 sig_type=std_logic lab=CTRL_KD3}
C {devices/lab_pin.sym} -1260 970 2 0 {name=l46 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -1260 1050 2 0 {name=l47 sig_type=std_logic lab=VSS}
T {XA9} -1360 938.0 0 0 0.25 0.25 {}
C {REY_TR_SKY130A/REYTR_IVX1_CV.sym} -1300 1160 0 0 {name=XA10}
C {devices/lab_pin.sym} -1300 1160 0 0 {name=l48 sig_type=std_logic lab=CTRL_KD3}
C {devices/lab_pin.sym} -1220 1160 2 0 {name=l49 sig_type=std_logic lab=CTRL_KD4}
C {devices/lab_pin.sym} -1260 1120 2 0 {name=l50 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -1260 1200 2 0 {name=l51 sig_type=std_logic lab=VSS}
T {XA10} -1360 1088.0 0 0 0.25 0.25 {}
T {B, from the bottom} -880 -530 0 0 0.35 0.35 {}
C {REY_TR_SKY130A/REYTR_DFRNQNX1_CV.sym} -820 -330 0 0 {name=XB0}
C {devices/lab_pin.sym} -820 -390 0 0 {name=l52 sig_type=std_logic lab=PWRUP_1V8}
C {devices/lab_pin.sym} -820 -330 0 0 {name=l53 sig_type=std_logic lab=CK_FB}
C {devices/lab_pin.sym} -790 -300 0 0 {name=l54 sig_type=std_logic lab=PFD_RN_D}
C {devices/lab_pin.sym} -720 -390 2 0 {name=l55 sig_type=std_logic lab=PFD_DN}
C {devices/lab_pin.sym} -720 -330 2 0 {name=l56 sig_type=std_logic lab=PFD_DN_Q_N}
C {devices/lab_pin.sym} -760 -420 2 0 {name=l57 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -760 -300 3 0 {name=l58 sig_type=std_logic lab=VSS}
T {XB0} -880 -452.0 0 0 0.25 0.25 {}
C {REY_TR_SKY130A/REYTR_NRX1_CV.sym} -820 -180 0 0 {name=XB1}
C {devices/lab_pin.sym} -820 -200 0 0 {name=l59 sig_type=std_logic lab=PFD_HD}
C {devices/lab_pin.sym} -820 -180 0 0 {name=l60 sig_type=std_logic lab=PFD_PWRUP_N}
C {devices/lab_pin.sym} -730 -190 2 0 {name=l61 sig_type=std_logic lab=PFD_RN_D}
C {devices/lab_pin.sym} -780 -230 2 0 {name=l62 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -780 -150 2 0 {name=l63 sig_type=std_logic lab=VSS}
T {XB1} -880 -262.0 0 0 0.25 0.25 {}
C {REY_TR_SKY130A/REYTR_IVX1_CV.sym} -820 -40 0 0 {name=XB2}
C {devices/lab_pin.sym} -820 -40 0 0 {name=l64 sig_type=std_logic lab=PFD_DN}
C {devices/lab_pin.sym} -740 -40 2 0 {name=l65 sig_type=std_logic lab=DN_N}
C {devices/lab_pin.sym} -780 -80 2 0 {name=l66 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -780 0 2 0 {name=l67 sig_type=std_logic lab=VSS}
T {XB2} -880 -112.0 0 0 0.25 0.25 {}
C {REY_TR_SKY130A/REYTR_IVX1_CV.sym} -820 110 0 0 {name=XB3}
C {devices/lab_pin.sym} -820 110 0 0 {name=l68 sig_type=std_logic lab=PWRUP_1V8}
C {devices/lab_pin.sym} -740 110 2 0 {name=l69 sig_type=std_logic lab=PFD_PWRUP_N}
C {devices/lab_pin.sym} -780 70 2 0 {name=l70 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -780 150 2 0 {name=l71 sig_type=std_logic lab=VSS}
T {XB3} -880 38.0 0 0 0.25 0.25 {}
C {REY_TR_SKY130A/REYTR_ORX1_CV.sym} -820 270 0 0 {name=XB4}
C {devices/lab_pin.sym} -820 250 0 0 {name=l72 sig_type=std_logic lab=PFD_HAD}
C {devices/lab_pin.sym} -820 270 0 0 {name=l73 sig_type=std_logic lab=PFD_RST}
C {devices/lab_pin.sym} -730 260 2 0 {name=l74 sig_type=std_logic lab=PFD_HD}
C {devices/lab_pin.sym} -780 220 2 0 {name=l75 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -780 300 2 0 {name=l76 sig_type=std_logic lab=VSS}
T {XB4} -880 188.0 0 0 0.25 0.25 {}
C {REY_TR_SKY130A/REYTR_ANX1_CV.sym} -820 420 0 0 {name=XB5}
C {devices/lab_pin.sym} -820 400 0 0 {name=l77 sig_type=std_logic lab=PFD_HD}
C {devices/lab_pin.sym} -820 420 0 0 {name=l78 sig_type=std_logic lab=CK_FB}
C {devices/lab_pin.sym} -730 410 2 0 {name=l79 sig_type=std_logic lab=PFD_HAD}
C {devices/lab_pin.sym} -780 370 2 0 {name=l80 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -780 450 2 0 {name=l81 sig_type=std_logic lab=VSS}
T {XB5} -880 338.0 0 0 0.25 0.25 {}
C {REY_TR_SKY130A/REYTR_IVX1_CV.sym} -820 560 0 0 {name=XB6}
C {devices/lab_pin.sym} -820 560 0 0 {name=l82 sig_type=std_logic lab=PWRUP_1V8}
C {devices/lab_pin.sym} -740 560 2 0 {name=l83 sig_type=std_logic lab=CTRL_PWRUP_NB}
C {devices/lab_pin.sym} -780 520 2 0 {name=l84 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -780 600 2 0 {name=l85 sig_type=std_logic lab=VSS}
T {XB6} -880 488.0 0 0 0.25 0.25 {}
C {REY_TR_SKY130A/REYTR_NRX1_CV.sym} -820 720 0 0 {name=XB7}
C {devices/lab_pin.sym} -820 700 0 0 {name=l86 sig_type=std_logic lab=CTRL_PWRUP_NB}
C {devices/lab_pin.sym} -820 720 0 0 {name=l87 sig_type=std_logic lab=CTRL_KD4}
C {devices/lab_pin.sym} -730 710 2 0 {name=l88 sig_type=std_logic lab=KICK}
C {devices/lab_pin.sym} -780 670 2 0 {name=l89 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -780 750 2 0 {name=l90 sig_type=std_logic lab=VSS}
T {XB7} -880 638.0 0 0 0.25 0.25 {}
C {REY_TR_SKY130A/REYTR_NRX1_CV.sym} -820 870 0 0 {name=XB8}
C {devices/lab_pin.sym} -820 850 0 0 {name=l91 sig_type=std_logic lab=CTRL_PWRUP_NB}
C {devices/lab_pin.sym} -820 870 0 0 {name=l92 sig_type=std_logic lab=OLH}
C {devices/lab_pin.sym} -730 860 2 0 {name=l93 sig_type=std_logic lab=VHI_N}
C {devices/lab_pin.sym} -780 820 2 0 {name=l94 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -780 900 2 0 {name=l95 sig_type=std_logic lab=VSS}
T {XB8} -880 788.0 0 0 0.25 0.25 {}
C {REY_TR_SKY130A/REYTR_ANX1_CV.sym} -820 1020 0 0 {name=XB9}
C {devices/lab_pin.sym} -820 1000 0 0 {name=l96 sig_type=std_logic lab=VHI_N}
C {devices/lab_pin.sym} -820 1020 0 0 {name=l97 sig_type=std_logic lab=OLL}
C {devices/lab_pin.sym} -730 1010 2 0 {name=l98 sig_type=std_logic lab=VLO}
C {devices/lab_pin.sym} -780 970 2 0 {name=l99 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -780 1050 2 0 {name=l100 sig_type=std_logic lab=VSS}
T {XB9} -880 938.0 0 0 0.25 0.25 {}
P 4 5 -1520 -860 450 -860 450 1260 -1520 1260 -1520 -860 {dash=4}
