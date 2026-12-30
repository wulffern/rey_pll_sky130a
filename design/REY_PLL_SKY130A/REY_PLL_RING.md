
The ring, seven inverters on the supply VS, and the output buffer on
VDD_1V8. The inverters stand in one column, folded in the order 6 0 5 1 4 2 3,
so that no node of the ring goes further than two cells and stage 6 is beside
the buffer it drives. A node carries 2 to 4 fF of wiring. All seven share
one VS: with a supply node for each, the stage with the buffer would sag and
slow the ring down.
