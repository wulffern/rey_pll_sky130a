#!/bin/sh
# Lock over process, temperature and supply, each process at the trim code
# that puts 512 MHz inside the range of VCTRL at every temperature and
# supply (extracted oscillator, sim/REY_PLL_ROSC/README.md): tt 3, ss 7,
# ff 0, sf 6, fs 1.
#   ./corners.sh Lay    extracted (work/lpe/REY_PLL_lpe.spi must exist)
#   ./corners.sh        schematic
VIEW=${1:-Sch}
for c in "C3 Ktt" "C7 Kss" "C0 Kff" "C6 Ksf" "C1 Kfs"; do
  set -- $c
  cicsim run --name ${VIEW}_corners_$2 --threads 4 tran ${VIEW} Gt $1 $2 "Tl,Th" "Vl,Vh"
done
