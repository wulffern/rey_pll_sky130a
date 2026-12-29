v {xschem version=3.0.0 file_version=1.2 }
G {}
K {}
V {}
S {}
E {}
C {devices/iopin.sym} 0 0 0 0 {name=p0 lab=CK_FB}
C {devices/iopin.sym} 0 20 0 0 {name=p1 lab=CK_REF}
C {devices/iopin.sym} 0 40 0 0 {name=p2 lab=DN_N}
C {devices/iopin.sym} 0 60 0 0 {name=p3 lab=KICK}
C {devices/iopin.sym} 0 80 0 0 {name=p4 lab=OLH}
C {devices/iopin.sym} 0 100 0 0 {name=p5 lab=OLL}
C {devices/iopin.sym} 0 120 0 0 {name=p6 lab=PWRUP_1V8}
C {devices/iopin.sym} 0 140 0 0 {name=p7 lab=UP}
C {devices/iopin.sym} 0 160 0 0 {name=p8 lab=VDD_1V8}
C {devices/iopin.sym} 0 180 0 0 {name=p9 lab=VHI_N}
C {devices/iopin.sym} 0 200 0 0 {name=p10 lab=VLO}
C {devices/iopin.sym} 0 220 0 0 {name=p11 lab=VSS}
C {REY_PLL_SKY130A/REY_PLL_PFDC.sym} 400 0 0 0 {name=Xxpfdc}
N 230.0 -110.0 250.0 -110.0 {lab=VDD_1V8}
C {devices/lab_pin.sym} 230.0 -110.0 0 0 {name=l0 sig_type=std_logic lab=VDD_1V8 }
N 230.0 -90.0 250.0 -90.0 {lab=VSS}
C {devices/lab_pin.sym} 230.0 -90.0 0 0 {name=l1 sig_type=std_logic lab=VSS }
N 230.0 -70.0 250.0 -70.0 {lab=PWRUP_1V8}
C {devices/lab_pin.sym} 230.0 -70.0 0 0 {name=l2 sig_type=std_logic lab=PWRUP_1V8 }
N 230.0 -50.0 250.0 -50.0 {lab=CK_REF}
C {devices/lab_pin.sym} 230.0 -50.0 0 0 {name=l3 sig_type=std_logic lab=CK_REF }
N 570.0 -110.0 550.0 -110.0 {lab=CK_FB}
C {devices/lab_pin.sym} 570.0 -110.0 2 0 {name=l4 sig_type=std_logic lab=CK_FB }
N 570.0 -90.0 550.0 -90.0 {lab=UP}
C {devices/lab_pin.sym} 570.0 -90.0 2 0 {name=l5 sig_type=std_logic lab=UP }
N 570.0 -70.0 550.0 -70.0 {lab=DN_N}
C {devices/lab_pin.sym} 570.0 -70.0 2 0 {name=l6 sig_type=std_logic lab=DN_N }
N 230.0 -30.0 250.0 -30.0 {lab=OLH}
C {devices/lab_pin.sym} 230.0 -30.0 0 0 {name=l7 sig_type=std_logic lab=OLH }
N 230.0 -10.0 250.0 -10.0 {lab=OLL}
C {devices/lab_pin.sym} 230.0 -10.0 0 0 {name=l8 sig_type=std_logic lab=OLL }
N 570.0 -50.0 550.0 -50.0 {lab=KICK}
C {devices/lab_pin.sym} 570.0 -50.0 2 0 {name=l9 sig_type=std_logic lab=KICK }
N 570.0 -30.0 550.0 -30.0 {lab=VHI_N}
C {devices/lab_pin.sym} 570.0 -30.0 2 0 {name=l10 sig_type=std_logic lab=VHI_N }
N 570.0 -10.0 550.0 -10.0 {lab=VLO}
C {devices/lab_pin.sym} 570.0 -10.0 2 0 {name=l11 sig_type=std_logic lab=VLO }
