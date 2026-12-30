v {xschem version=3.0.0 file_version=1.2 }
G {}
K {}
V {}
S {}
E {}
C {devices/iopin.sym} 0 0 0 0 {name=p0 lab=VBP}
C {devices/iopin.sym} 0 20 0 0 {name=p1 lab=VCTRL}
C {devices/iopin.sym} 0 40 0 0 {name=p2 lab=VDD_1V8}
C {devices/iopin.sym} 0 60 0 0 {name=p3 lab=VG}
C {devices/iopin.sym} 0 80 0 0 {name=p4 lab=VS}
C {devices/iopin.sym} 0 100 0 0 {name=p5 lab=VX}
C {devices/iopin.sym} 0 120 0 0 {name=p6 lab=XST}
C {REY_PLL_SKY130A/REY_PLL_ROSC_MIR.sym} 400 0 0 0 {name=Xxmir}
N 230.0 -70.0 250.0 -70.0 {lab=VDD_1V8}
C {devices/lab_pin.sym} 230.0 -70.0 0 0 {name=l0 sig_type=std_logic lab=VDD_1V8 }
N 230.0 -50.0 250.0 -50.0 {lab=VCTRL}
C {devices/lab_pin.sym} 230.0 -50.0 0 0 {name=l1 sig_type=std_logic lab=VCTRL }
N 230.0 -30.0 250.0 -30.0 {lab=VG}
C {devices/lab_pin.sym} 230.0 -30.0 0 0 {name=l2 sig_type=std_logic lab=VG }
N 570.0 -70.0 550.0 -70.0 {lab=VBP}
C {devices/lab_pin.sym} 570.0 -70.0 2 0 {name=l3 sig_type=std_logic lab=VBP }
N 570.0 -50.0 550.0 -50.0 {lab=VX}
C {devices/lab_pin.sym} 570.0 -50.0 2 0 {name=l4 sig_type=std_logic lab=VX }
N 570.0 -30.0 550.0 -30.0 {lab=XST}
C {devices/lab_pin.sym} 570.0 -30.0 2 0 {name=l5 sig_type=std_logic lab=XST }
N 570.0 -10.0 550.0 -10.0 {lab=VS}
C {devices/lab_pin.sym} 570.0 -10.0 2 0 {name=l6 sig_type=std_logic lab=VS }
