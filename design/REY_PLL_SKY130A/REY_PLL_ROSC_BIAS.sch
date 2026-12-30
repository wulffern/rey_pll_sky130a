v {xschem version=3.4.7 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
T {REY_PLL_ROSC_BIAS: I = Vgs(MN1) / R, without its mirrors} -1450 -820 0 0 0.5 0.5 {}
C {devices/ipin.sym} -1400 -740 0 0 {name=p0 lab=VSS}
C {devices/ipin.sym} -1240 -740 0 0 {name=p1 lab=TRIM0}
C {devices/ipin.sym} -1080 -740 0 0 {name=p2 lab=TRIM1}
C {devices/ipin.sym} -920 -740 0 0 {name=p3 lab=TRIM2}
C {devices/opin.sym} -760 -740 0 0 {name=p4 lab=VBP}
C {devices/ipin.sym} -600 -740 0 0 {name=p5 lab=VX}
C {devices/ipin.sym} -440 -740 0 0 {name=p6 lab=XST}
C {devices/opin.sym} -280 -740 0 0 {name=p7 lab=VG}
T {MN2 (LVT) follows VX down to VG, so R carries Vgs(MN1)/R} -1450 -610 0 0 0.3 0.3 {}
C {REY_ATR_SKY130A/REYATR_NCH_2C5F0.sym} -1250 -480 0 0 {name=xmn1}
C {devices/lab_pin.sym} -1210 -510 1 0 {name=l1 sig_type=std_logic lab=VX}
C {devices/lab_pin.sym} -1250 -480 0 0 {name=l2 sig_type=std_logic lab=VG}
C {devices/lab_pin.sym} -1210 -450 3 0 {name=l3 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} -1210 -480 2 0 {name=l4 sig_type=std_logic lab=VSS}
C {REY_ATR_SKY130A/REYATR_LVT_NCH_2C5F0.sym} -950 -480 0 0 {name=xmn2[3:0]}
C {devices/lab_pin.sym} -910 -510 1 0 {name=l5 sig_type=std_logic lab=VBP}
C {devices/lab_pin.sym} -950 -480 0 0 {name=l6 sig_type=std_logic lab=VX}
C {devices/lab_pin.sym} -910 -450 3 0 {name=l7 sig_type=std_logic lab=VG}
C {devices/lab_pin.sym} -910 -480 2 0 {name=l8 sig_type=std_logic lab=VSS}
T {Start-up: while VG is low XST is high, and MS3 pulls VBP down into VG} -690 -610 0 0 0.3 0.3 {}
C {REY_ATR_SKY130A/REYATR_NCH_4C1F2.sym} -600 -480 0 0 {name=xms2[1:0]}
C {devices/lab_pin.sym} -560 -510 1 0 {name=l9 sig_type=std_logic lab=XST}
C {devices/lab_pin.sym} -600 -480 0 0 {name=l10 sig_type=std_logic lab=VG}
C {devices/lab_pin.sym} -560 -450 3 0 {name=l11 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} -560 -480 2 0 {name=l12 sig_type=std_logic lab=VSS}
C {REY_ATR_SKY130A/REYATR_NCH_4C1F2.sym} -300 -480 0 0 {name=xms3}
C {devices/lab_pin.sym} -260 -510 1 0 {name=l13 sig_type=std_logic lab=VBP}
C {devices/lab_pin.sym} -300 -480 0 0 {name=l14 sig_type=std_logic lab=XST}
C {devices/lab_pin.sym} -260 -450 3 0 {name=l15 sig_type=std_logic lab=VG}
C {devices/lab_pin.sym} -260 -480 2 0 {name=l16 sig_type=std_logic lab=VSS}
T {R in units of 15.3 kOhm: 38.3 fixed, then 7.65, 15.3 and 30.6, each shorted when its TRIM is high} -1450 -270 0 0 0.3 0.3 {}
C {REY_ATR_SKY130A/REYATR_RES_36C2F0.sym} -1250 -200 0 0 {name=xrf0}
C {devices/lab_pin.sym} -1250 -200 0 0 {name=l17 sig_type=std_logic lab=VG}
C {devices/lab_pin.sym} -1170 -200 2 0 {name=l18 sig_type=std_logic lab=RFA}
C {devices/lab_pin.sym} -1210 -180 3 0 {name=l19 sig_type=std_logic lab=VSS}
C {REY_ATR_SKY130A/REYATR_RES_36C2F0.sym} -950 -200 0 0 {name=xrf1}
C {devices/lab_pin.sym} -950 -200 0 0 {name=l20 sig_type=std_logic lab=RFA}
C {devices/lab_pin.sym} -870 -200 2 0 {name=l21 sig_type=std_logic lab=RF}
C {devices/lab_pin.sym} -910 -180 3 0 {name=l22 sig_type=std_logic lab=VSS}
C {REY_ATR_SKY130A/REYATR_RES_36C2F0.sym} -650 -200 0 0 {name=xrf2[1:0]}
C {devices/lab_pin.sym} -650 -200 0 0 {name=l23 sig_type=std_logic lab=RF}
C {devices/lab_pin.sym} -570 -200 2 0 {name=l24 sig_type=std_logic lab=RT0}
C {devices/lab_pin.sym} -610 -180 3 0 {name=l25 sig_type=std_logic lab=VSS}
C {REY_ATR_SKY130A/REYATR_RES_36C2F0.sym} -350 -200 0 0 {name=xrt0[1:0]}
C {devices/lab_pin.sym} -350 -200 0 0 {name=l26 sig_type=std_logic lab=RT0}
C {devices/lab_pin.sym} -270 -200 2 0 {name=l27 sig_type=std_logic lab=RT1}
C {devices/lab_pin.sym} -310 -180 3 0 {name=l28 sig_type=std_logic lab=VSS}
C {REY_ATR_SKY130A/REYATR_RES_36C2F0.sym} -50 -200 0 0 {name=xrt1}
C {devices/lab_pin.sym} -50 -200 0 0 {name=l29 sig_type=std_logic lab=RT1}
C {devices/lab_pin.sym} 30 -200 2 0 {name=l30 sig_type=std_logic lab=RT2}
C {devices/lab_pin.sym} -10 -180 3 0 {name=l31 sig_type=std_logic lab=VSS}
C {REY_ATR_SKY130A/REYATR_RES_36C2F0.sym} 250 -200 0 0 {name=xrt2a}
C {devices/lab_pin.sym} 250 -200 0 0 {name=l32 sig_type=std_logic lab=RT2}
C {devices/lab_pin.sym} 330 -200 2 0 {name=l33 sig_type=std_logic lab=RT2B}
C {devices/lab_pin.sym} 290 -180 3 0 {name=l34 sig_type=std_logic lab=VSS}
C {REY_ATR_SKY130A/REYATR_RES_36C2F0.sym} 550 -200 0 0 {name=xrt2b}
C {devices/lab_pin.sym} 550 -200 0 0 {name=l35 sig_type=std_logic lab=RT2B}
C {devices/lab_pin.sym} 630 -200 2 0 {name=l36 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 590 -180 3 0 {name=l37 sig_type=std_logic lab=VSS}
C {REY_ATR_SKY130A/REYATR_NCH_4C1F2.sym} -350 -40 0 0 {name=xst0}
C {devices/lab_pin.sym} -310 -70 1 0 {name=l38 sig_type=std_logic lab=RT0}
C {devices/lab_pin.sym} -350 -40 0 0 {name=l39 sig_type=std_logic lab=TRIM0}
C {devices/lab_pin.sym} -310 -10 3 0 {name=l40 sig_type=std_logic lab=RT1}
C {devices/lab_pin.sym} -310 -40 2 0 {name=l41 sig_type=std_logic lab=VSS}
C {REY_ATR_SKY130A/REYATR_NCH_4C1F2.sym} -50 -40 0 0 {name=xst1}
C {devices/lab_pin.sym} -10 -70 1 0 {name=l42 sig_type=std_logic lab=RT1}
C {devices/lab_pin.sym} -50 -40 0 0 {name=l43 sig_type=std_logic lab=TRIM1}
C {devices/lab_pin.sym} -10 -10 3 0 {name=l44 sig_type=std_logic lab=RT2}
C {devices/lab_pin.sym} -10 -40 2 0 {name=l45 sig_type=std_logic lab=VSS}
C {REY_ATR_SKY130A/REYATR_NCH_4C1F2.sym} 250 -40 0 0 {name=xst2}
C {devices/lab_pin.sym} 290 -70 1 0 {name=l46 sig_type=std_logic lab=RT2}
C {devices/lab_pin.sym} 250 -40 0 0 {name=l47 sig_type=std_logic lab=TRIM2}
C {devices/lab_pin.sym} 290 -10 3 0 {name=l48 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 290 -40 2 0 {name=l49 sig_type=std_logic lab=VSS}
P 4 5 -1490 -860 720 -860 720 80 -1490 80 -1490 -860 {dash=4}
