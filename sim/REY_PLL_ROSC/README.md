
The oscillator alone. `tran.spi` steps through the eight trim codes with
VCTRL at 0, 0.6, 1.2 and 1.8 V (relative to VDD_1V8) and measures the
frequency over 10 periods, 100 ns into each step. `trim.py` prints the
range per trim code and the codes whose range holds a target frequency.

```bash
cd sim/REY_PLL_ROSC
make netlist
cicsim run --name Lay_etc --threads 8 tran Lay Gt "Ktt,Kss,Kff,Ksf,Kfs" "Tl,Tt,Th" "Vl,Vt,Vh"
python3 trim.py 512 output_tran/tran_LayGt*.log
```

The layout has no cell for the whole oscillator. The extracted view is
`rosc_lay.spi`, which puts the extracted REY_PLL_ROSC_BIAS, REY_PLL_ROSC_MIR
and REY_PLL_RING together. Extract those three first, with `make lpe
CELL=<cell>` in `work/`.

**Trim codes, extracted, 512 MHz.** Swept with VCTRL at 20 and 70 % of the
supply, for five processes, -40 and 125 C and 1.7 and 1.9 V (December 2026).
A code works for a process if 512 MHz is between the two in all four of its
corners. Each column is the narrowest range over those four:

| Trim code | tt, MHz    | ss, MHz    | ff, MHz    | sf, MHz    | fs, MHz    |
|:---------:|:----------:|:----------:|:----------:|:----------:|:----------:|
| 0 | 351 to 492 | 261 to 364 | **478 to 662** | 262 to 385 | **448 to 596** |
| 1 | **372 to 515** | 277 to 381 | **505 to 693** | 280 to 405 | **472 to 621** |
| 2 | **399 to 543** | 298 to 401 | 538 to 732 | 303 to 429 | **501 to 652** |
| 3 | **428 to 574** | 322 to 422 | 576 to 773 | 328 to 456 | 533 to 682 |
| 4 | **469 to 614** | 355 to 450 | 627 to 826 | 364 to 490 | 578 to 723 |
| 5 | 514 to 656 | 391 to 478 | 683 to 884 | **404 to 527** | 625 to 762 |
| 6 | 575 to 706 | 440 to 510 | 759 to 955 | **459 to 570** | 687 to 811 |
| 7 | 652 to 762 | **500 to 544** | 854 to 1039 | 530 to 616 | 760 to 861 |

A code that works is in bold.

**At 512 MHz, at the code in use.** VCTRL in ten steps from 8 to 78 % of the
supply:

| Process | Code | T, C | VDD, V | VCTRL, V | Kvco, MHz/V | Supply current, uA |
|:-------:|:----:|-----:|-------:|---------:|------------:|-------------------:|
| tt | 3 | 27 | 1.8 | 0.82 | 293 | 103 |
| tt | 3 | -40 | 1.7 | 0.58 | 292 | 99 |
| tt | 3 | -40 | 1.9 | 0.85 | 370 | 107 |
| tt | 3 | 125 | 1.7 | 0.80 | 258 | 102 |
| tt | 3 | 125 | 1.9 | 1.05 | 293 | 120 |
| ss | 7 | -40 | 1.7 | 0.55 | 197 | 111 |
| ss | 7 | -40 | 1.9 | 1.00 | 388 | 128 |
| ss | 7 | 125 | 1.7 | 0.91 | 198 | 114 |
| ss | 7 | 125 | 1.9 | 1.27 | 251 | 129 |
| ff | 0 | -40 | 1.7 | 0.75 | 395 | 91 |
| ff | 0 | -40 | 1.9 | 0.98 | 407 | 102 |
| ff | 0 | 125 | 1.7 | 0.99 | 299 | 106 |
| ff | 0 | 125 | 1.9 | 1.22 | 316 | 137 |
| sf | 6 | -40 | 1.7 | 0.59 | 293 | 112 |
| sf | 6 | -40 | 1.9 | 0.90 | 422 | 121 |
| sf | 6 | 125 | 1.7 | 0.89 | 285 | 111 |
| sf | 6 | 125 | 1.9 | 1.14 | 338 | 125 |
| fs | 1 | -40 | 1.7 | 0.71 | 337 | 92 |
| fs | 1 | -40 | 1.9 | 0.98 | 368 | 103 |
| fs | 1 | 125 | 1.7 | 0.91 | 223 | 105 |
| fs | 1 | 125 | 1.9 | 1.18 | 284 | 133 |

Kvco is the slope between the two steps around 512 MHz. The supply current is
that of the bias, the ring and its output buffer.

**Start-up.** `startup.spi` starts the bias from a 10 us and a 100 ns
supply ramp at codes 0 and 7. On the extracted oscillator, tt and ss at
-40 C and 1.7 V, the ring runs in all eight cases, and the start-up circuit
is off afterwards (XST at most 0.2 mV). The other corners have not been run.
