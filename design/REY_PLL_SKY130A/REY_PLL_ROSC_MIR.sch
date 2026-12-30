v {xschem version=3.4.7 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
T {REY_PLL_ROSC_MIR: the pmos mirrors, one array with one centre} -1450 -820 0 0 0.5 0.5 {}
C {devices/ipin.sym} -1400 -740 0 0 {name=p0 lab=VDD_1V8}
C {devices/ipin.sym} -1240 -740 0 0 {name=p1 lab=VCTRL}
C {devices/ipin.sym} -1080 -740 0 0 {name=p2 lab=VG}
C {devices/opin.sym} -920 -740 0 0 {name=p3 lab=VBP}
C {devices/opin.sym} -760 -740 0 0 {name=p4 lab=VX}
C {devices/opin.sym} -600 -740 0 0 {name=p5 lab=XST}
C {devices/opin.sym} -440 -740 0 0 {name=p6 lab=VS}
T {Units: 4 in the diode on VBP, 4 into the bias on VX, 8 fixed on VS, 16 tuned. Drawn as they stand, bottom row to the left; dummies at both ends} -1450 -640 0 0 0.3 0.3 {}
C {REY_ATR_SKY130A/REYATR_LVT_PCH_8C5F0.sym} -1350 -500 0 0 {name=xma0}
C {devices/lab_pin.sym} -1310 -530 1 0 {name=l1 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -1310 -500 2 0 {name=l2 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -1310 -470 3 0 {name=l3 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -1350 -500 0 0 {name=l4 sig_type=std_logic lab=VDD_1V8}
C {REY_ATR_SKY130A/REYATR_LVT_PCH_8C5F0.sym} -1120 -500 0 0 {name=xma1}
C {devices/lab_pin.sym} -1080 -530 1 0 {name=l5 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -1080 -500 2 0 {name=l6 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -1080 -470 3 0 {name=l7 sig_type=std_logic lab=NCA}
C {devices/lab_pin.sym} -1120 -500 0 0 {name=l8 sig_type=std_logic lab=VBP}
C {REY_ATR_SKY130A/REYATR_LVT_PCH_8C5F0.sym} -890 -500 0 0 {name=xma2}
C {devices/lab_pin.sym} -850 -530 1 0 {name=l9 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -850 -500 2 0 {name=l10 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -850 -470 3 0 {name=l11 sig_type=std_logic lab=VS}
C {devices/lab_pin.sym} -890 -500 0 0 {name=l12 sig_type=std_logic lab=VBP}
C {REY_ATR_SKY130A/REYATR_LVT_PCH_8C5F0.sym} -660 -500 0 0 {name=xma3}
C {devices/lab_pin.sym} -620 -530 1 0 {name=l13 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -620 -500 2 0 {name=l14 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -620 -470 3 0 {name=l15 sig_type=std_logic lab=NCA}
C {devices/lab_pin.sym} -660 -500 0 0 {name=l16 sig_type=std_logic lab=VBP}
C {REY_ATR_SKY130A/REYATR_LVT_PCH_8C5F0.sym} -430 -500 0 0 {name=xma4}
C {devices/lab_pin.sym} -390 -530 1 0 {name=l17 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -390 -500 2 0 {name=l18 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -390 -470 3 0 {name=l19 sig_type=std_logic lab=VBP}
C {devices/lab_pin.sym} -430 -500 0 0 {name=l20 sig_type=std_logic lab=VBP}
C {REY_ATR_SKY130A/REYATR_LVT_PCH_8C5F0.sym} -200 -500 0 0 {name=xma5}
C {devices/lab_pin.sym} -160 -530 1 0 {name=l21 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -160 -500 2 0 {name=l22 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -160 -470 3 0 {name=l23 sig_type=std_logic lab=VX}
C {devices/lab_pin.sym} -200 -500 0 0 {name=l24 sig_type=std_logic lab=VBP}
C {REY_ATR_SKY130A/REYATR_LVT_PCH_8C5F0.sym} 30 -500 0 0 {name=xma6}
C {devices/lab_pin.sym} 70 -530 1 0 {name=l25 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} 70 -500 2 0 {name=l26 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} 70 -470 3 0 {name=l27 sig_type=std_logic lab=NCA}
C {devices/lab_pin.sym} 30 -500 0 0 {name=l28 sig_type=std_logic lab=VBP}
C {REY_ATR_SKY130A/REYATR_LVT_PCH_8C5F0.sym} 260 -500 0 0 {name=xma7}
C {devices/lab_pin.sym} 300 -530 1 0 {name=l29 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} 300 -500 2 0 {name=l30 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} 300 -470 3 0 {name=l31 sig_type=std_logic lab=VS}
C {devices/lab_pin.sym} 260 -500 0 0 {name=l32 sig_type=std_logic lab=VBP}
C {REY_ATR_SKY130A/REYATR_LVT_PCH_8C5F0.sym} 490 -500 0 0 {name=xma8}
C {devices/lab_pin.sym} 530 -530 1 0 {name=l33 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} 530 -500 2 0 {name=l34 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} 530 -470 3 0 {name=l35 sig_type=std_logic lab=NCA}
C {devices/lab_pin.sym} 490 -500 0 0 {name=l36 sig_type=std_logic lab=VBP}
C {REY_ATR_SKY130A/REYATR_LVT_PCH_8C5F0.sym} 720 -500 0 0 {name=xma9}
C {devices/lab_pin.sym} 760 -530 1 0 {name=l37 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} 760 -500 2 0 {name=l38 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} 760 -470 3 0 {name=l39 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} 720 -500 0 0 {name=l40 sig_type=std_logic lab=VDD_1V8}
C {REY_ATR_SKY130A/REYATR_LVT_PCH_8C5F0.sym} -1350 -330 0 0 {name=xmb0}
C {devices/lab_pin.sym} -1310 -360 1 0 {name=l41 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -1310 -330 2 0 {name=l42 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -1310 -300 3 0 {name=l43 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -1350 -330 0 0 {name=l44 sig_type=std_logic lab=VDD_1V8}
C {REY_ATR_SKY130A/REYATR_LVT_PCH_8C5F0.sym} -1120 -330 0 0 {name=xmb1}
C {devices/lab_pin.sym} -1080 -360 1 0 {name=l45 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -1080 -330 2 0 {name=l46 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -1080 -300 3 0 {name=l47 sig_type=std_logic lab=NCB}
C {devices/lab_pin.sym} -1120 -330 0 0 {name=l48 sig_type=std_logic lab=VBP}
C {REY_ATR_SKY130A/REYATR_LVT_PCH_8C5F0.sym} -890 -330 0 0 {name=xmb2}
C {devices/lab_pin.sym} -850 -360 1 0 {name=l49 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -850 -330 2 0 {name=l50 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -850 -300 3 0 {name=l51 sig_type=std_logic lab=VS}
C {devices/lab_pin.sym} -890 -330 0 0 {name=l52 sig_type=std_logic lab=VBP}
C {REY_ATR_SKY130A/REYATR_LVT_PCH_8C5F0.sym} -660 -330 0 0 {name=xmb3}
C {devices/lab_pin.sym} -620 -360 1 0 {name=l53 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -620 -330 2 0 {name=l54 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -620 -300 3 0 {name=l55 sig_type=std_logic lab=NCB}
C {devices/lab_pin.sym} -660 -330 0 0 {name=l56 sig_type=std_logic lab=VBP}
C {REY_ATR_SKY130A/REYATR_LVT_PCH_8C5F0.sym} -430 -330 0 0 {name=xmb4}
C {devices/lab_pin.sym} -390 -360 1 0 {name=l57 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -390 -330 2 0 {name=l58 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -390 -300 3 0 {name=l59 sig_type=std_logic lab=VX}
C {devices/lab_pin.sym} -430 -330 0 0 {name=l60 sig_type=std_logic lab=VBP}
C {REY_ATR_SKY130A/REYATR_LVT_PCH_8C5F0.sym} -200 -330 0 0 {name=xmb5}
C {devices/lab_pin.sym} -160 -360 1 0 {name=l61 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -160 -330 2 0 {name=l62 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -160 -300 3 0 {name=l63 sig_type=std_logic lab=VBP}
C {devices/lab_pin.sym} -200 -330 0 0 {name=l64 sig_type=std_logic lab=VBP}
C {REY_ATR_SKY130A/REYATR_LVT_PCH_8C5F0.sym} 30 -330 0 0 {name=xmb6}
C {devices/lab_pin.sym} 70 -360 1 0 {name=l65 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} 70 -330 2 0 {name=l66 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} 70 -300 3 0 {name=l67 sig_type=std_logic lab=NCB}
C {devices/lab_pin.sym} 30 -330 0 0 {name=l68 sig_type=std_logic lab=VBP}
C {REY_ATR_SKY130A/REYATR_LVT_PCH_8C5F0.sym} 260 -330 0 0 {name=xmb7}
C {devices/lab_pin.sym} 300 -360 1 0 {name=l69 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} 300 -330 2 0 {name=l70 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} 300 -300 3 0 {name=l71 sig_type=std_logic lab=VS}
C {devices/lab_pin.sym} 260 -330 0 0 {name=l72 sig_type=std_logic lab=VBP}
C {REY_ATR_SKY130A/REYATR_LVT_PCH_8C5F0.sym} 490 -330 0 0 {name=xmb8}
C {devices/lab_pin.sym} 530 -360 1 0 {name=l73 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} 530 -330 2 0 {name=l74 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} 530 -300 3 0 {name=l75 sig_type=std_logic lab=NCB}
C {devices/lab_pin.sym} 490 -330 0 0 {name=l76 sig_type=std_logic lab=VBP}
C {REY_ATR_SKY130A/REYATR_LVT_PCH_8C5F0.sym} 720 -330 0 0 {name=xmb9}
C {devices/lab_pin.sym} 760 -360 1 0 {name=l77 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} 760 -330 2 0 {name=l78 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} 760 -300 3 0 {name=l79 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} 720 -330 0 0 {name=l80 sig_type=std_logic lab=VDD_1V8}
C {REY_ATR_SKY130A/REYATR_LVT_PCH_8C5F0.sym} -1350 -160 0 0 {name=xmc0}
C {devices/lab_pin.sym} -1310 -190 1 0 {name=l81 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -1310 -160 2 0 {name=l82 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -1310 -130 3 0 {name=l83 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -1350 -160 0 0 {name=l84 sig_type=std_logic lab=VDD_1V8}
C {REY_ATR_SKY130A/REYATR_LVT_PCH_8C5F0.sym} -1120 -160 0 0 {name=xmc1}
C {devices/lab_pin.sym} -1080 -190 1 0 {name=l85 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -1080 -160 2 0 {name=l86 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -1080 -130 3 0 {name=l87 sig_type=std_logic lab=NCB}
C {devices/lab_pin.sym} -1120 -160 0 0 {name=l88 sig_type=std_logic lab=VBP}
C {REY_ATR_SKY130A/REYATR_LVT_PCH_8C5F0.sym} -890 -160 0 0 {name=xmc2}
C {devices/lab_pin.sym} -850 -190 1 0 {name=l89 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -850 -160 2 0 {name=l90 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -850 -130 3 0 {name=l91 sig_type=std_logic lab=VS}
C {devices/lab_pin.sym} -890 -160 0 0 {name=l92 sig_type=std_logic lab=VBP}
C {REY_ATR_SKY130A/REYATR_LVT_PCH_8C5F0.sym} -660 -160 0 0 {name=xmc3}
C {devices/lab_pin.sym} -620 -190 1 0 {name=l93 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -620 -160 2 0 {name=l94 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -620 -130 3 0 {name=l95 sig_type=std_logic lab=NCB}
C {devices/lab_pin.sym} -660 -160 0 0 {name=l96 sig_type=std_logic lab=VBP}
C {REY_ATR_SKY130A/REYATR_LVT_PCH_8C5F0.sym} -430 -160 0 0 {name=xmc4}
C {devices/lab_pin.sym} -390 -190 1 0 {name=l97 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -390 -160 2 0 {name=l98 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -390 -130 3 0 {name=l99 sig_type=std_logic lab=VX}
C {devices/lab_pin.sym} -430 -160 0 0 {name=l100 sig_type=std_logic lab=VBP}
C {REY_ATR_SKY130A/REYATR_LVT_PCH_8C5F0.sym} -200 -160 0 0 {name=xmc5}
C {devices/lab_pin.sym} -160 -190 1 0 {name=l101 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -160 -160 2 0 {name=l102 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -160 -130 3 0 {name=l103 sig_type=std_logic lab=VBP}
C {devices/lab_pin.sym} -200 -160 0 0 {name=l104 sig_type=std_logic lab=VBP}
C {REY_ATR_SKY130A/REYATR_LVT_PCH_8C5F0.sym} 30 -160 0 0 {name=xmc6}
C {devices/lab_pin.sym} 70 -190 1 0 {name=l105 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} 70 -160 2 0 {name=l106 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} 70 -130 3 0 {name=l107 sig_type=std_logic lab=NCB}
C {devices/lab_pin.sym} 30 -160 0 0 {name=l108 sig_type=std_logic lab=VBP}
C {REY_ATR_SKY130A/REYATR_LVT_PCH_8C5F0.sym} 260 -160 0 0 {name=xmc7}
C {devices/lab_pin.sym} 300 -190 1 0 {name=l109 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} 300 -160 2 0 {name=l110 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} 300 -130 3 0 {name=l111 sig_type=std_logic lab=VS}
C {devices/lab_pin.sym} 260 -160 0 0 {name=l112 sig_type=std_logic lab=VBP}
C {REY_ATR_SKY130A/REYATR_LVT_PCH_8C5F0.sym} 490 -160 0 0 {name=xmc8}
C {devices/lab_pin.sym} 530 -190 1 0 {name=l113 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} 530 -160 2 0 {name=l114 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} 530 -130 3 0 {name=l115 sig_type=std_logic lab=NCB}
C {devices/lab_pin.sym} 490 -160 0 0 {name=l116 sig_type=std_logic lab=VBP}
C {REY_ATR_SKY130A/REYATR_LVT_PCH_8C5F0.sym} 720 -160 0 0 {name=xmc9}
C {devices/lab_pin.sym} 760 -190 1 0 {name=l117 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} 760 -160 2 0 {name=l118 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} 760 -130 3 0 {name=l119 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} 720 -160 0 0 {name=l120 sig_type=std_logic lab=VDD_1V8}
C {REY_ATR_SKY130A/REYATR_LVT_PCH_8C5F0.sym} -1350 10 0 0 {name=xmd0}
C {devices/lab_pin.sym} -1310 -20 1 0 {name=l121 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -1310 10 2 0 {name=l122 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -1310 40 3 0 {name=l123 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -1350 10 0 0 {name=l124 sig_type=std_logic lab=VDD_1V8}
C {REY_ATR_SKY130A/REYATR_LVT_PCH_8C5F0.sym} -1120 10 0 0 {name=xmd1}
C {devices/lab_pin.sym} -1080 -20 1 0 {name=l125 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -1080 10 2 0 {name=l126 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -1080 40 3 0 {name=l127 sig_type=std_logic lab=NCB}
C {devices/lab_pin.sym} -1120 10 0 0 {name=l128 sig_type=std_logic lab=VBP}
C {REY_ATR_SKY130A/REYATR_LVT_PCH_8C5F0.sym} -890 10 0 0 {name=xmd2}
C {devices/lab_pin.sym} -850 -20 1 0 {name=l129 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -850 10 2 0 {name=l130 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -850 40 3 0 {name=l131 sig_type=std_logic lab=VS}
C {devices/lab_pin.sym} -890 10 0 0 {name=l132 sig_type=std_logic lab=VBP}
C {REY_ATR_SKY130A/REYATR_LVT_PCH_8C5F0.sym} -660 10 0 0 {name=xmd3}
C {devices/lab_pin.sym} -620 -20 1 0 {name=l133 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -620 10 2 0 {name=l134 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -620 40 3 0 {name=l135 sig_type=std_logic lab=NCB}
C {devices/lab_pin.sym} -660 10 0 0 {name=l136 sig_type=std_logic lab=VBP}
C {REY_ATR_SKY130A/REYATR_LVT_PCH_8C5F0.sym} -430 10 0 0 {name=xmd4}
C {devices/lab_pin.sym} -390 -20 1 0 {name=l137 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -390 10 2 0 {name=l138 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -390 40 3 0 {name=l139 sig_type=std_logic lab=VBP}
C {devices/lab_pin.sym} -430 10 0 0 {name=l140 sig_type=std_logic lab=VBP}
C {REY_ATR_SKY130A/REYATR_LVT_PCH_8C5F0.sym} -200 10 0 0 {name=xmd5}
C {devices/lab_pin.sym} -160 -20 1 0 {name=l141 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -160 10 2 0 {name=l142 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -160 40 3 0 {name=l143 sig_type=std_logic lab=VX}
C {devices/lab_pin.sym} -200 10 0 0 {name=l144 sig_type=std_logic lab=VBP}
C {REY_ATR_SKY130A/REYATR_LVT_PCH_8C5F0.sym} 30 10 0 0 {name=xmd6}
C {devices/lab_pin.sym} 70 -20 1 0 {name=l145 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} 70 10 2 0 {name=l146 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} 70 40 3 0 {name=l147 sig_type=std_logic lab=NCB}
C {devices/lab_pin.sym} 30 10 0 0 {name=l148 sig_type=std_logic lab=VBP}
C {REY_ATR_SKY130A/REYATR_LVT_PCH_8C5F0.sym} 260 10 0 0 {name=xmd7}
C {devices/lab_pin.sym} 300 -20 1 0 {name=l149 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} 300 10 2 0 {name=l150 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} 300 40 3 0 {name=l151 sig_type=std_logic lab=VS}
C {devices/lab_pin.sym} 260 10 0 0 {name=l152 sig_type=std_logic lab=VBP}
C {REY_ATR_SKY130A/REYATR_LVT_PCH_8C5F0.sym} 490 10 0 0 {name=xmd8}
C {devices/lab_pin.sym} 530 -20 1 0 {name=l153 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} 530 10 2 0 {name=l154 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} 530 40 3 0 {name=l155 sig_type=std_logic lab=NCB}
C {devices/lab_pin.sym} 490 10 0 0 {name=l156 sig_type=std_logic lab=VBP}
C {REY_ATR_SKY130A/REYATR_LVT_PCH_8C5F0.sym} 720 10 0 0 {name=xmd9}
C {devices/lab_pin.sym} 760 -20 1 0 {name=l157 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} 760 10 2 0 {name=l158 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} 760 40 3 0 {name=l159 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} 720 10 0 0 {name=l160 sig_type=std_logic lab=VDD_1V8}
C {REY_ATR_SKY130A/REYATR_LVT_PCH_4C5F0.sym} -1350 180 0 0 {name=xme0}
C {devices/lab_pin.sym} -1310 180 2 0 {name=l161 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -1310 210 3 0 {name=l162 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -1350 180 0 0 {name=l163 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -1310 150 1 0 {name=l164 sig_type=std_logic lab=VDD_1V8}
C {REY_ATR_SKY130A/REYATR_LVT_PCH_4C5F0.sym} -1120 180 0 0 {name=xme1}
C {devices/lab_pin.sym} -1080 180 2 0 {name=l165 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -1080 210 3 0 {name=l166 sig_type=std_logic lab=NCB1}
C {devices/lab_pin.sym} -1120 180 0 0 {name=l167 sig_type=std_logic lab=VCTRL}
C {devices/lab_pin.sym} -1080 150 1 0 {name=l168 sig_type=std_logic lab=NCB}
C {REY_ATR_SKY130A/REYATR_LVT_PCH_4C5F0.sym} -890 180 0 0 {name=xme2}
C {devices/lab_pin.sym} -850 180 2 0 {name=l169 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -850 210 3 0 {name=l170 sig_type=std_logic lab=NCB2}
C {devices/lab_pin.sym} -890 180 0 0 {name=l171 sig_type=std_logic lab=VCTRL}
C {devices/lab_pin.sym} -850 150 1 0 {name=l172 sig_type=std_logic lab=NCB1}
C {REY_ATR_SKY130A/REYATR_LVT_PCH_4C5F0.sym} -660 180 0 0 {name=xme3}
C {devices/lab_pin.sym} -620 180 2 0 {name=l173 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -620 210 3 0 {name=l174 sig_type=std_logic lab=NCB3}
C {devices/lab_pin.sym} -660 180 0 0 {name=l175 sig_type=std_logic lab=VCTRL}
C {devices/lab_pin.sym} -620 150 1 0 {name=l176 sig_type=std_logic lab=NCB2}
C {REY_ATR_SKY130A/REYATR_LVT_PCH_4C5F0.sym} -430 180 0 0 {name=xme4}
C {devices/lab_pin.sym} -390 180 2 0 {name=l177 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -390 210 3 0 {name=l178 sig_type=std_logic lab=VS}
C {devices/lab_pin.sym} -430 180 0 0 {name=l179 sig_type=std_logic lab=VCTRL}
C {devices/lab_pin.sym} -390 150 1 0 {name=l180 sig_type=std_logic lab=NCB3}
C {REY_ATR_SKY130A/REYATR_LVT_PCH_4C5F0.sym} -200 180 0 0 {name=xme5}
C {devices/lab_pin.sym} -160 180 2 0 {name=l181 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} -160 210 3 0 {name=l182 sig_type=std_logic lab=VS}
C {devices/lab_pin.sym} -200 180 0 0 {name=l183 sig_type=std_logic lab=VCTRL}
C {devices/lab_pin.sym} -160 150 1 0 {name=l184 sig_type=std_logic lab=NCA}
C {REY_ATR_SKY130A/REYATR_LVT_PCH_4C5F0.sym} 30 180 0 0 {name=xme6}
C {devices/lab_pin.sym} 70 180 2 0 {name=l185 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} 70 210 3 0 {name=l186 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} 30 180 0 0 {name=l187 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} 70 150 1 0 {name=l188 sig_type=std_logic lab=VDD_1V8}
C {REY_ATR_SKY130A/REYATR_LVT_PCH_4C5F0.sym} 260 180 0 0 {name=xme7}
C {devices/lab_pin.sym} 300 180 2 0 {name=l189 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} 300 210 3 0 {name=l190 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} 260 180 0 0 {name=l191 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} 300 150 1 0 {name=l192 sig_type=std_logic lab=VDD_1V8}
C {REY_ATR_SKY130A/REYATR_LVT_PCH_4C5F0.sym} 490 180 0 0 {name=xme8}
C {devices/lab_pin.sym} 530 180 2 0 {name=l193 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} 530 210 3 0 {name=l194 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} 490 180 0 0 {name=l195 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} 530 150 1 0 {name=l196 sig_type=std_logic lab=VDD_1V8}
C {REY_ATR_SKY130A/REYATR_PCH_2C5F0.sym} 720 180 0 0 {name=xme9}
C {devices/lab_pin.sym} 760 210 3 0 {name=l197 sig_type=std_logic lab=XST}
C {devices/lab_pin.sym} 720 180 0 0 {name=l198 sig_type=std_logic lab=VG}
C {devices/lab_pin.sym} 760 150 1 0 {name=l199 sig_type=std_logic lab=VDD_1V8}
C {devices/lab_pin.sym} 760 180 2 0 {name=l200 sig_type=std_logic lab=VDD_1V8}
T {xme1 to xme4 and xme5 are the devices on VCTRL, xme9 the start-up pmos} -1450 270 0 0 0.3 0.3 {}
P 4 5 -1520 -860 880 -860 880 330 -1520 330 -1520 -860 {dash=4}
