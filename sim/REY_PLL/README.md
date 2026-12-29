
The loop from power up: `tran.spi` raises PWRUP_1V8 at 200 ns with an
8 MHz reference running, and over the last 2 us of 40 us it measures the
frequency of CK (200 periods), the frequency of CK_FB (8 periods) and the
ripple on VCTRL. Each process corner runs at one trim code, as a die would
after trimming: tt 0, ss 6, ff 0, sf 1 and fs 0.

**The extracted results are from the previous layout, `64c6717`.** The new
one, of 2026-12-29, has not been simulated.

```bash
cd sim/REY_PLL
cicsim run --name Lay_typical tran Lay Gt C0 Ktt Tt Vt   # extracted, typical
./corners.sh Lay                                         # extracted, 20 corners
```

The extracted netlist is `work/lpe/REY_PLL_lpe.spi` (`make lpe
CELL=REY_PLL` in `work/`), capacitance only. `make typical VIEW=Lay`
extracts first and then runs the typical corner.

**Extracted layout, N = 16.** All 21 runs lock: CK is 127.99 to
128.01 MHz, VCTRL settles between 0.57 and 1.52 V and its ripple is 15 to
27 mV peak to peak. The limits are 127.5 to 128.5 MHz for CK, 7.97 to
8.03 MHz for CK_FB and 30 mV of ripple. "Lock" is the time after which CK
stays within 0.5 % of 128 MHz.

| Process | Code | T, C | VDD, V | CK, MHz | CK_FB, MHz | VCTRL, V | Ripple, mV | Lock, us |
|:-------:|:----:|-----:|-------:|--------:|-----------:|---------:|-----------:|---------:|
| tt | 0 | 27 | 1.8 | 128.00 | 8.000 | 1.036 | 20.2 | 17.1 |
| tt | 0 | -40 | 1.7 | 128.00 | 8.000 | 0.690 | 25.4 | 19.9 |
| tt | 0 | -40 | 1.9 | 128.01 | 8.000 | 0.998 | 22.2 | 17.3 |
| tt | 0 | 125 | 1.7 | 128.00 | 8.000 | 1.120 | 17.1 | 14.3 |
| tt | 0 | 125 | 1.9 | 128.00 | 8.000 | 1.323 | 17.9 | 13.6 |
| ss | 6 | -40 | 1.7 | 128.00 | 8.000 | 0.568 | 14.8 | 20.2 |
| ss | 6 | -40 | 1.9 | 128.00 | 8.000 | 0.885 | 19.9 | 16.9 |
| ss | 6 | 125 | 1.7 | 128.00 | 8.000 | 1.019 | 16.3 | 13.7 |
| ss | 6 | 125 | 1.9 | 128.00 | 8.000 | 1.330 | 17.8 | 11.4 |
| ff | 0 | -40 | 1.7 | 128.00 | 8.000 | 0.933 | 20.8 | 10.3 |
| ff | 0 | -40 | 1.9 | 127.99 | 7.999 | 1.235 | 19.4 | 10.6 |
| ff | 0 | 125 | 1.7 | 128.00 | 8.000 | 1.343 | 17.5 | 7.2 |
| ff | 0 | 125 | 1.9 | 128.00 | 8.000 | 1.519 | 19.4 | 6.8 |
| sf | 1 | -40 | 1.7 | 128.00 | 8.000 | 0.568 | 22.2 | 31.4 |
| sf | 1 | -40 | 1.9 | 127.99 | 7.999 | 0.893 | 19.4 | 28.5 |
| sf | 1 | 125 | 1.7 | 128.00 | 8.000 | 1.065 | 15.4 | 21.2 |
| sf | 1 | 125 | 1.9 | 128.00 | 8.000 | 1.310 | 15.5 | 19.9 |
| fs | 0 | -40 | 1.7 | 128.00 | 8.000 | 0.800 | 26.9 | 13.5 |
| fs | 0 | -40 | 1.9 | 128.00 | 8.000 | 1.094 | 25.9 | 11.9 |
| fs | 0 | 125 | 1.7 | 128.00 | 8.000 | 1.124 | 23.0 | 10.7 |
| fs | 0 | 125 | 1.9 | 128.00 | 8.000 | 1.306 | 22.1 | 10.1 |

These runs loaded each CKO pin with 30 fF. `tran.spi` does not.

**The ripple** has two parts. One is at the oscillator's own rate and there
all the time, about 16 mV at fs, -40 C, 1.9 V: the ring couples to VCTRL.
The other is the pump, once per reference cycle. The first N = 16 pump had its switches at VCTRL and gave 31 mV at fs,
-40 C, 1.9 V, over the limit. With the switches at the rails it is 26 mV.

**Accuracy.** The runs use gear integration with a 40 ps step. The two worst
corners were repeated with trapezoidal and 20 ps: fs, -40 C, 1.7 V gives
24.9 mV (26.9 with gear) and fs, -40 C, 1.9 V gives 23.7 mV (25.9). With the
earlier pump the difference went the other way, 32.6 against 30.8 mV. Read
the ripple as good to about 10 %.

VCTRL is closest to a supply at ff, 125 C, 1.9 V (0.38 V under VDD_1V8) and
at ss and sf, -40 C, 1.7 V (0.57 V).

Not covered by these runs:

- The runs show lock, they do not measure the phase margin. It is
  calculated, see "The loop at N = 16" in the [README](../../README.md).
- The extraction has no wire resistance.
- No Monte Carlo on the loop. The pump alone, 200 dc samples in typical:
  UP is 13 % stronger than DN on average, with a sigma of 16 %.
- The schematic view cannot lock at N = 16: without the wiring the
  oscillator's slowest is 274 MHz.
