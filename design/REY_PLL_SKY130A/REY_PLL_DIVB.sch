v {xschem version=3.4.7 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
T {REY_PLL_DIVB: a block of the layout} -1450 -820 0 0 0.5 0.5 {}
C {devices/ipin.sym} -1400 -740 0 0 {name=p0 lab=VDD_1V8}
C {devices/ipin.sym} -1240 -740 0 0 {name=p1 lab=VSS}
C {devices/ipin.sym} -1080 -740 0 0 {name=p2 lab=N6}
C {devices/opin.sym} -920 -740 0 0 {name=p3 lab=CK}
C {devices/opin.sym} -760 -740 0 0 {name=p4 lab=CK_FB}
C {devices/opin.sym} -600 -740 0 0 {name=p5 lab=CKO0}
C {devices/opin.sym} -440 -740 0 0 {name=p6 lab=CKO1}
C {devices/opin.sym} -280 -740 0 0 {name=p7 lab=CKO2}
C {devices/opin.sym} -120 -740 0 0 {name=p8 lab=CKO3}
C {devices/opin.sym} 40 -740 0 0 {name=p9 lab=CKO4}
T {The same instances as in the schematics of REY_PLL, put together as they stand in the layout} -1450 -660 0 0 0.3 0.3 {}
T {A, from the bottom} -1360 -530 0 0 0.35 0.35 {}
C {REY_TR_SKY130A/REYTR_IVX1_CV.sym} -1300 -380 0 0 {name=XA0}
C {devices/lab_pin.sym} -1300 -380 0 0 {name=l1 sig_type=std_logic lab=N6}
C {devices/lab_pin.sym} -1220 -380 2 0 {name=l2 sig_type=std_logic lab=BUF_CKN}
C {devices/lab_pin.sym} -1260 -420 2 0 {name=l3 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -1260 -340 2 0 {name=l4 sig_type=std_logic lab=VSS}
T {XA0} -1360 -452.0 0 0 0.25 0.25 {}
C {REY_TR_SKY130A/REYTR_IVX4_CV.sym} -1300 -230 0 0 {name=XA1}
C {devices/lab_pin.sym} -1300 -230 0 0 {name=l5 sig_type=std_logic lab=BUF_CKN}
C {devices/lab_pin.sym} -1220 -230 2 0 {name=l6 sig_type=std_logic lab=CK}
C {devices/lab_pin.sym} -1260 -270 2 0 {name=l7 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -1260 -190 2 0 {name=l8 sig_type=std_logic lab=VSS}
T {XA1} -1360 -302.0 0 0 0.25 0.25 {}
C {REY_TR_SKY130A/REYTR_BFX1_CV.sym} -1300 -80 0 0 {name=XA2}
C {devices/lab_pin.sym} -1300 -80 0 0 {name=l9 sig_type=std_logic lab=CK}
C {devices/lab_pin.sym} -1220 -80 2 0 {name=l10 sig_type=std_logic lab=CKO0}
C {devices/lab_pin.sym} -1260 -120 2 0 {name=l11 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -1260 -40 2 0 {name=l12 sig_type=std_logic lab=VSS}
T {XA2} -1360 -152.0 0 0 0.25 0.25 {}
C {REY_TR_SKY130A/REYTR_DFQNX1_CV.sym} -1300 120 0 0 {name=XA3}
C {devices/lab_pin.sym} -1300 60 0 0 {name=l13 sig_type=std_logic lab=DIVN_QN0}
C {devices/lab_pin.sym} -1300 120 0 0 {name=l14 sig_type=std_logic lab=CK}
C {devices/lab_pin.sym} -1200 60 2 0 {name=l15 sig_type=std_logic lab=DIVN_Q0}
C {devices/lab_pin.sym} -1200 120 2 0 {name=l16 sig_type=std_logic lab=DIVN_QN0}
C {devices/lab_pin.sym} -1240 30 2 0 {name=l17 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -1240 150 3 0 {name=l18 sig_type=std_logic lab=VSS}
T {XA3} -1360 -2.0 0 0 0.25 0.25 {}
C {REY_TR_SKY130A/REYTR_BFX1_CV.sym} -1300 260 0 0 {name=XA4}
C {devices/lab_pin.sym} -1300 260 0 0 {name=l19 sig_type=std_logic lab=DIVN_Q0}
C {devices/lab_pin.sym} -1220 260 2 0 {name=l20 sig_type=std_logic lab=CKO1}
C {devices/lab_pin.sym} -1260 220 2 0 {name=l21 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -1260 300 2 0 {name=l22 sig_type=std_logic lab=VSS}
T {XA4} -1360 188.0 0 0 0.25 0.25 {}
C {REY_TR_SKY130A/REYTR_DFQNX1_CV.sym} -1300 460 0 0 {name=XA5}
C {devices/lab_pin.sym} -1300 400 0 0 {name=l23 sig_type=std_logic lab=DIVN_QN1}
C {devices/lab_pin.sym} -1300 460 0 0 {name=l24 sig_type=std_logic lab=DIVN_Q0}
C {devices/lab_pin.sym} -1200 400 2 0 {name=l25 sig_type=std_logic lab=DIVN_Q1}
C {devices/lab_pin.sym} -1200 460 2 0 {name=l26 sig_type=std_logic lab=DIVN_QN1}
C {devices/lab_pin.sym} -1240 370 2 0 {name=l27 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -1240 490 3 0 {name=l28 sig_type=std_logic lab=VSS}
T {XA5} -1360 338.0 0 0 0.25 0.25 {}
T {B, from the bottom} -880 -530 0 0 0.35 0.35 {}
C {REY_TR_SKY130A/REYTR_BFX1_CV.sym} -820 -380 0 0 {name=XB0}
C {devices/lab_pin.sym} -820 -380 0 0 {name=l29 sig_type=std_logic lab=CK_FB}
C {devices/lab_pin.sym} -740 -380 2 0 {name=l30 sig_type=std_logic lab=CKO4}
C {devices/lab_pin.sym} -780 -420 2 0 {name=l31 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -780 -340 2 0 {name=l32 sig_type=std_logic lab=VSS}
T {XB0} -880 -452.0 0 0 0.25 0.25 {}
C {REY_TR_SKY130A/REYTR_DFQNX1_CV.sym} -820 -180 0 0 {name=XB1}
C {devices/lab_pin.sym} -820 -240 0 0 {name=l33 sig_type=std_logic lab=DIVN_QN3}
C {devices/lab_pin.sym} -820 -180 0 0 {name=l34 sig_type=std_logic lab=DIVN_Q2}
C {devices/lab_pin.sym} -720 -240 2 0 {name=l35 sig_type=std_logic lab=CK_FB}
C {devices/lab_pin.sym} -720 -180 2 0 {name=l36 sig_type=std_logic lab=DIVN_QN3}
C {devices/lab_pin.sym} -760 -270 2 0 {name=l37 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -760 -150 3 0 {name=l38 sig_type=std_logic lab=VSS}
T {XB1} -880 -302.0 0 0 0.25 0.25 {}
C {REY_TR_SKY130A/REYTR_BFX1_CV.sym} -820 -40 0 0 {name=XB2}
C {devices/lab_pin.sym} -820 -40 0 0 {name=l39 sig_type=std_logic lab=DIVN_Q2}
C {devices/lab_pin.sym} -740 -40 2 0 {name=l40 sig_type=std_logic lab=CKO3}
C {devices/lab_pin.sym} -780 -80 2 0 {name=l41 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -780 0 2 0 {name=l42 sig_type=std_logic lab=VSS}
T {XB2} -880 -112.0 0 0 0.25 0.25 {}
C {REY_TR_SKY130A/REYTR_DFQNX1_CV.sym} -820 160 0 0 {name=XB3}
C {devices/lab_pin.sym} -820 100 0 0 {name=l43 sig_type=std_logic lab=DIVN_QN2}
C {devices/lab_pin.sym} -820 160 0 0 {name=l44 sig_type=std_logic lab=DIVN_Q1}
C {devices/lab_pin.sym} -720 100 2 0 {name=l45 sig_type=std_logic lab=DIVN_Q2}
C {devices/lab_pin.sym} -720 160 2 0 {name=l46 sig_type=std_logic lab=DIVN_QN2}
C {devices/lab_pin.sym} -760 70 2 0 {name=l47 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -760 190 3 0 {name=l48 sig_type=std_logic lab=VSS}
T {XB3} -880 38.0 0 0 0.25 0.25 {}
C {REY_TR_SKY130A/REYTR_BFX1_CV.sym} -820 300 0 0 {name=XB4}
C {devices/lab_pin.sym} -820 300 0 0 {name=l49 sig_type=std_logic lab=DIVN_Q1}
C {devices/lab_pin.sym} -740 300 2 0 {name=l50 sig_type=std_logic lab=CKO2}
C {devices/lab_pin.sym} -780 260 2 0 {name=l51 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -780 340 2 0 {name=l52 sig_type=std_logic lab=VSS}
T {XB4} -880 228.0 0 0 0.25 0.25 {}
P 4 5 -1520 -860 140 -860 140 580 -1520 580 -1520 -860 {dash=4}
