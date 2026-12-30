v {xschem version=3.4.7 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
T {REY_PLL_LPF: loop filter on VDD_1V8, eight REYPLL_RCU} -1450 -820 0 0 0.5 0.5 {}
C {devices/ipin.sym} -1400 -740 0 0 {name=p0 lab=VDD_1V8}
C {devices/ipin.sym} -1240 -740 0 0 {name=p1 lab=VSS}
C {devices/ipin.sym} -1080 -740 0 0 {name=p2 lab=VCTRL}
C {devices/ipin.sym} -920 -740 0 0 {name=p3 lab=VLPFZ}
T {R: 24 x 15.3 kOhm in series, VCTRL (R0) to VLPFZ (R24). The top cells' resistors are not in use. C1: 7 MiM and} -1450 -660 0 0 0.3 0.3 {}
T {289 fF of xlpfa0's, VLPFZ to VDD_1V8. C2: the other 152 fF of xlpfa0's MiM, VCTRL to VDD_1V8} -1450 -630 0 0 0.3 0.3 {}
T {MiM bottom plates (A) on VDD_1V8, so their parasitic to substrate does not load VCTRL} -1450 -600 0 0 0.3 0.3 {}
T {A: R0..R12, upwards} -1360 -470 0 0 0.35 0.35 {}
C {REY_PLL_SKY130A/REYPLL_RCUS.sym} -1300 -360 0 0 {name=xlpfa0}
C {devices/lab_pin.sym} -1320 -360 0 0 {name=l1 sig_type=std_logic lab=VCTRL}
C {devices/lab_pin.sym} -1320 -340 0 0 {name=l2 sig_type=std_logic lab=R1}
C {devices/lab_pin.sym} -1320 -320 0 0 {name=l3 sig_type=std_logic lab=R1}
C {devices/lab_pin.sym} -1320 -300 0 0 {name=l4 sig_type=std_logic lab=R2}
C {devices/lab_pin.sym} -1320 -280 0 0 {name=l5 sig_type=std_logic lab=R2}
C {devices/lab_pin.sym} -1320 -260 0 0 {name=l6 sig_type=std_logic lab=R3}
C {devices/lab_pin.sym} -1320 -240 0 0 {name=l7 sig_type=std_logic lab=R3}
C {devices/lab_pin.sym} -1320 -220 0 0 {name=l8 sig_type=std_logic lab=R4}
C {devices/lab_pin.sym} -1320 -200 0 0 {name=l9 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} -1320 -180 0 0 {name=l10 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -1320 -160 0 0 {name=l11 sig_type=std_logic lab=VLPFZ}
C {devices/lab_pin.sym} -1320 -140 0 0 {name=l12 sig_type=std_logic lab=VCTRL}
T {xlpfa0} -1360 -392.0 0 0 0.25 0.25 {}
C {REY_PLL_SKY130A/REYPLL_RCU.sym} -1300 -70 0 0 {name=xlpfa1}
C {devices/lab_pin.sym} -1320 -70 0 0 {name=l13 sig_type=std_logic lab=R4}
C {devices/lab_pin.sym} -1320 -50 0 0 {name=l14 sig_type=std_logic lab=R5}
C {devices/lab_pin.sym} -1320 -30 0 0 {name=l15 sig_type=std_logic lab=R5}
C {devices/lab_pin.sym} -1320 -10 0 0 {name=l16 sig_type=std_logic lab=R6}
C {devices/lab_pin.sym} -1320 10 0 0 {name=l17 sig_type=std_logic lab=R6}
C {devices/lab_pin.sym} -1320 30 0 0 {name=l18 sig_type=std_logic lab=R7}
C {devices/lab_pin.sym} -1320 50 0 0 {name=l19 sig_type=std_logic lab=R7}
C {devices/lab_pin.sym} -1320 70 0 0 {name=l20 sig_type=std_logic lab=R8}
C {devices/lab_pin.sym} -1320 90 0 0 {name=l21 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} -1320 110 0 0 {name=l22 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -1320 130 0 0 {name=l23 sig_type=std_logic lab=VLPFZ}
T {xlpfa1} -1360 -102.0 0 0 0.25 0.25 {}
C {REY_PLL_SKY130A/REYPLL_RCU.sym} -1300 200 0 0 {name=xlpfa2}
C {devices/lab_pin.sym} -1320 200 0 0 {name=l24 sig_type=std_logic lab=R8}
C {devices/lab_pin.sym} -1320 220 0 0 {name=l25 sig_type=std_logic lab=R9}
C {devices/lab_pin.sym} -1320 240 0 0 {name=l26 sig_type=std_logic lab=R9}
C {devices/lab_pin.sym} -1320 260 0 0 {name=l27 sig_type=std_logic lab=R10}
C {devices/lab_pin.sym} -1320 280 0 0 {name=l28 sig_type=std_logic lab=R10}
C {devices/lab_pin.sym} -1320 300 0 0 {name=l29 sig_type=std_logic lab=R11}
C {devices/lab_pin.sym} -1320 320 0 0 {name=l30 sig_type=std_logic lab=R11}
C {devices/lab_pin.sym} -1320 340 0 0 {name=l31 sig_type=std_logic lab=R12}
C {devices/lab_pin.sym} -1320 360 0 0 {name=l32 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} -1320 380 0 0 {name=l33 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -1320 400 0 0 {name=l34 sig_type=std_logic lab=VLPFZ}
T {xlpfa2} -1360 168.0 0 0 0.25 0.25 {}
C {REY_PLL_SKY130A/REYPLL_RCU.sym} -1300 470 0 0 {name=xlpfa3}
C {devices/lab_pin.sym} -1320 470 0 0 {name=l35 sig_type=std_logic lab=R12}
C {devices/lab_pin.sym} -1320 490 0 0 {name=l36 sig_type=std_logic lab=TA1}
C {devices/lab_pin.sym} -1320 510 0 0 {name=l37 sig_type=std_logic lab=TA1}
C {devices/lab_pin.sym} -1320 530 0 0 {name=l38 sig_type=std_logic lab=TA2}
C {devices/lab_pin.sym} -1320 550 0 0 {name=l39 sig_type=std_logic lab=TA2}
C {devices/lab_pin.sym} -1320 570 0 0 {name=l40 sig_type=std_logic lab=TA3}
C {devices/lab_pin.sym} -1320 590 0 0 {name=l41 sig_type=std_logic lab=TA3}
C {devices/lab_pin.sym} -1320 610 0 0 {name=l42 sig_type=std_logic lab=TA4}
C {devices/lab_pin.sym} -1320 630 0 0 {name=l43 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} -1320 650 0 0 {name=l44 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -1320 670 0 0 {name=l45 sig_type=std_logic lab=VLPFZ}
T {xlpfa3} -1360 438.0 0 0 0.25 0.25 {}
T {B: R12..R24, downwards} -880 -470 0 0 0.35 0.35 {}
C {REY_PLL_SKY130A/REYPLL_RCU.sym} -820 -360 0 0 {name=xlpfb0}
C {devices/lab_pin.sym} -840 -360 0 0 {name=l46 sig_type=std_logic lab=VLPFZ}
C {devices/lab_pin.sym} -840 -340 0 0 {name=l47 sig_type=std_logic lab=R23}
C {devices/lab_pin.sym} -840 -320 0 0 {name=l48 sig_type=std_logic lab=R23}
C {devices/lab_pin.sym} -840 -300 0 0 {name=l49 sig_type=std_logic lab=R22}
C {devices/lab_pin.sym} -840 -280 0 0 {name=l50 sig_type=std_logic lab=R22}
C {devices/lab_pin.sym} -840 -260 0 0 {name=l51 sig_type=std_logic lab=R21}
C {devices/lab_pin.sym} -840 -240 0 0 {name=l52 sig_type=std_logic lab=R21}
C {devices/lab_pin.sym} -840 -220 0 0 {name=l53 sig_type=std_logic lab=R20}
C {devices/lab_pin.sym} -840 -200 0 0 {name=l54 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} -840 -180 0 0 {name=l55 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -840 -160 0 0 {name=l56 sig_type=std_logic lab=VLPFZ}
T {xlpfb0} -880 -392.0 0 0 0.25 0.25 {}
C {REY_PLL_SKY130A/REYPLL_RCU.sym} -820 -90 0 0 {name=xlpfb1}
C {devices/lab_pin.sym} -840 -90 0 0 {name=l57 sig_type=std_logic lab=R20}
C {devices/lab_pin.sym} -840 -70 0 0 {name=l58 sig_type=std_logic lab=R19}
C {devices/lab_pin.sym} -840 -50 0 0 {name=l59 sig_type=std_logic lab=R19}
C {devices/lab_pin.sym} -840 -30 0 0 {name=l60 sig_type=std_logic lab=R18}
C {devices/lab_pin.sym} -840 -10 0 0 {name=l61 sig_type=std_logic lab=R18}
C {devices/lab_pin.sym} -840 10 0 0 {name=l62 sig_type=std_logic lab=R17}
C {devices/lab_pin.sym} -840 30 0 0 {name=l63 sig_type=std_logic lab=R17}
C {devices/lab_pin.sym} -840 50 0 0 {name=l64 sig_type=std_logic lab=R16}
C {devices/lab_pin.sym} -840 70 0 0 {name=l65 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} -840 90 0 0 {name=l66 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -840 110 0 0 {name=l67 sig_type=std_logic lab=VLPFZ}
T {xlpfb1} -880 -122.0 0 0 0.25 0.25 {}
C {REY_PLL_SKY130A/REYPLL_RCU.sym} -820 180 0 0 {name=xlpfb2}
C {devices/lab_pin.sym} -840 180 0 0 {name=l68 sig_type=std_logic lab=R16}
C {devices/lab_pin.sym} -840 200 0 0 {name=l69 sig_type=std_logic lab=R15}
C {devices/lab_pin.sym} -840 220 0 0 {name=l70 sig_type=std_logic lab=R15}
C {devices/lab_pin.sym} -840 240 0 0 {name=l71 sig_type=std_logic lab=R14}
C {devices/lab_pin.sym} -840 260 0 0 {name=l72 sig_type=std_logic lab=R14}
C {devices/lab_pin.sym} -840 280 0 0 {name=l73 sig_type=std_logic lab=R13}
C {devices/lab_pin.sym} -840 300 0 0 {name=l74 sig_type=std_logic lab=R13}
C {devices/lab_pin.sym} -840 320 0 0 {name=l75 sig_type=std_logic lab=R12}
C {devices/lab_pin.sym} -840 340 0 0 {name=l76 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} -840 360 0 0 {name=l77 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -840 380 0 0 {name=l78 sig_type=std_logic lab=VLPFZ}
T {xlpfb2} -880 148.0 0 0 0.25 0.25 {}
C {REY_PLL_SKY130A/REYPLL_RCU.sym} -820 450 0 0 {name=xlpfb3}
C {devices/lab_pin.sym} -840 450 0 0 {name=l79 sig_type=std_logic lab=R12}
C {devices/lab_pin.sym} -840 470 0 0 {name=l80 sig_type=std_logic lab=TB1}
C {devices/lab_pin.sym} -840 490 0 0 {name=l81 sig_type=std_logic lab=TB1}
C {devices/lab_pin.sym} -840 510 0 0 {name=l82 sig_type=std_logic lab=TB2}
C {devices/lab_pin.sym} -840 530 0 0 {name=l83 sig_type=std_logic lab=TB2}
C {devices/lab_pin.sym} -840 550 0 0 {name=l84 sig_type=std_logic lab=TB3}
C {devices/lab_pin.sym} -840 570 0 0 {name=l85 sig_type=std_logic lab=TB3}
C {devices/lab_pin.sym} -840 590 0 0 {name=l86 sig_type=std_logic lab=TB4}
C {devices/lab_pin.sym} -840 610 0 0 {name=l87 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} -840 630 0 0 {name=l88 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -840 650 0 0 {name=l89 sig_type=std_logic lab=VLPFZ}
T {xlpfb3} -880 418.0 0 0 0.25 0.25 {}
P 4 5 -1520 -860 -580 -860 -580 730 -1520 730 -1520 -860 {dash=4}
