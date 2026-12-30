# REY_PLL handoff (2026-12-30)

## Where it stands

The PLL makes 512 MHz from 8 MHz (N = 64) and fits one Tiny Tapeout tile. The
core and the wrapper are clean in every check.

The extracted PLL locks in all 21 corners, each process at its trim code. It
is within 0.5 % of 512 MHz from 4.2 to 7.3 us after power up. VCTRL settles
between 0.55 and 1.27 V, with 3.6 to 5.2 mV of ripple.
See `sim/REY_PLL/README.md`.

By calculation the phase margin is 57 degrees typical and 48 in the worst
corner, and the crossover 234 to 691 kHz. See `README.md`.

| Cell                   | Size (um)       | DRC | KLayout DRC | LVS   | Antenna  |
|:-----------------------|:----------------|:----|:------------|:------|:---------|
| tt_um_rey_pll_wulffern | 161 x 111.52    | OK  | OK          | match | 0 errors |
| REY_PLL (core)         | 130.2 x 95.7    | OK  | OK          | match | 0 errors |
| REY_PLL_ROSC_MIR       | 41.0 x 54.7     | OK  | OK          | match |          |
| REY_PLL_ROSC_BIAS      | 57.0 x 31.6     | OK  | OK          | match |          |
| REY_PLL_RING           | 9.0 x 19.5      | OK  | OK          | match |          |
| REY_PLL_CP             | 27.1 x 32.0     | OK  | OK          | match |          |
| REY_PLL_DIVN           | 17.0 x 51.5     | OK  | OK          | match |          |
| REY_PLL_PFDC           | 17.0 x 39.5     | OK  | OK          | match |          |
| REY_PLL_LPF            | 34.0 x 86.8     | OK  | OK          | match |          |

Worth knowing:

- UP is stronger than DN in most corners, 6 % typical and up to 17 %
  (ff, 125 C, 1.9 V). It gives a small constant phase error, no more.
- A line in `~/.spiceinit`, `optran 0 0 0 100p 2n 0`, gives wrong dc
  operating points. Use `ngspice -n` for `.op` and `.dc`.
- The version before this one ran at 128 MHz (N = 16), last at `dd82dcf`.

## The wrapper

`py/gen_tt_um.py` writes `tt_um_rey_pll_wulffern.mag` and `.sch` from one
set of tables (PINS, ROUTES, TIED), the DEF and the core's ports.

- The core stands 4.4 um from the west edge, right beside the VGND rail.
  Its two rings lie on each other, VDD_1V8 on met1 and VSS on met2. VGND
  goes into VSS on met2, and VDPWR under VGND's rail to VDD_1V8 on met1, in
  six places.
- Each route: the core's met4 riser, a met3 track in the band over the
  core, a met4 drop into the pad. The script finds the order of the tracks.
  Inputs get a `diode_pw2nd_05v5` at the pad.
- Pin choices made without asking, change them in ROUTES if wanted:
  OLH on ui_in[4], OLL on ui_in[5]. CK and CKO0, both 512 MHz, have no pad.
  All 14 would not fit: the band has room for 13 tracks.
- uio_oe[7:0], uio_out[7:0] and uo_out[7:6] are tied to VGND, each through
  a 0.3 x 0.3 um res_generic_m4 (lelo_temp ties only uio_oe; an undriven
  output pad seemed worse than twelve more resistors).

## What makes 512 MHz possible

- **Wiring on the ring's nodes.** It was 10 fF per node when each stage had its
  mirrors around it, more than the devices' own load, and the ring ran 2.4
  times slower than its schematic. With the ring as a column of its own it is
  2 to 4 fF. The wire on VS does no harm, more capacitance there even makes
  the ring slightly faster.
- **One VS for all seven stages.** With a supply node each, the stage that also
  drives the output buffer sags and slows the ring.
- **A fixed current of one part and a tuned one of two.** The range is then
  wide enough for one trim code per process over temperature and supply.
- **Two devices on VCTRL.** A single wide one works as a switch: its gain is
  1250 MHz/V in one corner and 280 in another. A strong and a weak one that
  turn off at different VCTRL give 197 to 422.
- **24 of the filter's 32 resistors.** With all of them the worst corner has 40
  degrees of phase margin.

The supply rails and the guard rings have met1 over them. The extraction has
no resistance, so it does not show what locali alone costs: 25 mV in the
mirrors at 5 uA in each unit, against 1.5 mV now.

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
   then matched one to one (390 devices on both sides, match unique);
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
3. **The fast clocks at the pins.** 256, 128 and 64 MHz are above the 33 MHz
   the output pads are rated for. An analog pin would be another way out, not
   looked into.
4. **Resistance.** The lock runs have the wires' capacitance only. The supply
   rails were checked by a calculation from the GDS, for the mirrors.
5. **Mismatch.** No Monte Carlo run on the oscillator or the loop.

## Schematics and documentation

`info.yaml` lists the 19 schematics of the design under `doc`. The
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
before and after (`xschem -n -s -q --no_x`, LVS flavour) and compare.

## How to build

Generators, from the repository root:

    python3 py/gen_rosc.py design/REY_PLL_SKY130A     # the oscillator's schematic
    python3 py/gen_pll.py design/REY_PLL_SKY130A      # the other schematics
    python3 py/gen_tt_um.py design/REY_PLL_SKY130A    # the wrapper

