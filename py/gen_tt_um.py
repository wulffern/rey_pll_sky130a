#!/usr/bin/env python3
"""tt_um_rey_pll_wulffern, the Tiny Tapeout wrapper: layout and schematic.

    python3 py/gen_tt_um.py design/REY_PLL_SKY130A

Both views come from the tables below (PINS, ROUTES, TIED), so they
cannot disagree. The recipe is lelo_temp's gen_tt_um.py: the port row is
read from the tile's DEF, the two power rails stand at the west edge,
the unused outputs are tied low through a res_generic_m4 each (which
keeps them and VGND separate nets for LVS), and every input that is used
has an antenna diode.

What is this tile's own:

    the core    REY_PLL beside the power rails, all its pins on its top
                edge, on met4
    the band    the room between the core's top and the pads: a met3
                track for each net, the risers carried up to them and
                the drops to the pads on met4
    the power   the core's two rings lie on each other, VSS on locali and
                VDD_1V8 on met1. VGND's rail stands beside the ring and
                has met1 and locali under it all the way, which run into
                VSS. VDPWR goes over to VDD_1V8 on met2, in several
                places

Where a riser, a pad or a ring stands is read from REY_PLL.mag and the
DEF. Units are magic internal at magscale 1 2: 5 nm, 200 to the um.
"""
import os
import re
import sys

from cicpy.eda.schgen import Sheet

LIB = "REY_PLL_SKY130A"
CORE = "REY_PLL"
CELL = "tt_um_rey_pll_wulffern"
DIODE = "sky130_fd_pr__diode_pw2nd_05v5_lc"

#- the ports, in the schematic's order. Magic writes the extracted
#- subcircuit's ports by port number and netgen resolves a symmetric
#- orbit (the identical tie resistors) by position, so the layout's port
#- numbers follow this list
PINS = [("uio_oe[7:0]", "out"), ("VDPWR", "in"), ("VGND", "in"),
        ("ui_in[7:0]", "in"), ("uio_in[7:0]", "in"), ("ena", "in"),
        ("rst_n", "in"), ("clk", "in"), ("uo_out[7:0]", "out"),
        ("uio_out[7:0]", "out")]

#- core port and pad
ROUTES = [("CK_REF", "clk"), ("PWRUP_1V8", "ui_in[0]"),
          ("TRIM0", "ui_in[1]"), ("TRIM1", "ui_in[2]"),
          ("TRIM2", "ui_in[3]"), ("OLH", "ui_in[4]"), ("OLL", "ui_in[5]"),
          ("CKO0", "uo_out[0]"), ("CKO1", "uo_out[1]"),
          ("CKO2", "uo_out[2]"), ("CKO3", "uo_out[3]"),
          ("CKO4", "uo_out[4]")]

#- outputs nothing drives, tied to VGND. They are the pads west of
#- uo_out[4], so one bus reaches them all
TIED = ["uio_oe[7:0]", "uio_out[7:0]", "uo_out[7:5]"]

TOP = 22304               # the tile is 161 x 111.52 um
WIDTH = 32200
PADY0 = TOP - 200         # the pads are 0.3 x 1 um, at the top edge
PAD = 55                  # half a via stack's metal pad
PITCH = 2 * PAD + 60      # of the tracks: two pads can stand corner to corner
YD = PADY0 - 384          # the diodes' centres: 1.92 um under the pads
RAILS = {"VDPWR": (0, 400), "VGND": (480, 880)}
SUPPLY = {"VDPWR": "VDD_1V8", "VGND": "VSS"}
#- where VDPWR goes over to the core, as shares of its height
POWER_AT = (0.1, 0.25, 0.4, 0.55, 0.7, 0.85)
POWER_H = 500

METALS = ["locali", "metal1", "metal2", "metal3", "metal4"]
CUTS = ["viali", "via1", "via2", "via3"]
ORDER = ["locali", "viali", "metal1", "via1", "metal2", "via2", "metal3",
         "via3", "metal4", "rmetal4"]


