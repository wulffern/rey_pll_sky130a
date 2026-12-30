v {xschem version=3.4.7 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
T {REY_PLL_RINV: an inverter of the ring, its supply on VS} -1450 -820 0 0 0.5 0.5 {}
C {devices/ipin.sym} -1400 -740 0 0 {name=p0 lab=A}
C {devices/opin.sym} -1240 -740 0 0 {name=p1 lab=Y}
C {devices/ipin.sym} -1080 -740 0 0 {name=p2 lab=VS}
C {devices/ipin.sym} -920 -740 0 0 {name=p3 lab=VDD_1V8}
C {devices/ipin.sym} -760 -740 0 0 {name=p4 lab=VSS}
C {REY_TR_SKY130A/REYTR_PCHDL.sym} -900 -420 0 0 {name=xp0}
C {devices/lab_pin.sym} -860 -390 3 0 {name=l1 sig_type=std_logic lab=VS}
C {devices/lab_pin.sym} -900 -420 0 0 {name=l2 sig_type=std_logic lab=A}
C {devices/lab_pin.sym} -860 -450 1 0 {name=l3 sig_type=std_logic lab=Y}
C {devices/lab_pin.sym} -860 -420 2 0 {name=l4 sig_type=std_logic lab=VDD_1V8}
C {REY_TR_SKY130A/REYTR_NCHDL.sym} -900 -200 0 0 {name=xn0}
C {devices/lab_pin.sym} -860 -230 1 0 {name=l5 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} -900 -200 0 0 {name=l6 sig_type=std_logic lab=A}
C {devices/lab_pin.sym} -860 -170 3 0 {name=l7 sig_type=std_logic lab=Y}
C {devices/lab_pin.sym} -860 -200 2 0 {name=l8 sig_type=std_logic lab=VSS}
P 4 5 -1490 -860 -700 -860 -700 -100 -1490 -100 -1490 -860 {dash=4}
