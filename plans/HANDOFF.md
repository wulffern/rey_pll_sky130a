# REY_PLL handoff (2026-12-29)

## Where it stands

**The layout is new since 2026-12-29 and has not been simulated.** It uses
the 8 um rey_tr cells, which have their supply in the guard rings, and the
core went from 156.96 x 106.92 to 133.3 x 95.1 um. It is DRC, LVS and
antenna clean, and `make lpe` runs. Every extracted number in this file, in
`README.md` and in `sim/` is from the previous layout, `64c6717`.

The PLL fits one Tiny Tapeout tile, and the core and the wrapper check
clean. **The loop is closed at 128 MHz (N = 16), not 512**: the extracted
oscillator runs at less than half its schematic frequency, see "Why
128 MHz" below, so the feedback moved to CK/16 with the oscillator
untouched (the user's choice, 2026-11-11).

The loop is retuned for N = 16 (December 2026). By calculation the phase
margin is 58 degrees typical and 53 in the worst of 45 corners, and the
crossover 176 to 550 kHz.
The extracted core locks in typical and in all 20 corners at trim codes
tt 0, ss 6, ff 0, sf 1, fs 0: CK 127.99 to 128.01 MHz, VCTRL 0.57 to 1.52 V,
ripple 15 to 27 mV against a limit of 30, lock after 7 to 31 us. Tables
in `README.md` and `sim/REY_PLL/README.md`.

What changed for N = 16:

- **Pump**: three LVT_PCH_2C5F0 in series per mirror device, a fifth of the
  old current. The switches moved from VCTRL to the rails: at VCTRL, the
  mirrors' nodes drifted to the rails while off, and that charge gave
  31 mV of ripple at fs, -40 C, 1.9 V.
- **Filter**: C2 went from a whole unit cell (473 fF) to 152 fF, by
  splitting the MiM of the first cell (REYPLL_RCUS). VCTRL carries 334 fF
  in all. With C2 = 473 fF no pump current reaches 40 degrees in every
  corner with room to spare; with no MiM at all the ripple was too high.
- **Divider and pins** (the user's choice, 2026-12-27): CK to CK/16 on
  uo_out[4:0] instead of CK/8 to CK/64 on uo_out[3:0], four flops, not
  six. Tiny Tapeout rates the output pads for 33 MHz, so CK and CK/2 may
  not be usable at the pin.

Worth knowing:

- About 16 mV of the ripple in the fs corner is the ring coupling to VCTRL
  (measured with the earlier pump). More work on the pump will not remove
  it.
- UP is stronger than DN: 12 % typical, up to 22 % (ff, 125 C, 1.9 V).
- A line in `~/.spiceinit`, `optran 0 0 0 100p 2n 0`, gives wrong dc
  operating points. Use `ngspice -n` for `.op` and `.dc`.

| Cell                   | Size (um)       | DRC | KLayout DRC | LVS   | Antenna  |
|:-----------------------|:----------------|:----|:------------|:------|:---------|
| tt_um_rey_pll_wulffern | 161 x 111.52    | OK  | OK          | match | 0 errors |
| REY_PLL (core)         | 133.3 x 95.1    | OK  | OK          | match |          |
| REY_PLL_RING           | 57.0 x 43.5     | OK  |             | match |          |
| REY_PLL_ROSC_STAGE     | 9.0 x 40.5      | OK  |             | match |          |
| REY_PLL_ROSC_BIAS      | 75.1 x 36.8     | OK  |             | match |          |
| REY_PLL_CP             | 17.0 x 46.6     | OK  |             | match |          |
| REY_PLL_DIVB           | 17.0 x 39.5     | OK  |             | match |          |
| REY_PLL_PFDC           | 17.0 x 39.5     | OK  |             | match |          |
| REY_PLL_LPF            | 34.0 x 86.9     | OK  |             | match |          |

DRC is magic. KLayout DRC was run on the core and the wrapper, which hold
every block.

The N = 16 work is `d28c42d` to `e6d7625`. Earlier commits:

- `e02d2d0` REY_PLL_PFD as two mirrored columns
- `79468c7` Top re-floorplanned to fit one Tiny Tapeout tile
- `17a33aa` Tiny Tapeout wrapper tt_um_rey_pll_wulffern, generated
- `73553c6` Wrap-up: docs as built, testbenches for both views, extracted
  core does not lock
- `de712a4` Lock at 128 MHz: feedback from CK/16, layout clean again
- `7756f46` Docs: every design schematic on the page, redrawn; all 21
  corners lock
- `790cf7c` `make lpe` runs through (local netgen setup), and the commit
  after it: the setup through `NETGENSETUP`
- tech_sky130A `f817410` lpe, lper: the netgen check reads NETGENSETUP,
  like lvs
- cicpy, branch `fix/route-pad-spacing`: `236cb50` Edge pins: narrowpin,
  and a jog on the pin's own layer, and `1f47dc6` Schematics: labels the
  right way up, a frame, room for port names

## How the size was met

This is the history of the previous layout. How the present one is put
together is in `LAYOUT.md`.

The first top was 209 x 155 um, against a tile of 161 x 111.52. The
decision (user, 2026-11-10) was "squeeze, taps last": stay on a 1x1 tile,
first make the changes that leave the circuit alone, measure, and drop
divider taps only if it is still short.

Without touching the circuit:

- the blocks of the top row lost their own rings. Their supply rails run
  along their tops and are strapped on M4 to the top's two M1 rings
- PFD as two mirrored columns with directed routes, 19.94 x 40.40
- one row over the oscillator, PFD | CTRL | CP | DIVN | LPF, 1.6 um
  between blocks, a 6 um channel between the rows

It was still short: with ten divider stages the row was 162.8 um against
about 151 inside the rings. So the divider went from ten flops and eight
taps to six flops and four taps (CK/8 to CK/64). This changed the circuit
and the pins. Since December it is four flops and five taps, CK to CK/16.

An earlier version of this file listed "ROSC_BIAS rebuilt to the stages'
height: 800 um2" among the savings. That saving did not exist, and it
was not needed.

## The wrapper

`py/gen_tt_um.py` writes `tt_um_rey_pll_wulffern.mag` and `.sch` from one
set of tables (PINS, ROUTES, TIED), the DEF and the core's ports.

- The core stands 4.4 um from the west edge, right beside the VGND rail.
  Its two rings lie on each other, VSS on locali and VDD_1V8 on met1. VGND
  runs into VSS all along the edge, on locali. VDPWR goes over to VDD_1V8
  on met2, in six places.
- Each route: the core's met4 riser, a met3 track in the band over the
  core, a met4 drop into the pad. The script finds the order of the tracks.
  Inputs get a `diode_pw2nd_05v5` at the pad.
- Pin choices made without asking, change them in ROUTES if wanted:
  OLH on ui_in[4], OLL on ui_in[5].
- uio_oe[7:0], uio_out[7:0] and uo_out[7:5] are tied to VGND, each through
  a 0.3 x 0.3 um res_generic_m4 (lelo_temp ties only uio_oe; an undriven
  output pad seemed worse than twelve more resistors).

## Why 128 MHz: the extracted oscillator is too slow

With the feedback at CK/64, as first built, typical corner (Ktt, 27 C,
1.8 V), trim code 3, `sim/REY_PLL`:

| View      | CK        | CK/64     | VCTRL   | Result |
|:----------|:----------|:----------|:--------|:-------|
| Schematic | 512.0 MHz | 8.000 MHz | 0.952 V | locks, ripple 8.5 mV |
| Extracted | 264.9 MHz | 4.139 MHz | 0 V     | no lock: the loop holds VCTRL at VSS, the oscillator's fastest |

The oscillator alone (`sim/REY_PLL_ROSC`, typical), CK at VCTRL = 0, its
fastest:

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

No code reaches 512 MHz. The bias is the same in both views (VBP 1.258 V,
VG 0.784 V at code 2), so it is the load on the ring nodes, not the
current. The C-only extraction puts about 10 fF of wiring on every ring
node (N6, which also drives the buffer, 12.8 fF):

- 7.4 fF is inside the stages (REY_PLL_ROSC_STAGE extracted alone: the
  input A 4.65 fF, the output Y 2.75 fF). 1.0 fF of each stage is A to
  Y, input to output of an inverter, so it counts about twice
- 2.7 fF is the routing between the stages in REY_PLL_ROSC

With the same current and 2.4 times slower, the devices' own load on a
ring node comes to about 7 fF, and the wiring more than doubles it. The
schematic simulations never had it: the oscillator was not simulated
extracted before the top was built.

The 7.4 fF inside a stage is not split further here, between the rey_atr
unit cells' own rails and the stage's routes. With the routing between
the stages gone altogether the ring would still be 2 times slow, so
shorter hops alone do not close it. In the slow corners at -40 C and
1.7 V the extracted oscillator's fastest is 146 to 189 MHz (Kss) and 169
to 241 MHz (Ksf) over the trim codes, so 256 MHz (N = 32) was out too.

What was done: the feedback is CK/16 and the PLL locks at 128 MHz, with
the oscillator and its layout as they were. To get back to 512 MHz the
stages need about 2.4 times their current at the same swing. The options,
none started:

1. More current per stage from the same devices: a smaller R, or fewer
   units in the VBP diode. No area. R alone is weak: code 7 has 2.4
   times less R than code 0 and is 1.76 times faster. The mirrors run at
   a higher overdrive either way, and the MPB mirror had 39 mV of
   headroom at Kfs, -40 C, 1.7 V. Needs the 45 corner oscillator sweep
   again.
2. Five stages, not seven: 1.4 times, and two stage columns of room.

Whatever the choice: extract and sweep the oscillator before the top is
rebuilt. The layout has no REY_PLL_ROSC any more: its parts are
REY_PLL_RING, REY_PLL_ROSC_BIAS and the buffer in REY_PLL_DIVB. So
`sim/REY_PLL_ROSC` has no extracted view until it gets a netlist of those
three. The extracted core gives the same frequencies with OLH and OLL.

The schematic corner results in `sim/REY_PLL/results` (not in git) are
from the N = 64 schematic. The schematic view cannot lock at N = 16: its
oscillator's slowest is 274 MHz.

## What else is left

1. **netgen crashes on the LVS check of `make lpe`: worked around, not
   fixed.** `make lpe` ends by comparing the flat extracted netlist with
   the hierarchical schematic. With the PDK's netgen setup netgen
   (1.5.305) dies there with a segmentation fault, and that is what
   failed the LVS workflow on GitHub: the action runs `make cdl lvs`,
   which matches, and then `make lpe`. The crash is a NULL pointer in
   `remove_group_tags` (`base/netgen.c`, called from
   `PropertySortAndCombine`): a closing series/parallel group tag without
   its opening one. It takes the fixed branch of the oscillator bias
   ladder to get there: flat it is ((r+r)||(r+r)) + r+r + r+r of
   `res_high_po`, in the schematic four two-segment resistor cells. Each
   netlist against itself is fine.
   The workaround: `work/netgen_lpe_setup.tcl` sources the PDK setup and
   turns series merging off for `res_high_po`, and `work/Makefile` has
   `lpe: NETGENSETUP = netgen_lpe_setup.tcl`. Every resistor segment is
   then matched one to one (456 devices on both sides, match unique);
   `make lvs` keeps the PDK setup. The shared `tech/make/core.make` reads
   `NETGENSETUP` in the `lpe` and `lper` checks since tech_sky130A
   `f817410` (it had the PDK path written out), and its troubleshooting
   guide has the recipe. The setup file is ignored by `*.tcl` and `work/`
   in `.gitignore`, it was added with `git add -f`.
   Left to do: report the crash to netgen. The function is unchanged in
   1.5.328, but that version has not been run here.
2. **Tapeout.** There is no `tapeout/` submodule, so `make deliver` and
   `make precheck` cannot run. lelo_temp_sky130a is the model (`info.yaml`,
   `tiles: "1x1"`, `analog_pins: 0`); check that the shuttle still accepts
   that for an analog project.
3. **CK and CK/2 at the pins.** 128 and 64 MHz are above the 33 MHz the
   output pads are rated for. An analog pin would be another way out, not
   looked into.
4. **Start-up testbench.** `sim/REY_PLL_ROSC/startup.spi` runs on
   schematic with the new probes (four cases, all oscillate). It has
   not been run on the extracted netlist. One thing seen and not
   followed up: at code 0 the ring period 13 us after the ramp is
   22.5 ns per 10 periods with the 10 us supply ramp and 28.7 ns with
   the 100 ns ramp, at the same VG (0.766 V). Code 7 agrees between
   the ramps (15.5 ns).
5. **Simulate the new layout.** `make lpe CELL=REY_PLL`, then
   `./corners.sh Lay` in `sim/REY_PLL`. The inner nets may have other names
   in the extracted netlist, see PROBE in `tran.spi`. The trim codes may
   move too.
6. **Old schematics.** `REY_PLL_CP_N_CP`, `REY_PLL_CP_P_CP`,
   `REY_PLL_ROSC_N_*`, `REY_PLL_ROSC_P_*`,
   `REY_PLL_ROSC_R_FIX` and `REY_PLL_ROSC_R_TRIM` are group schematics of
   earlier layouts. Nothing writes or reads them now. Left in place.

## Schematics and documentation

`info.yaml` lists the 14 schematics of the design under `doc`. The
documentation workflow (`.github/workflows/docs.yaml`, jnw-actions) draws
each one with xschem and puts `design/REY_PLL_SKY130A/<cell>.md` over it,
and puts `sim/REY_PLL/README.md` and `sim/REY_PLL_ROSC/README.md` on the
simulations page. `results/` is not in git, so the tables are written
into those READMEs by hand: update them when the simulations are rerun.

The schematics are drawings from the generators (`py/gen_pll.py`,
`py/gen_rosc.py`, `py/gen_tt_um.py`) and from cicpy. Do not edit them in
xschem. What makes them readable is in cicpy `eda/schgen.py`:

- a label's rotation: 0 text to the left, 2 to the right, 1 up, 3 down
- `sides` on `Sheet.inst` puts a pin's label beside the pin, not over the
  neighbouring cell (`LABELS` in `gen_pll.py`)
- `frame` draws a dashed box round everything on the sheet. xschem's plot
  without a display leaves text out of the area it fits to the page, and
  without the box the titles and notes are cut off
- `port_row` spaces the ports by the length of their names

To check that a change to a drawing is only that: netlist every `.sch`
before and after (`xschem -n -s -q --no_x`, LVS flavour) and compare. The
64 netlists were identical over the redraw.


## How to build

Generators, from the repository root:

    python3 py/gen_rosc.py design/REY_PLL_SKY130A     # the oscillator's schematic
    python3 py/gen_pll.py design/REY_PLL_SKY130A      # the other schematics, and cic/
    python3 py/gen_tt_um.py design/REY_PLL_SKY130A    # the wrapper

Then in `work/` (the wrapper's generator comes after `make layout`, since it
reads the core's ports):

    make layout               # every block and the top
    make drc CELL=REY_PLL
    make gds cdl lvs CELL=REY_PLL
    make kdrc CELL=REY_PLL
    make ant CELL=tt_um_rey_pll_wulffern

- Read LVS as the "Final result:" line of `work/lvs/<CELL>_lvs.log`. The
  16 "Netlists match uniquely with port errors" lines above it are the
  device cells and have always been there.
- xschem netlisting is intermittent. If LVS fails at readnet, or
  `cdl/<CELL>.spice` is missing, run `make cdl CELL=...` again.
- `make layout` is `make cic` (unit cells, logic and filter), `make mag` for
  each analog block, and `make top`, which places REY_PLL from
  `cic/REY_PLL_lay.spi`. Do not use `make mag CELL=REY_PLL`: it would take
  the hierarchy of the schematic.
- Needs cicpy `8816e36` or later. The rules are those of the shared
  `tech_sky130A`. `cic/sky130.tech` is only for `make cic`.
- To locate a magic DRC error, write a tcl script with `drc listall why`.
  The extraction is in `lvs/<CELL>.spi`.
- `make mag` rewrites the timestamp of every `.mag` it touches. Restore
  the files whose only change is the timestamp before committing.
- A repository hook blocks `git add -A` / `.` / `--all`. Name the paths
  instead, for example `git add -u design py cic`.

## Simulation

`sim/REY_PLL/tran.spi` is the lock testbench: 40 us, the frequency of CK
and CK_FB (CK/16) and the VCTRL ripple measured over the last 2 us. Specs
are in `tran.yaml` (127.5 to 128.5 MHz, 7.97 to 8.03 MHz, ripple under
30 mV).

    cd sim/REY_PLL
    cicsim run --name Lay_typical tran Lay Gt C0 Ktt Tt Vt   # extracted
    ./corners.sh Lay          # extracted, 20 corners, a few hours

Both need `work/lpe/REY_PLL_lpe.spi` from `make lpe CELL=REY_PLL` in
`work/`; `make typical VIEW=Lay` runs that first. The schematic view
(`make typical`, `./corners.sh`) cannot lock at N = 16.

The flat extracted netlist names an inner net after a block that has it
(`xblk_cp.VCTRL`, not `VCTRL`), so the testbenches (`sim/REY_PLL` and
`sim/REY_PLL_ROSC`) copy the inner nets they look at to top-level nodes
`P_<net>` with a unity VCVS per view, and measure those. If a rebuild
moves a name, the list is at PROBE in each `.spi`.

`trim.py` in `sim/REY_PLL_ROSC` reads the ring period (tpd) and prints
nothing for a code where ten periods do not fit the window; the table
above is from the CK period (tck) in the logs.

## Layout conventions (user's direction)

- Hierarchical: lay out and check the small cells, group them, route the
  groups, then route further up.
- No absolute coordinates or routes. Every path is anchored to a pin, a
  channel track, a ring or a whole number of PITCH from one.
- Supplies are routed by hand (`paths` to `rail_*`), not by the recipe.
- When an automatic route causes a DRC error, fix cicpy rather than
  patching the design. Rerun the cicpy unit tests (143) and check that
  REY_LDO stays clean afterwards.
- Commit and push at milestones, and keep the docs up to date.

## Gotchas found so far

- The rey_tr cells stand 0.75 um past their box, the stage guards 0.44 um
  and the pmos guards 0.4-0.7 um. Abutting blocks can short VDD to VSS.
  `xspace=1.6` between blocks fixes it; two n-wells need 2.6.
- li->M5 stacks need the M4/M5 area rule. cicpy `Cut` grows the
  intermediate metal pads square to min area.
- A top-level render needs a GDS. A `.cic` from a build still in progress
  is stale.
- In magic, viali needs 0.06 um of met1 over it, and a met1 strap narrower
  than the stack pad it leaves makes a met1.2 notch against the diode's
  own met1. The wrapper's straps are as wide as their pads.
- TT precheck refuses a power pin with an nwell port (from lelo_temp), so
  the core stands in from the west edge.
- `checkroutes` reports XA1/CKB shorted to XA1/CKN in every flop. That is
  the checker, not the layout: LVS matches.
- The REY_LDO working tree has regenerated files that are not committed.
  Leave them for the user.

## Key files

- `design/REY_PLL_SKY130A/REY_PLL.py` is the top: the pairs of blocks, the
  paths between them, the supply rings, and the pins' risers to the top
  edge.
- `design/REY_PLL_SKY130A/REY_PLL_RING.py`, `REY_PLL_ROSC_BIAS.py`,
  `REY_PLL_ROSC_STAGE.py` and `REY_PLL_CP.py` are the analog blocks.
- `py/gen_pll.py` is the generator. `divb` and `pfdc` put the logic blocks
  of the layout together, `_logic` and `_filter` say how they are routed,
  and `write_top` lists the blocks of the top.
- `cic/lpf.json` is the source of the filter's unit cells, REYPLL_RCU and
  REYPLL_RCUS.
- `py/gen_tt_um.py` is the wrapper generator.
- cicpy changes (branch `fix/route-pad-spacing`):
  - `core/layoutcell.py`: promoteInstancePort with offset/jog,
    promoteRailPort and rail cut reuse.
  - `core/cut.py`: pad growth.
  - `core/rules.py`: getArea.
  - `core/sidecarcell.py`: the single-row channel.
  - `cic.py`: the `--tech` option.
  - `eda/schgen.py` and `printer/xschemprinter.py`: how the schematics are
    drawn, see "Schematics and documentation".
