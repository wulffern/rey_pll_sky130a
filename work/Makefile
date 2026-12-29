
#- Core makefile provides the following commands:
# -----------------------------------------------------------
# gds: generate gds/<CELL>.gds
# cdl: generate cdl/<CELL>.cdl
# xsch: generate xsch/<CELL>.spice
# lvs: Check cdl/<CELL>.cdl versus ../design/<LIB>/<CELL>.mag
# lpe: Extract parasitics lpe/<CELL>.spi
# drc: Run design rule checks on ../design/<LIB>/<CELL>.mag
# -----------------------------------------------------------

PREFIX=
LIB=REY_PLL_SKY130A
CELL=REY_PLL

#- Provide cells you want to check for the lvsall drcall commands
CELLS = REY_PLL

include ../tech/make/core.make

#- `make lpe` ends with an LVS of the flat extracted netlist against the
#- hierarchical schematic. With the PDK's netgen setup netgen segfaults
#- there, on the series merging of the oscillator bias ladder's poly
#- resistors. netgen_lpe_setup.tcl is the PDK setup with series merging
#- of res_high_po switched off. For `lpe` only: `lvs` keeps the PDK setup.
lpe: NETGENSETUP = netgen_lpe_setup.tcl

#- The whole layout, in the order the cells need each other. `make mag`
#- makes a cell from its schematic and its sidecar. REY_PLL's sidecar also
#- makes REY_PLL_RING, REY_PLL_DIVB and REY_PLL_PFDC, which are blocks of
#- the layout only.
BLOCKS = REY_PLL_ROSC_STAGE REY_PLL_ROSC_BIAS REY_PLL_CP REY_PLL_LPF REY_PLL
layout: cic
	for c in ${BLOCKS}; do ${MAKE} mag CELL=$$c || exit 1; done

#- The unit cells of the loop filter: cic/lpf.json, against rey_atr's
#- resistor patterns, prefixed REYPLL_. Writes design/REY_PLL_SKY130A.cic
#- and the .mag/.sch/.sym views.
CIC_EXCLUDE = (RPPO2|RPPO4|RES2|RES4|11CWALL|RESABUT[RM]|HRPPO2|HRPPO12|36CTAPBOTS|36CTAPTOPS)$$
cic:
	cd ../design && cicpy compile --I ../cic --I ../../rey_atr_sky130a/cic --prefix REYPLL_ --exclude "${CIC_EXCLUDE}" --spice --magic --xschem ../cic/ip.json ../cic/sky130.tech ${LIB}