def bits(name):
    """uio_oe[7:0] -> uio_oe[7] .. uio_oe[0]"""
    m = re.match(r"(\w+)\[(\d+):(\d+)\]$", name)
    if not m:
        return [name]
    hi, lo = int(m.group(2)), int(m.group(3))
    return [f"{m.group(1)}[{i}]" for i in range(hi, lo - 1, -1)]


def track(k):
    """The centre of track k, counted from the bottom. The top one is
    under the diodes and the bus of the tied outputs."""
    return YD - 183 - PAD - (len(ROUTES) - 1 - k) * PITCH


def tracks(pads, ports, dx):
    """Port -> track. A riser stops at its track and a drop starts at its
    own. So where a riser stands beside the drop of another net, it must
    have the lower track of the two. Any order that keeps to that will
    do; of those that can be next, the shortest wire goes first."""
    room = PAD + 30 + 60           # a stack's pad, a wire, the space
    xr = {p: dx + (ports[p][1] + ports[p][3]) // 2 for p, _ in ROUTES}
    xp = {p: pads[pad][0] for p, pad in ROUTES}
    under = {a: {b for b in xr if b != a and abs(xr[b] - xp[a]) < room}
             for a in xr}          # the risers that must be below a's drop
    order = []
    while len(order) < len(xr):
        free = [a for a in xr if a not in order and under[a] <= set(order)]
        assert free, "no order of the tracks: move the core"
        order.append(min(free, key=lambda a: abs(xr[a] - xp[a])))
    return {a: k for k, a in enumerate(order)}


def read_def(path):
    """The signal pads of the tile: name -> (x centre, direction)."""
    pads = {}
    for m in re.finditer(r"-\s+(\S+)\s+\+ NET \S+ \+ DIRECTION (\w+).*?"
                         r"PLACED \( (\d+) (\d+) \)", open(path).read(),
                         re.S):
        pads[m.group(1)] = (int(m.group(3)) // 5, m.group(2).lower())
    assert len(pads) == 43, f"the DEF gave {len(pads)} pins"
    return pads


def read_core(path):
    """The core's ports, name -> (layer, x1, y1, x2, y2), and its size."""
    txt = open(path).read()
    ports = {}
    for m in re.finditer(r"^flabel (\S+) s (\d+) (\d+) (\d+) (\d+) .* (\S+)$",
                         txt, re.M):
        ports[m.group(6)] = (m.group(1),) + tuple(int(v) for v in
                                                  m.group(2, 3, 4, 5))
    w, h = re.search(r"FIXED_BBOX 0 0 (\d+) (\d+)", txt).groups()
    return ports, int(w), int(h)


class Layout:
    def __init__(self):
        self.layers = {k: [] for k in ORDER}
        self.uses = []
        self.labels = []

    def rect(self, layer, x1, y1, x2, y2):
        assert x2 > x1 and y2 > y1, (layer, x1, y1, x2, y2)
        self.layers[layer].append((x1, y1, x2, y2))

    def stack(self, x, y, top, bot):
        """A via stack centred on (x, y): 0.55 um pads, and 0.35 um of
        contact paint, which magic takes as the cut and its enclosure."""
        hi, lo = METALS.index(top), METALS.index(bot)
        for i in range(lo, hi + 1):
            self.rect(METALS[i], x - PAD, y - PAD, x + PAD, y + PAD)
        for i in range(lo, hi):
            self.rect(CUTS[i], x - 35, y - 35, x + 35, y + 35)

    def use(self, cell, inst, t, box):
        self.uses.append((cell, inst, t, box))

    def port(self, layer, r, name, num, kind, size=480, rot=90):
        self.labels.append(
            f"flabel {layer} s {r[0]} {r[1]} {r[2]} {r[3]} 0 FreeSans "
            f"{size} {rot} 0 0 {name}\nport {num} nsew {kind}")

    def write(self, path):
        with open(path, "w") as f:
            f.write("magic\ntech sky130A\nmagscale 1 2\ntimestamp 1\n")
            for lay in ORDER:
                if self.layers[lay]:
                    f.write(f"<< {lay} >>\n")
                for r in self.layers[lay]:
                    f.write("rect %d %d %d %d\n" % r)
            for cell, inst, t, box in self.uses:
                f.write(f"use {cell}  {inst}\n")
                f.write("transform %d %d %d %d %d %d\n" % t)
                f.write("box %d %d %d %d\n" % box)
            f.write("<< labels >>\n")
            for lab in self.labels:
                f.write(lab + "\n")
            f.write("<< properties >>\n")
            f.write(f"string FIXED_BBOX 0 0 {WIDTH} {TOP}\n<< end >>\n")


def layout(outdir):
    pads = read_def(os.path.join(outdir, "tt_block_1x1_pg.def"))
    ports, w, h = read_core(os.path.join(outdir, CORE + ".mag"))
    num = {n: i for i, n in enumerate(b for p, _ in PINS for b in bits(p))}
    lay = Layout()

    #- the core's ring starts where VGND's rail ends
    dx = RAILS["VGND"][1]

    def tile(r):
        """A rectangle of the core, in the tile."""
        return (dx + r[0], r[1], dx + r[2], r[3])

    #- the tile's ports
    for name, (xc, direction) in pads.items():
        r = (xc - 30, PADY0, xc + 30, TOP)
        lay.rect("metal4", *r)
        lay.port("metal4", r, name, num[name], f"signal {direction}")
    for name, (x1, x2) in RAILS.items():
        r = (x1, 0, x2, TOP)
        lay.rect("metal4", *r)
        kind = "power" if name == "VDPWR" else "ground"
        lay.port("metal4", r, name, num[name], f"{kind} bidirectional",
                 size=800, rot=0)

    #- the core
    assert dx + w <= WIDTH and track(0) - PAD >= h + 60, "the core is too big"
    lay.use(CORE, CORE + "_0", (1, 0, dx, 0, 1, 0), (0, 0, w, h))

    #- VGND: the ring's locali on under the rail, met1 over it, and a
    #- stack up to the rail between VDPWR's crossings
    x1, x2 = RAILS["VGND"]
    layer, *ring = ports["VSS"]
    rx1, ry1, rx2, ry2 = tile(ring)
    assert layer == "locali" and rx1 == x2, "VSS is not at the core's edge"
    m1 = (x1, ry1, x2 - 60, ry2)          # clear of VDD_1V8's met1
    lay.rect("locali", x1, ry1, rx2, ry2)
    lay.rect("metal1", *m1)
    lay.rect("viali", m1[0] + 12, m1[1] + 12, m1[2] - 12, m1[3] - 12)
    at = [int(p * h) // 2 * 2 for p in POWER_AT]
    for y1, y2 in zip([a + POWER_H + 60 for a in at[:-1]], [a - 60 for a in at[1:]]):
        for m in METALS[2:]:
            lay.rect(m, m1[0], y1, m1[2], y2)
        for c in CUTS[1:]:
            lay.rect(c, m1[0] + 20, y1 + 20, m1[2] - 20, y2 - 20)
    #- VDPWR: down to met2 under its rail, across under VGND's, and onto
    #- the ring's met1
    x1, x2 = RAILS["VDPWR"]
    layer, *ring = ports["VDD_1V8"]
    rx1, _, rx2, _ = tile(ring)
    assert layer == "metal1", "VDD_1V8 is not on met1"
    for y1 in at:
        y2 = y1 + POWER_H
        lay.rect("metal3", x1 + 30, y1, x2 - 30, y2)
        lay.rect("metal2", x1 + 30, y1, rx2, y2)
        for c in CUTS[2:]:
            lay.rect(c, x1 + 50, y1 + 20, x2 - 50, y2 - 20)
        lay.rect("via1", rx1 + 20, y1 + 20, rx2 - 20, y2 - 20)

    #- the signals
    diodes = []
    order = tracks(pads, ports, dx)
    for port, pad in ROUTES:
        layer, *riser = ports[port]
        x1, y1, x2, y2 = tile(riser)
        assert layer == "metal4" and y2 == h, f"{port} is not a top riser"
        xr = (x1 + x2) // 2
        xp, direction = pads[pad]
        yt = track(order[port])
        lay.rect("metal4", x1, y1, x2, yt + PAD)
        lay.stack(xr, yt, "metal4", "metal3")
        lay.rect("metal3", min(xr, xp), yt - 30, max(xr, xp), yt + 30)
        lay.rect("metal4", xp - 30, yt, xp + 30, PADY0)
        if direction != "input":
            lay.stack(xp, yt, "metal4", "metal3")
            continue
        #- an input: the stack goes on down to met1, and met1 to the
        #- diode, which stands under the pad (its anode is the
        #- substrate, so there is nothing else to connect)
        lay.stack(xp, yt, "metal4", "metal1")
        #- at the pad's width: a narrower one leaves a notch between
        #- the pad and the diode's own met1
        lay.rect("metal1", xp - PAD, yt, xp + PAD, YD)
        lay.use(DIODE, f"ant_{len(diodes)}", (1, 0, xp, 0, 1, YD),
                (-183, -183, 183, 183))
        diodes.append(pad)

    #- the tie resistors: the body is the 0.3 um right under the pad,
    #- so it extracts as exactly W 0.3 L 0.3, and the bus takes the
    #- other ends to the VGND rail
    xs = [pads[b][0] for t in TIED for b in bits(t)]
    for xc in xs:
        lay.rect("rmetal4", xc - 30, PADY0 - 60, xc + 30, PADY0)
        lay.rect("metal4", xc - 30, PADY0 - 180, xc + 30, PADY0 - 60)
    lay.rect("metal4", RAILS["VGND"][0], PADY0 - 180, max(xs) + 30,
             PADY0 - 120)

    lay.write(os.path.join(outdir, CELL + ".mag"))
    return diodes


def schematic(outdir, diodes):
    xschem = os.path.join(os.environ["PDK_ROOT"], "sky130A", "libs.tech",
                          "xschem")
    sh = Sheet(CELL, PINS, search=[os.path.join(outdir, ".."), xschem],
               title=f"{CELL}: REY_PLL in a Tiny Tapeout tile")
    conn = {SUPPLY[rail]: rail for rail in RAILS}
    conn.update(dict(ROUTES))
    sh.inst(f"{LIB}/{CORE}.sym", "x1", -1000, -400, **conn)
    sh.text("Antenna diodes on the inputs", -1400, 20)
    for i, pad in enumerate(diodes):
        sh.inst("sky130_fd_pr/diode.sym", f"D{i}", -1300 + 220 * i, 150,
                props="model=diode_pw2nd_05v5 area=2.025e11 perim=1.8e6 "
                      "spiceprefix=X", d0="VGND", d1=pad)
    sh.text("Outputs nothing drives, tied low through a metal resistor "
            "each", -1400, 300)
    for i, name in enumerate(TIED):
        sh.inst("sky130_fd_pr/res_generic_m4.sym",
                f"R{i}[{len(bits(name)) - 1}:0]", -1300 + 300 * i, 520,
                props="W=0.3 L=0.3 model=res_generic_m4 mult=1",
                P=name, M="VGND")
    sh.write(outdir, symbol=False)


def main():
    outdir = sys.argv[1]
    diodes = layout(outdir)
    schematic(outdir, diodes)
    print(f"wrote {CELL}.mag and .sch: {len(ROUTES)} routes, "
          f"{len(diodes)} diodes")


if __name__ == "__main__":
    main()
