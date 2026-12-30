
all: typical

TB=tran
VIEW=Sch
#VIEW=Lay
CELL=REY_PLL
LIB =REY_PLL_SKY130A
OPT=

include ../../tech/make/sim.make

test:
	${MAKE} typical OPT="Debug"

#- one trim code per process, see corners.sh; typical is code 3
typical: netlist
	cicsim run --name ${VIEW}_typical ${TB} ${OPT} ${VIEW} Gt C3 Ktt Tt Vt

corners: netlist
	./corners.sh ${VIEW}
