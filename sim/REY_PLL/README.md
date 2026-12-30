
The loop from power up: `tran.spi` raises PWRUP_1V8 at 200 ns with an
8 MHz reference running, and over the last 2 us of 20 us it measures the
frequency of CK (800 periods), the frequency of CK_FB (8 periods) and the
ripple on VCTRL. Each process corner runs at one trim code, as a die would
after trimming: tt 3, ss 7, ff 0, sf 6 and fs 1.

```bash
cd sim/REY_PLL
cicsim run --name Lay_typical tran Lay Gt C3 Ktt Tt Vt   # extracted, typical
./corners.sh Lay                                         # extracted, 20 corners
```

The extracted netlist is `work/lpe/REY_PLL_lpe.spi` (`make lpe
CELL=REY_PLL` in `work/`), capacitance only. `make typical VIEW=Lay`
extracts first and then runs the typical corner. A run takes about half an
hour.

The extracted PLL locks in all 21 corners, each process at its trim code. It
is within 0.5 % of 512 MHz from 4.2 to 7.3 us after power up. VCTRL settles
between 0.55 and 1.27 V, with 3.6 to 5.2 mV of ripple. "Lock" in the table is the
time from power up until the frequency of CK, averaged over 64 periods, stays
within 0.5 % of 512 MHz. Four of the rows are from 40 us runs, measured
over their last 2 us: tt at 27 C, ss at -40 C (both supplies) and fs at
125 C, 1.9 V.

| Process | Code | T, C | VDD, V | CK, MHz | CK_FB, MHz | VCTRL, V | Ripple, mV | Lock, us |
|:-------:|:----:|-----:|-------:|--------:|-----------:|---------:|-----------:|---------:|
| tt | 3 | 27 | 1.8 | 512.00 | 8.000 | 0.824 | 4.3 | 6.1 |
| tt | 3 | -40 | 1.7 | 512.00 | 8.000 | 0.582 | 4.5 | 6.3 |
| tt | 3 | -40 | 1.9 | 512.00 | 8.000 | 0.854 | 4.4 | 6.0 |
| tt | 3 | 125 | 1.7 | 512.00 | 8.000 | 0.806 | 4.6 | 6.1 |
| tt | 3 | 125 | 1.9 | 512.00 | 8.000 | 1.053 | 5.0 | 5.1 |
| ss | 7 | -40 | 1.7 | 512.00 | 8.000 | 0.553 | 4.6 | 7.3 |
| ss | 7 | -40 | 1.9 | 512.00 | 8.000 | 0.997 | 4.2 | 5.2 |
| ss | 7 | 125 | 1.7 | 512.00 | 8.000 | 0.911 | 4.4 | 4.8 |
| ss | 7 | 125 | 1.9 | 512.00 | 8.000 | 1.268 | 4.4 | 5.0 |
| ff | 0 | -40 | 1.7 | 512.00 | 8.000 | 0.748 | 4.2 | 4.9 |
| ff | 0 | -40 | 1.9 | 512.00 | 8.000 | 0.980 | 4.3 | 4.4 |
| ff | 0 | 125 | 1.7 | 512.00 | 8.000 | 0.991 | 4.2 | 4.6 |
| ff | 0 | 125 | 1.9 | 512.00 | 8.000 | 1.218 | 4.3 | 4.2 |
| sf | 6 | -40 | 1.7 | 512.00 | 8.000 | 0.593 | 3.6 | 6.6 |
| sf | 6 | -40 | 1.9 | 512.00 | 8.000 | 0.893 | 4.0 | 6.4 |
| sf | 6 | 125 | 1.7 | 512.00 | 8.000 | 0.889 | 3.9 | 5.1 |
| sf | 6 | 125 | 1.9 | 512.00 | 8.000 | 1.137 | 4.1 | 5.1 |
| fs | 1 | -40 | 1.7 | 512.00 | 8.000 | 0.707 | 4.7 | 5.4 |
| fs | 1 | -40 | 1.9 | 512.00 | 8.000 | 0.976 | 5.2 | 5.0 |
| fs | 1 | 125 | 1.7 | 512.00 | 8.000 | 0.913 | 4.3 | 4.9 |
| fs | 1 | 125 | 1.9 | 512.00 | 8.000 | 1.181 | 3.8 | 4.4 |

Not covered by these runs:

- The runs show lock, they do not measure the phase margin. It is
  calculated, see "The loop" in the [README](../../README.md).
- The extraction has no wire resistance.
- No Monte Carlo on the loop.
- Jitter. The step is 20 ps, and there is no noise in the simulation.
