#!/bin/sh
# Lock over process, temperature and supply, each process at the trim
# code that leaves VCTRL the most room at 128 MHz (extracted oscillator,
# sim/REY_PLL_ROSC/README.md): tt 0, ss 6, ff 0, sf 1, fs 0.
#   ./corners.sh Lay    extracted (work/lpe/REY_PLL_lpe.spi must exist)
#   ./corners.sh        schematic, which cannot lock at N = 16
VIEW=${1:-Sch}
cicsim run --name ${VIEW}_corners --threads 4 tran ${VIEW} Gt C0 "Ktt,Kff,Kfs" "Tl,Th" "Vl,Vh"
cicsim run --name ${VIEW}_corners_ss --threads 4 tran ${VIEW} Gt C6 Kss "Tl,Th" "Vl,Vh"
cicsim run --name ${VIEW}_corners_sf --threads 4 tran ${VIEW} Gt C1 Ksf "Tl,Th" "Vl,Vh"
