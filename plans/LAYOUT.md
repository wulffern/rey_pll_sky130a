# REY_PLL layout

## Target: one Tiny Tapeout tile

A 1x1 tile is 161 x 111.52 um (17 950 um2), see
`design/REY_PLL_SKY130A/tt_block_1x1_pg.def` (from lelo_temp_sky130a). We
follow lelo_temp's recipe:

- the core, REY_PLL, is laid out to fit the tile, 130.2 x 95.7 um, with
  its own supply rings and every tile pin on a met4 riser at its top edge
- the wrapper `tt_um_rey_pll_wulffern` is GENERATED, layout and schematic,
  by [py/gen_tt_um.py](../py/gen_tt_um.py) from the DEF and the core's
  ports. Never edit it by hand:

      python3 py/gen_tt_um.py design/REY_PLL_SKY130A

  It adds the two west met4 power rails (VDPWR x 0 to 2.0 um, VGND 2.4 to
  4.4 um, full height) and joins them to the core's rings, the signal
  routes to the met4 port pads on the top edge, an antenna diode on every
  input, and a tie-low through res_generic_m4 on every pad the PLL does
  not drive
- `make deliver` / `make precheck` (tech/make/core.make) copy gds, lef,
  spice and reports into the `tapeout/` submodule. The submodule does not
  exist yet

lelo_temp ships as `tiles: "1x1"` with `analog_pins: 0`; check that the
current shuttle still accepts that for an analog project.

## Floorplan

The layout is not divided quite as the schematic is. `dissolve` in
`REY_PLL.py` opens the oscillator, to place its three blocks one by one, and
the phase detector and the control logic, which are one block of the layout.
The group names of the instances say where the cells go: the group of
`xdiva3` is `xdiva`. A group is a column, from the bottom in the order of
the numbers, and a block of the layout is one or more groups. So a cell is
moved by giving it a new name in the schematic. LVS compares the layout with
the schematic as it is.

Every cell has a cicpy sidecar, and no sidecar holds a coordinate.

![](../media/rey_pll_layout.png)

```
tt_um_rey_pll_wulffern   161 x 111.52     rails west, pads on the top edge
  REY_PLL                130.2 x 95.7     4.4 um from the west edge
    ROSC_BIAS       | DIVN  | PFDC |
    ----------------|       |      | LPF
    ROSC_MIR | RING |--------------|
             |      | CP           |
```

| Cell              | Size (um)     | Instance groups  | Content                              |
|:------------------|:--------------|:-----------------|:-------------------------------------|
| REY_PLL           | 130.2 x 95.7  |                  | two rings round the whole, VDD_1V8 on met1 and VSS on met2 over it |
| REY_PLL_ROSC_MIR  | 41.0 x 54.7   | `xma` to `xme`   | every pmos mirror of the oscillator, and the devices on VCTRL |
| REY_PLL_ROSC_BIAS | 57.0 x 31.6   |                  | the trim ladder and the nmos of the bias |
| REY_PLL_RING      | 9.0 x 19.5    | `xring`          | the output buffer and seven REY_PLL_RINV |
| REY_PLL_CP        | 27.1 x 32.0   | `xk`, `xn`, `xp` | the pump, a column each for the parking devices, nmos and pmos |
| REY_PLL_DIVN      | 17.0 x 51.5   | `xdiva`, `xdivb` | the divider                          |
| REY_PLL_PFDC      | 17.0 x 39.5   | `xpfda`, `xpfdb` | the phase detector and the control logic |
| REY_PLL_LPF       | 34.0 x 86.8   | `xlpfa`, `xlpfb` | seven REYPLL_RCU and a REYPLL_RCUS, 2 x 4 |

The blocks are placed in pairs of about the same height, not in rows: the
bias over its mirrors, the logic over the pump. The filter fills the right
side. The two logic blocks share a guard ring. The core is 12 500 um2, 69 %
of the tile. The seven blocks fill 77 % of the core, and the filter is the
largest of them, 2 950 um2.

What decides the shape of the blocks:

- **The ring** is one column of inverters, folded in the order 6 0 5 1 4 2 3,
  so that no node goes further than two cells. A node carries 2 to 4 fF of
  wiring. The wiring sets the speed, so the ring stands alone, away from the
  devices that feed it. The wire of its supply, VS, is long, and that does no
  harm
