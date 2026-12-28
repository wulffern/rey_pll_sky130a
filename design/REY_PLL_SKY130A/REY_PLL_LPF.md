
Loop filter, referenced to VDD_1V8 like the oscillator's control device.
Eight unit cells: their 32 resistors in series are R (490 kOhm) from VCTRL
to VLPFZ. The capacitors of seven REYPLL_RCU and most of the eighth are C1
(3.6 pF) on VLPFZ. The eighth, a REYPLL_RCUS, has its top plate split, and
the smaller part, 152 fF, is on VCTRL. With the oscillator's gates, the
resistor and the wiring, C2 is about twice that.
