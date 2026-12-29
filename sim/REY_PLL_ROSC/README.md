
The oscillator alone. `tran.spi` steps through the eight trim codes with
VCTRL at 0, 0.6, 1.2 and 1.8 V (relative to VDD_1V8) and measures the
frequency over 10 periods, 100 ns into each step. `trim.py` prints the
range per trim code and the codes whose range holds a target frequency.

**The extracted results are from the previous layout, `64c6717`.** The new
one, of 2026-12-29, has not been simulated. It has no REY_PLL_ROSC to
extract: the ring, the bias and the output buffer are three blocks of
REY_PLL. The extracted REY_PLL gives the oscillator's range with OLH and
OLL.

```bash
cd sim/REY_PLL_ROSC
make netlist
cicsim run --name Sch_etc --threads 8 tran Sch Gt "Ktt,Kss,Kff,Ksf,Kfs" "Tl,Tt,Th" "Vl,Vt,Vh"
python3 trim.py 512 output_tran/tran_SchGt*.log
```

**Schematic against extracted.** CK at VCTRL = 0, the oscillator's
fastest, typical corner:

| Trim code | Schematic, MHz | Extracted, MHz |
|:---------:|:--------------:|:--------------:|
| 0         | 509            | 211            |
| 1         | 545            | 226            |
| 2         | 589            | 245            |
| 3         | 638            | 265            |
| 4         | 704            | 291            |
| 5         | 775            | 318            |
| 6         | 862            | 346            |
| 7         | 953            | 371            |

The extraction (capacitance only) puts about 10 fF of wiring on each ring
node, more than the devices' own load. In the slow corners at -40 C and
1.7 V the extracted oscillator's fastest is 146 to 189 MHz (ss) and 169 to
241 MHz (sf) over the trim codes. That is why the PLL locks at 128 MHz and
not at 512 MHz.

**Trim codes, schematic, 512 MHz.** The 45 corners (five processes, -40,
27 and 125 C, 1.7, 1.8 and 1.9 V) were swept on the schematic for the
original 512 MHz target. For every process there is a trim code that
reaches 512 MHz inside the VCTRL range at every temperature and supply:

| Process | Codes that work over all T and V |
|:-------:|:--------------------------------:|
| Ktt     | 1..6                             |
| Kss     | 4..7                             |
| Kff     | 0..1                             |
| Ksf     | 3..5                             |
| Kfs     | 0..7                             |

**Trim codes, extracted, 128 MHz.** The same 45 corners on the extracted
oscillator, all eight codes, VCTRL from 0 to VDD_1V8 in nine steps
(December 2026):

| Process | Codes that work over all T and V | Used | VCTRL room to VSS / VDD, V | Kvco at 128 MHz, MHz/V |
|:-------:|:--------------------------------:|:----:|:--------------------------:|:----------------------:|
| Ktt     | 0..5                             | 0    | 0.68 / 0.57                | 238 to 365 |
| Kss     | 0..7                             | 6    | 0.56 / 0.57                | 183 to 280 |
| Kff     | 0..3                             | 0    | 0.93 / 0.36                | 190 to 386 |
| Ksf     | 0..4                             | 1    | 0.56 / 0.59                | 213 to 363 |
| Kfs     | 0..7                             | 0    | 0.80 / 0.58                | 256 to 360 |

The code used is the one that leaves VCTRL the most room. The codes that fail
are too fast, at high temperature and supply first: 128 MHz would need VCTRL
above VDD_1V8. Kvco is the slope over 80 mV around 128 MHz, its range is over temperature and
supply. `tran.spi` as it stands does not repeat this sweep: it steps VCTRL
in 0.6 V and cannot measure below 100 MHz.

**Start-up.** `startup.spi` starts the bias from a 10 us and a 100 ns
supply ramp at codes 0 and 7 in the five extreme corners, on the
schematic. The start-up circuit turns off in every corner (XST at most
20 mV). `iext.spi` runs the ring from an ideal bias current
(REY_PLL_ROSC_IEXT).