- **The mirrors** are one array of 32 equal units, with dummies at the ends
  of the columns. The four groups of units have the same centre in both
  directions
- **Supplies** are on metal. Locali has 12.8 ohm per square, and metal 0.13.
  The guard rings bring the current to the sources, and in the mirrors, the
  ring and the logic they have met1 over them. In the mirrors that takes the
  drop from the block's edge to the sources from 25 mV to 1.5 mV, at 5 uA in
  each unit (calculated from the layout). The four groups then see the same
  supply within 0.1 mV

Choices in the schematic that the layout made:

- the trim resistor is REYATR_RES_36C2F0 units (15.3 kOhm), not RPPO2/RPPO4:
  the composite RPPO cells lost their bulk pin when cicpy split the cell
  into columns
- the first inverter of the output buffer is small, since it loads the ring

Checks: every cell is clean in magic DRC, KLayout DRC and LVS ("Circuits match
uniquely"), and the core and the wrapper in the antenna check.

## Pins

| TT pin       | Signal    | At lock (512 MHz)                                     |
|:-------------|:----------|:------------------------------------------------------|
| clk          | CK_REF    | 8 MHz reference                                       |
| ui_in[0]     | PWRUP_1V8 | powers the loop up, starts the kick pulse             |
| ui_in[3:1]   | TRIM[2:0] | oscillator bias trim, set per die                     |
| ui_in[4]     | OLH       | open loop, VCTRL to VDD_1V8: the oscillator's slowest |
| ui_in[5]     | OLL       | open loop, VCTRL to VSS: the oscillator's fastest     |
| uo_out[0]    | CK/2      | 256 MHz, above the pads' 33 MHz rating                |
| uo_out[1]    | CK/4      | 128 MHz, above the pads' 33 MHz rating                |
| uo_out[2]    | CK/8      | 64 MHz, above the pads' 33 MHz rating                 |
| uo_out[3]    | CK/16     | 32 MHz                                                |
| uo_out[4]    | CK/32     | 16 MHz                                                |
| uo_out[5]    | CK/64     | 8 MHz, the PLL feedback clock, compare with CK_REF    |
| uo_out[7:6]  |           | tied low                                              |
| uio_out[7:0] |           | tied low                                              |
| uio_oe[7:0]  |           | tied low (the uio pins are inputs)                    |
| ui_in[7:6], uio_in[7:0], ena, rst_n | | not connected                          |

DIVN is a ripple chain of six flops. The PLL feedback is taken after the
last (/64), and CK and every stage have a buffer to a pin of the core, so
the pin load does not slow the chain. CK itself has no pad. Tiny Tapeout
rates the sky130 output pads for 33 MHz, so CK/16 and slower are safe, and
the faster ones may not be usable at the pin.

With the PLL open (OLH or OLL) the taps also measure the free running
oscillator over TRIM, which is the per-die trim procedure: pick the code
whose CK/64 range, between OLH and OLL, has 8 MHz nearest its middle.

## The loop filter's unit cell

The capacitors are MiM, not MOS: MiM is linear, so C1 does not depend on
where VCTRL sits. The MiM is between met3 and met4, and the resistor uses
neither, so the capacitor stands on top of the resistor. The filter costs
the larger of the two areas, not the sum.

`cic/lpf.json`, compiled with `cd work && make cic` (cicpy compile against
rey_atr's resistor patterns, prefix REYPLL_):

- REYPLL_MIMU16: a 13 x 17.8 um MiM (473 fF, simulated tt) on a 16 x 20.8 um
  cell, plates 0.4 um and MiM 1.5 um from the edge
- REYPLL_RCU: a `Layout::LayoutRotateCell`, which places every instance at
  the origin, holding one REYPLL_HRPPO8 (4 x 15.3 kOhm) and one MIMU16 on
  top. Ports P0..P3/N0..N3/BR on M1, A (bottom plate) on M4, B (top) on M5
- REYPLL_RCUS: the same with the top plate split, 289 fF on B and 152 fF on C

They are DRC clean and match in LVS. The cell gives 1.4 fF/um2 of footprint,
against 0.8 for REYATR_CAPX1, and the resistor comes for free underneath.

The bottom plate (met3, the one with the parasitic to the substrate) is on
VDD_1V8, and the top plate on VCTRL or VLPFZ, so that parasitic does not
couple VCTRL to VSS.