Then in `work/` (the wrapper's generator comes after `make layout`, since it
reads the core's ports):

    make layout               # every block and the top
    make drc CELL=REY_PLL
    make gds cdl lvs CELL=REY_PLL
    make kdrc CELL=REY_PLL
    make ant CELL=tt_um_rey_pll_wulffern

- Read LVS as the "Final result:" line of `work/lvs/<CELL>_lvs.log`. The
  "Netlists match uniquely with port errors" lines above it are the
  device cells and have always been there.
- xschem netlisting is intermittent. If LVS fails at readnet, or
  `cdl/<CELL>.spice` is missing, run `make cdl CELL=...` again.
- `make layout` is `make cic`, for the unit cells of the filter, and `make
  mag` for the blocks and then REY_PLL, in the order of `BLOCKS` in
  `work/Makefile`.
- The layout comes from the schematics and the sidecars alone. The place of
  a cell in the ring, the mirrors and the logic is its instance name, see `LAYOUT.md`.
- Needs cicpy `b9e0947` or later. The rules are those of the shared
  `tech_sky130A`. `cic/sky130.tech` is only for `make cic`.
- To locate a magic DRC error, write a tcl script with `drc listall why`.
  The extraction is in `lvs/<CELL>.spi`.
- `make mag` rewrites the timestamp of every `.mag` it touches. Restore
  the files whose only change is the timestamp before committing.
- A repository hook blocks `git add -A` / `.` / `--all`. Name the paths
  instead, for example `git add -u design py cic`.

## Simulation

`sim/REY_PLL/tran.spi` is the lock testbench: 20 us, the frequency of CK
and CK_FB (CK/64) and the VCTRL ripple measured over the last 2 us. Specs
are in `tran.yaml` (510 to 514 MHz, 7.97 to 8.03 MHz, ripple under
30 mV).

    cd sim/REY_PLL
    cicsim run --name Lay_typical tran Lay Gt C3 Ktt Tt Vt   # extracted
    ./corners.sh Lay          # extracted, 20 corners, a few hours

Both need `work/lpe/REY_PLL_lpe.spi` from `make lpe CELL=REY_PLL` in
`work/`; `make typical VIEW=Lay` runs that first.

The flat extracted netlist names an inner net after a block that has it
(`xblk_cp.VCTRL`, not `VCTRL`), so the testbenches (`sim/REY_PLL` and
`sim/REY_PLL_ROSC`) copy the inner nets they look at to top-level nodes
`P_<net>` with a unity VCVS per view, and measure those. If a rebuild
moves a name, the list is at PROBE in each `.spi`.

The layout has no cell for the whole oscillator. `sim/REY_PLL_ROSC/rosc_lay.spi`
puts its three extracted blocks together, for the oscillator's test benches.

`trim.py` in `sim/REY_PLL_ROSC` reads the period of CK (tpd) and prints
nothing for a code where ten periods do not fit the window.

## Layout conventions (user's direction)

- Hierarchical: lay out and check the small cells, group them, route the
  groups, then route further up.
- No absolute coordinates or routes. Every path is anchored to a pin, a
  channel track, a ring or a whole number of PITCH from one.
- Always two cuts in a via, straight wires, no notches.
- Supplies are routed by hand (`paths` to the rings), not by the recipe.
- When an automatic route causes a DRC error, fix cicpy rather than
  patching the design. Rerun the cicpy unit tests and `make parity`, and
  check that REY_LDO stays clean afterwards.
- One sidecar per block. Cells are grouped by the group name of their
  instances, and the name is given in the schematic.
- Commit and push at milestones, and keep the docs up to date.

## Gotchas found so far

- The vias under a met1 strap are contact paint in the block. A via from the
  parent may not half overlap them, so the blocks have their supply pins on
  met1.
- The wells stand outside the boxes of the blocks, so two blocks with an
  n-well at the same edge need more room between them: `GAP` in
  `REY_PLL.py`.
- Two via stacks side by side need 1.3 um from centre to centre, since a
  flat pad is 0.96 um wide. The tall via (`TALL`, two cuts on top of each
  other) fits where that is too much.
- li->M5 stacks need the M4/M5 area rule. cicpy `Cut` grows the
  intermediate metal pads square to min area.
- A top-level render needs a GDS. A `.cic` from a build still in progress
  is stale.
- In magic, viali needs 0.06 um of met1 over it, and a met1 strap narrower
  than the stack pad it leaves makes a met1.2 notch against the diode's
  own met1. The wrapper's straps are as wide as their pads.
- TT precheck refuses a power pin with an nwell port (from lelo_temp), so
  the core stands in from the west edge.
- The REY_LDO working tree has regenerated files that are not committed.
  Leave them for the user.

## Key files

- `design/REY_PLL_SKY130A/REY_PLL.py` is the top: the pairs of blocks, the
  paths between them, the supply rings, and the pins' risers to the top
  edge.
- `design/REY_PLL_SKY130A/REY_PLL_{RINV,RING,ROSC_MIR,ROSC_BIAS,DIVN,CP,PFDC,LPF}.py`
  are the blocks.
- `py/gen_pll.py` and `py/gen_rosc.py` draw the schematics, and nothing else.
- `cic/lpf.json` is the source of the filter's unit cells, REYPLL_RCU and
  REYPLL_RCUS.
- `py/gen_tt_um.py` is the wrapper generator.
