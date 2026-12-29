v {xschem version=3.4.7 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
T {REY_PLL_PFD: tri-state phase frequency detector} -1450 -820 0 0 0.5 0.5 {}
C {devices/ipin.sym} -1400 -740 0 0 {name=p0 lab=VDD_1V8}
C {devices/ipin.sym} -1240 -740 0 0 {name=p1 lab=VSS}
C {devices/ipin.sym} -1080 -740 0 0 {name=p2 lab=PWRUP_1V8}
C {devices/ipin.sym} -920 -740 0 0 {name=p3 lab=CK_REF}
C {devices/ipin.sym} -760 -740 0 0 {name=p4 lab=CK_FB}
C {devices/opin.sym} -600 -740 0 0 {name=p5 lab=UP}
C {devices/opin.sym} -440 -740 0 0 {name=p6 lab=DN_N}
T {UP rises on CK_REF, DN on CK_FB. When both are high RST clears them; the path through the gates is the reset} -1450 -660 0 0 0.3 0.3 {}
T {pulse that keeps the dead zone away} -1450 -630 0 0 0.3 0.3 {}
T {DFRNQNX1 clocks on NAND(CK, RN): released from reset while CK is high it sees a rising edge and sets again. So} -1450 -600 0 0 0.3 0.3 {}
T {each flop's reset is HELD until its own clock is low:} -1450 -570 0 0 0.3 0.3 {}
T {HU = RST or (HU and CK_REF), RN_U = PWRUP and not HU; the same for DN on CK_FB} -1450 -540 0 0 0.3 0.3 {}
T {A: UP flop, UP latch, RST} -1360 -410 0 0 0.35 0.35 {}
C {REY_TR_SKY130A/REYTR_DFRNQNX1_CV.sym} -1300 -210 0 0 {name=xpfda0}
C {devices/lab_pin.sym} -1300 -270 0 0 {name=l1 sig_type=std_logic lab=PWRUP_1V8}
C {devices/lab_pin.sym} -1300 -210 0 0 {name=l2 sig_type=std_logic lab=CK_REF}
C {devices/lab_pin.sym} -1270 -180 0 0 {name=l3 sig_type=std_logic lab=RN_U}
C {devices/lab_pin.sym} -1200 -270 2 0 {name=l4 sig_type=std_logic lab=UP}
C {devices/lab_pin.sym} -1200 -210 2 0 {name=l5 sig_type=std_logic lab=UP_N}
C {devices/lab_pin.sym} -1240 -300 2 0 {name=l6 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -1240 -180 3 0 {name=l7 sig_type=std_logic lab=VSS}
T {xpfda0} -1360 -332.0 0 0 0.25 0.25 {}
C {REY_TR_SKY130A/REYTR_NRX1_CV.sym} -1300 -60 0 0 {name=xpfda1}
C {devices/lab_pin.sym} -1300 -80 0 0 {name=l8 sig_type=std_logic lab=HU}
C {devices/lab_pin.sym} -1300 -60 0 0 {name=l9 sig_type=std_logic lab=PWRUP_N}
C {devices/lab_pin.sym} -1210 -70 2 0 {name=l10 sig_type=std_logic lab=RN_U}
C {devices/lab_pin.sym} -1260 -110 2 0 {name=l11 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -1260 -30 2 0 {name=l12 sig_type=std_logic lab=VSS}
T {xpfda1} -1360 -142.0 0 0 0.25 0.25 {}
C {REY_TR_SKY130A/REYTR_ANX1_CV.sym} -1300 90 0 0 {name=xpfda2}
C {devices/lab_pin.sym} -1300 70 0 0 {name=l13 sig_type=std_logic lab=DN}
C {devices/lab_pin.sym} -1300 90 0 0 {name=l14 sig_type=std_logic lab=UP}
C {devices/lab_pin.sym} -1210 80 2 0 {name=l15 sig_type=std_logic lab=RST}
C {devices/lab_pin.sym} -1260 40 2 0 {name=l16 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -1260 120 2 0 {name=l17 sig_type=std_logic lab=VSS}
T {xpfda2} -1360 8.0 0 0 0.25 0.25 {}
C {REY_TR_SKY130A/REYTR_ORX1_CV.sym} -1300 240 0 0 {name=xpfda3}
C {devices/lab_pin.sym} -1300 220 0 0 {name=l18 sig_type=std_logic lab=RST}
C {devices/lab_pin.sym} -1300 240 0 0 {name=l19 sig_type=std_logic lab=HAU}
C {devices/lab_pin.sym} -1210 230 2 0 {name=l20 sig_type=std_logic lab=HU}
C {devices/lab_pin.sym} -1260 190 2 0 {name=l21 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -1260 270 2 0 {name=l22 sig_type=std_logic lab=VSS}
T {xpfda3} -1360 158.0 0 0 0.25 0.25 {}
C {REY_TR_SKY130A/REYTR_ANX1_CV.sym} -1300 390 0 0 {name=xpfda4}
C {devices/lab_pin.sym} -1300 370 0 0 {name=l23 sig_type=std_logic lab=HU}
C {devices/lab_pin.sym} -1300 390 0 0 {name=l24 sig_type=std_logic lab=CK_REF}
C {devices/lab_pin.sym} -1210 380 2 0 {name=l25 sig_type=std_logic lab=HAU}
C {devices/lab_pin.sym} -1260 340 2 0 {name=l26 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -1260 420 2 0 {name=l27 sig_type=std_logic lab=VSS}
T {xpfda4} -1360 308.0 0 0 0.25 0.25 {}
T {B: DN flop, DN latch, DN_N, PWRUP_N} -880 -410 0 0 0.35 0.35 {}
C {REY_TR_SKY130A/REYTR_DFRNQNX1_CV.sym} -820 -210 0 0 {name=xpfdb0}
C {devices/lab_pin.sym} -820 -270 0 0 {name=l28 sig_type=std_logic lab=PWRUP_1V8}
C {devices/lab_pin.sym} -820 -210 0 0 {name=l29 sig_type=std_logic lab=CK_FB}
C {devices/lab_pin.sym} -790 -180 0 0 {name=l30 sig_type=std_logic lab=RN_D}
C {devices/lab_pin.sym} -720 -270 2 0 {name=l31 sig_type=std_logic lab=DN}
C {devices/lab_pin.sym} -720 -210 2 0 {name=l32 sig_type=std_logic lab=DN_Q_N}
C {devices/lab_pin.sym} -760 -300 2 0 {name=l33 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -760 -180 3 0 {name=l34 sig_type=std_logic lab=VSS}
T {xpfdb0} -880 -332.0 0 0 0.25 0.25 {}
C {REY_TR_SKY130A/REYTR_NRX1_CV.sym} -820 -60 0 0 {name=xpfdb1}
C {devices/lab_pin.sym} -820 -80 0 0 {name=l35 sig_type=std_logic lab=HD}
C {devices/lab_pin.sym} -820 -60 0 0 {name=l36 sig_type=std_logic lab=PWRUP_N}
C {devices/lab_pin.sym} -730 -70 2 0 {name=l37 sig_type=std_logic lab=RN_D}
C {devices/lab_pin.sym} -780 -110 2 0 {name=l38 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -780 -30 2 0 {name=l39 sig_type=std_logic lab=VSS}
T {xpfdb1} -880 -142.0 0 0 0.25 0.25 {}
C {REY_TR_SKY130A/REYTR_IVX1_CV.sym} -820 80 0 0 {name=xpfdb2}
C {devices/lab_pin.sym} -820 80 0 0 {name=l40 sig_type=std_logic lab=DN}
C {devices/lab_pin.sym} -740 80 2 0 {name=l41 sig_type=std_logic lab=DN_N}
C {devices/lab_pin.sym} -780 40 2 0 {name=l42 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -780 120 2 0 {name=l43 sig_type=std_logic lab=VSS}
T {xpfdb2} -880 8.0 0 0 0.25 0.25 {}
C {REY_TR_SKY130A/REYTR_IVX1_CV.sym} -820 230 0 0 {name=xpfdb3}
C {devices/lab_pin.sym} -820 230 0 0 {name=l44 sig_type=std_logic lab=PWRUP_1V8}
C {devices/lab_pin.sym} -740 230 2 0 {name=l45 sig_type=std_logic lab=PWRUP_N}
C {devices/lab_pin.sym} -780 190 2 0 {name=l46 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -780 270 2 0 {name=l47 sig_type=std_logic lab=VSS}
T {xpfdb3} -880 158.0 0 0 0.25 0.25 {}
C {REY_TR_SKY130A/REYTR_ORX1_CV.sym} -820 390 0 0 {name=xpfdb4}
C {devices/lab_pin.sym} -820 370 0 0 {name=l48 sig_type=std_logic lab=HAD}
C {devices/lab_pin.sym} -820 390 0 0 {name=l49 sig_type=std_logic lab=RST}
C {devices/lab_pin.sym} -730 380 2 0 {name=l50 sig_type=std_logic lab=HD}
C {devices/lab_pin.sym} -780 340 2 0 {name=l51 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -780 420 2 0 {name=l52 sig_type=std_logic lab=VSS}
T {xpfdb4} -880 308.0 0 0 0.25 0.25 {}
C {REY_TR_SKY130A/REYTR_ANX1_CV.sym} -820 540 0 0 {name=xpfdb5}
C {devices/lab_pin.sym} -820 520 0 0 {name=l53 sig_type=std_logic lab=HD}
C {devices/lab_pin.sym} -820 540 0 0 {name=l54 sig_type=std_logic lab=CK_FB}
C {devices/lab_pin.sym} -730 530 2 0 {name=l55 sig_type=std_logic lab=HAD}
C {devices/lab_pin.sym} -780 490 2 0 {name=l56 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -780 570 2 0 {name=l57 sig_type=std_logic lab=VSS}
T {xpfdb5} -880 458.0 0 0 0.25 0.25 {}
P 4 5 -1520 -860 -340 -860 -340 630 -1520 630 -1520 -860 {dash=4}
