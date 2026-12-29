#!/usr/bin/env python3
"""Generate the REY_PLL blocks around the oscillator, and the top.

Usage: python3 py/gen_pll.py design/REY_PLL_SKY130A

Ported from sun_pll_sky130nm, with the changes the current starved
oscillator needs (negative Kvco, filter on VDD_1V8, no OTA buffer):

  REY_PLL_CTRL  power up, the start-up KICK pulse (sun_pll's KICK) and
                the open loop test modes
  REY_PLL_PFD   phase frequency detector: two reset flops, the classic
                tri-state PFD (sun_pll's TSPC loop could not be reset)
  REY_PLL_CP    charge pump, biased from the oscillator's VBP, UP and DN
                swapped: UP SINKS current (the VCO is faster at lower
                VCTRL), DN sources. VCTRL is parked at VDD_1V8 (slowest)
                while powered down
  REY_PLL_LPF   loop filter, eight REYPLL_RCU cells: R = 32 x 15.3 kOhm
                from VCTRL to VLPFZ, C1 = 7 MiM and most of the eighth
                from VLPFZ to VDD_1V8 (bottom plates on VDD). C2 is the
                rest of the eighth, 152 fF, with the oscillator's VCTRL
                input and the wiring, about 0.2 pF, on top
  REY_PLL_DIVN  four flop ripple divider, CK/16 is the feedback (the
                oscillator as laid out reaches 128 MHz in every corner,
                not 512). CK and every stage are buffered to a pin:
                CKO<k> is CK/2^k, CK to CK/16
  REY_PLL       the top

The schematics are written with cicpy.eda.schgen; the oscillator comes
from py/gen_rosc.py. Nothing here is about the layout: cicpy makes it
from the schematics and the sidecars (design/REY_PLL_SKY130A/<CELL>.py).
"""
import logging
import os
import sys
import textwrap

log = logging.getLogger('gen_pll')

from cicpy.eda.schgen import Sheet, box_symbol, LEFT, RIGHT, UP, DOWN

A = "REY_ATR_SKY130A/"
T = "REY_TR_SKY130A/"
P = "REY_PLL_SKY130A/"
VDD, VSS = "VDD_1V8", "VSS"
SUP = dict(AVDD=VDD, AVSS=VSS)

NDIV = 4                  # flops in the divider
NFB = 4                   # feedback after this many: CK/16
FREF = 8                  # MHz
TAPS = range(-1, 4)       # CK itself, Q0 (CK/2) .. CK_FB (CK/16)
NRCU = 8                  # loop filter unit cells
NOTE = 110                # characters a line of notes on a sheet
NC1 = 7                   # of which C1 only; the first cell, a REYPLL_RCUS,
                          # has its MiM split in 289 fF of C1 and 152 of C2

outdir = sys.argv[1]
search = [os.path.join(outdir, "..")]


def sheet(cell, pins, title):
    return Sheet(cell, pins, search=search, title=title)


#- --------------------------------------------------------------------
#- The standard cell blocks
#- --------------------------------------------------------------------
#- Each block is a list of columns, each column a list of instances
#- (name, cell, {pin: net}). From this the generator writes the xschem
#- schematic, each column drawn as a column.
#-
#- The name of an instance says where cicpy places it: xpfda3 is the
#- fourth cell from the bottom of the column xpfda. The columns of a
#- block of the layout can come from several schematics, so the numbers
#- go on from one to the next. The sidecars in design/ say which columns
#- make which block.

#- the symbol library of the cells that are not rey_tr's
LIBS = {"REYPLL_RCU": P, "REYPLL_RCUS": P}



#- where a pin's label goes when not straight away from the body. The
#- supplies sit beside their pins; under the flop the cell's
#- own name is written there, so VSS hangs below, and the flop's reset
#- goes left, clear of the cell under it
BESIDE = dict(AVDD=RIGHT, AVSS=RIGHT)
LABELS = {"REYTR_DFRNQNX1_CV": dict(AVDD=RIGHT, AVSS=DOWN, RN=LEFT),
          "REYTR_DFQNX1_CV": dict(AVDD=RIGHT, AVSS=DOWN)}


def g(name, cell, **conn):
    return (name, "REYTR_" + cell + "_CV", conn)


#- REY_PLL_CTRL ---------------------------------------------------------
CTRL_PINS = [(VDD, "in"), (VSS, "in"), ("PWRUP_1V8", "in"), ("OLH", "in"),
             ("OLL", "in"), ("KICK", "out"), ("VHI_N", "out"),
             ("VLO", "out")]
CTRL = dict(
    cell="REY_PLL_CTRL", pins=CTRL_PINS,
    title="REY_PLL_CTRL: power up, start-up kick and open loop modes",
    notes=["KICK: a pulse when PWRUP_1V8 rises. KD4 is PWRUP_1V8 delayed "
           "by five inverters, so NOR(PWRUP_N, KD4) is high between the "
           "edge and KD4. PWRUP_NB is a second PWRUP_N, for the NORs",
           "Open loop, for the per-die trim: VHI_N = PWRUP and not OLH "
           "parks VCTRL at VDD_1V8 (slowest), VLO = VHI_N and OLL at VSS "
           "(fastest). Powered down is OLH"],
    columns=[("A: power up, kick, open loop", [
        #- PWRUP_1V8 drives two inverters, PWRUP_N for the delay line and
        #- PWRUP_NB for the two NORs
        g("xpfda5", "IVX1", A="PWRUP_1V8", Y="PWRUP_N"),
        g("xpfda6", "IVX1", A="PWRUP_N", Y="KD0"),
        g("xpfda7", "IVX1", A="KD0", Y="KD1"),
        g("xpfda8", "IVX1", A="KD1", Y="KD2"),
        g("xpfda9", "IVX1", A="KD2", Y="KD3"),
        g("xpfda10", "IVX1", A="KD3", Y="KD4"),
        g("xpfdb6", "IVX1", A="PWRUP_1V8", Y="PWRUP_NB"),
        g("xpfdb7", "NRX1", A="PWRUP_NB", B="KD4", Y="KICK"),
        g("xpfdb8", "NRX1", A="PWRUP_NB", B="OLH", Y="VHI_N"),
        g("xpfdb9", "ANX1", A="VHI_N", B="OLL", Y="VLO")])])

#- REY_PLL_PFD ----------------------------------------------------------
PFD_PINS = [(VDD, "in"), (VSS, "in"), ("PWRUP_1V8", "in"), ("CK_REF", "in"),
            ("CK_FB", "in"), ("UP", "out"), ("DN_N", "out")]
PFD = dict(
    cell="REY_PLL_PFD", pins=PFD_PINS,
    title="REY_PLL_PFD: tri-state phase frequency detector",
    notes=["UP rises on CK_REF, DN on CK_FB. When both are high RST clears "
           "them; the path through the gates is the reset pulse that keeps "
           "the dead zone away",
           "DFRNQNX1 clocks on NAND(CK, RN): released from reset while CK "
           "is high it sees a rising edge and sets again. So each flop's "
           "reset is HELD until its own clock is low:",
           "HU = RST or (HU and CK_REF), RN_U = PWRUP and not HU; the same "
           "for DN on CK_FB"],
    columns=[
        #- an UP half and a DN half, each a flop with its reset latch
        #- over it. D is PWRUP_1V8, high whenever the PLL runs (powered
        #- down the flops are held in reset anyway)
        ("A: UP flop, UP latch, RST", [
            g("xpfda0", "DFRNQNX1", D="PWRUP_1V8", CK="CK_REF", RN="RN_U",
              Q="UP", QN="UP_N"),
            g("xpfda1", "NRX1", A="HU", B="PWRUP_N", Y="RN_U"),
            g("xpfda2", "ANX1", A="DN", B="UP", Y="RST"),
            g("xpfda3", "ORX1", A="RST", B="HAU", Y="HU"),
            g("xpfda4", "ANX1", A="HU", B="CK_REF", Y="HAU")]),
        ("B: DN flop, DN latch, DN_N, PWRUP_N", [
            g("xpfdb0", "DFRNQNX1", D="PWRUP_1V8", CK="CK_FB", RN="RN_D",
              Q="DN", QN="DN_Q_N"),
            g("xpfdb1", "NRX1", A="HD", B="PWRUP_N", Y="RN_D"),
            g("xpfdb2", "IVX1", A="DN", Y="DN_N"),
            g("xpfdb3", "IVX1", A="PWRUP_1V8", Y="PWRUP_N"),
            g("xpfdb4", "ORX1", A="HAD", B="RST", Y="HD"),
            g("xpfdb5", "ANX1", A="HD", B="CK_FB", Y="HAD")])])

#- REY_PLL_DIVN ---------------------------------------------------------
DIVN_PINS = ([(VDD, "in"), (VSS, "in"), ("CK", "in"),
              ("CK_FB", "out")]
             + [(f"CKO{k}", "out") for k in range(len(TAPS))])


def _q(i):
    return "CK" if i < 0 else ("CK_FB" if i == NFB - 1 else f"Q{i}")


def _divn_columns():
    """The stages up the first column and down the second. A stage is
    its flop with the buffer of its tap over it, and CK's own buffer
    stands at the bottom, by the oscillator's output."""
    buf = lambda name, k: g(name, "BFX1", A=_q(k), Y=f"CKO{k + 1}")
    #- no reset: a ripple divider of toggling flops runs from any state,
    #- and the PFD does not care about the divider's phase
    flop = lambda name, k: g(name, "DFQNX1", D=f"QN{k}", CK=_q(k - 1),
                             Q=_q(k), QN=f"QN{k}")
    up, down = range(NDIV // 2), range(NDIV - 1, NDIV // 2 - 1, -1)
    #- xdiva0 and xdiva1 are the oscillator's output buffer
    a = [buf("xdiva2", -1)]
    for k in up:
        a.append(flop(f"xdiva{len(a) + 2}", k))
        if k != up[-1]:
            a.append(buf(f"xdiva{len(a) + 2}", k))
    b = []
    for k in down:
        b.append(buf(f"xdivb{len(b)}", k))
        b.append(flop(f"xdivb{len(b)}", k))
    b.append(buf(f"xdivb{len(b)}", up[-1]))
    return [("A: CK to its pin, stages 0 and 1", a),
            ("B: stages 3 and 2", b)]


DIVN = dict(
    cell="REY_PLL_DIVN", pins=DIVN_PINS,
    title=f"REY_PLL_DIVN: {NDIV} flop ripple divider, CK/{2**NFB} to the PFD",
    notes=["Flop k divides the previous one by two: Q<k> is CK/2^(k+1), "
           f"D = QN<k>. Q{NFB-1} is CK_FB. No reset: a ripple divider "
           "runs from any state",
           "Each stage has its buffer over its flop, so the pins do not "
           f"load the chain. CKO<k> = CK/2^k: CK .. CK/{2**(TAPS[-1]+1)}"],
    columns=_divn_columns())

#- REY_PLL_LPF ----------------------------------------------------------
LPF_PINS = [(VDD, "in"), (VSS, "in"), ("VCTRL", "in"), ("VLPFZ", "in")]


def _r(j):
    return {0: "VCTRL", 4*NRCU: "VLPFZ"}.get(j, f"R{j}")


def _lpf_columns():
    """Two columns of four cells: up the first and down the second. The
    current goes through a cell of the second from its top to its
    bottom, so every hop is between neighbours."""
    n = NRCU // 2
    a, b = [], []
    for i in range(NRCU):
        conn = {}
        for k in range(4):
            r0, r1 = _r(4*i + k), _r(4*i + k + 1)
            if i < n:
                conn[f"P{k}"], conn[f"N{k}"] = r0, r1
            else:
                conn[f"N{3-k}"], conn[f"P{3-k}"] = r0, r1
        conn.update(BR=VSS, A=VDD, B="VLPFZ")
        cell = "REYPLL_RCU"
        #- C2 is in the first cell, at VCTRL's end of the resistor
        if i < NRCU - NC1:
            cell = "REYPLL_RCUS"
            conn["C"] = "VCTRL"
        if i < n:
            a.append((f"xlpfa{i}", cell, conn))
        else:
            b.insert(0, (f"xlpfb{NRCU - 1 - i}", cell, conn))
    return [(f"A: R0..R{4*n}, upwards", a),
            (f"B: R{4*n}..R{4*NRCU}, downwards", b)]


LPF = dict(
    cell="REY_PLL_LPF", pins=LPF_PINS,
    title="REY_PLL_LPF: loop filter on VDD_1V8, eight REYPLL_RCU",
    notes=[f"R: {4*NRCU} x 15.3 kOhm in series, VCTRL (R0) to VLPFZ "
           f"(R{4*NRCU}). C1: {NC1} MiM and 289 fF of xlpfa0's, VLPFZ to "
           "VDD_1V8. C2: the other 152 fF of xlpfa0's MiM, VCTRL to VDD_1V8",
           "MiM bottom plates (A) on VDD_1V8, so their parasitic to "
           "substrate does not load VCTRL"],
    columns=_lpf_columns())

BLOCKS = [CTRL, PFD, DIVN, LPF]


def columns(blk):
    """The xschem view: each layout column drawn as a column."""
    sh = sheet(blk["cell"], blk["pins"], blk["title"])
    #- the notes wrapped: one long line sets the width of the sheet, and
    #- the drawing under it shrinks to fit
    lines = [w for n in blk["notes"] for w in textwrap.wrap(n, NOTE)]
    for k, n in enumerate(lines):
        sh.text(n, -1450, -660 + 30*k, 0.3)
    y0 = -560 + 30*len(lines)
    for c, (label, insts) in enumerate(blk["columns"]):
        x = -1300 + 480*c
        sh.text(label, x - 60, y0, 0.35)
        y = y0 + 110
        for name, cell, conn in insts:
            ref = LIBS.get(cell, T) + cell + ".sym"
            sym = sh.symbol(ref)
            ys = [p[1] for p in sym.pins.values()]
            y -= min(ys)
            pins = dict(conn)
            for p in ("AVDD", "AVSS"):
                if p in sym.pins:
                    pins[p] = VDD if p == "AVDD" else VSS
            #- the supplies beside their pins, not stood on end over
            #- and under every gate: the column stays as tight as the
            #- cells, and the nets that matter are the ones that show
            sh.inst(ref, name, x, y, sides=LABELS.get(cell, BESIDE), **pins)
            #- the layout's name above the cell, clear of every label
            sh.text(name, x - 60, y + min(ys) - 32, 0.25)
            y += max(ys) + 70
    return sh


#- --------------------------------------------------------------------
#- REY_PLL_CP
#- --------------------------------------------------------------------
CP_PINS = [(VDD, "in"), (VSS, "in"), ("VBP", "in"), ("UP", "in"),
           ("DN_N", "in"), ("VHI_N", "in"), ("VLO", "in"), ("KICK", "in"),
           ("VCTRL", "out"), ("VLPFZ", "out")]
#- the pump's PMOS: NMIR_S units in series, gates common, so one device a
#- third as wide as the oscillator's 8C5F0 unit and three times as long:
#- a ninth of its current, about 0.3 uA (N = 16 and the filter want that)
MIR = "REYATR_LVT_PCH_2C5F0"
NMIR_S = 3
NMIR = "REYATR_NCH_4C5F0"
SWP, SWN = "REYATR_PCH_2C1F2", "REYATR_NCH_2C1F2"
BIG_P, BIG_N = "REYATR_PCH_4C1F2", "REYATR_NCH_4C1F2"


def _pmir(sh, name, x, y, **first):
    """The mirror device <name>: <name>0 at the top, height y, down to
    <name>2, whose drain is the current. `first` is what <name>0's
    source is on. Returns that drain."""
    for k in range(NMIR_S):
        conn = first if k == 0 else {}
        sh.inst(A + MIR + ".sym", f"{name}{k}", x, y + 120*k, G="VBP",
                B=VDD, **conn)
        if k:
            sh.wlab(*sh.pin(f"{name}{k-1}", "D"), *sh.pin(f"{name}{k}", "S"),
                    RIGHT, f"{'S' if name == 'xmpu' else 'N'}{k}")
    return sh.pin(f"{name}{NMIR_S - 1}", "D")


def cp():
    sh = sheet("REY_PLL_CP", CP_PINS,
               "REY_PLL_CP: charge pump, UP sinks and DN sources (negative "
               "Kvco)")
    top = -640 - 120*(NMIR_S - 1)
    sh.text(f"Icp from the oscillator bias: {NMIR_S} LVT_PCH_2C5F0 in series "
            "on VBP, about 0.3 uA", -1450, top, 0.3)
    #- The switches stand at the rails, the mirrors at VCTRL. The other
    #- way round the mirror's nodes drift to its rail while the switch is
    #- off, and that charge, about 6 fC an UP pulse whatever the pump
    #- current is, lands on VCTRL
    #- source branch: the DN switch, then the mirror
    x = -1200
    ytop = -500 - 120*(NMIR_S - 1)
    sh.inst(A + SWP + ".sym", "xmpd", x, ytop, G="DN_N", S=VDD, B=VDD)
    xu, yu = _pmir(sh, "xmpu", x, ytop + 120)
    sh.wlab(*sh.pin("xmpd", "D"), *sh.pin("xmpu0", "S"), RIGHT, "VPS")
    #- sink branch: the mirror, then the UP switch
    sh.inst(A + NMIR + ".sym", "xmns", x, -230, G="VBN", B=VSS)
    sh.inst(A + SWN + ".sym", "xmnu", x, -110, G="UP", S=VSS, B=VSS)
    sh.wlab(*sh.pin("xmns", "S"), *sh.pin("xmnu", "D"), RIGHT, "VNS")
    #- the output between the mirrors
    xd, yd = xu, yu
    xs, ys = sh.pin("xmns", "D")
    sh.path((xd, yd), (xd, (yd + ys)//2))
    sh.path((xs, ys), (xs, (yd + ys)//2))
    sh.wire(xd, (yd + ys)//2, xd + 120, (yd + ys)//2)
    sh.lab(xd + 120, (yd + ys)//2, RIGHT, "VCTRL")
    #- the NMOS mirror's reference: a PMOS copy into a diode
    x = -850
    xa, ya = _pmir(sh, "xmpn", x, ytop, S=VDD)
    sh.inst(A + NMIR + ".sym", "xmnd", x, -110, G="VBN", S=VSS, B=VSS)
    xb, yb = sh.pin("xmnd", "D")
    sh.wlab(xa, ya, xb, yb, RIGHT, "VBN")

    sh.text("Parking and kick", -550, -640)
    x = -500
    sh.inst(A + BIG_P + ".sym", "xmph", x, -500, G="VHI_N", S=VDD,
            D="VCTRL", B=VDD)
    sh.inst(A + BIG_N + ".sym", "xmnl", x, -300, G="VLO", D="VCTRL",
            S=VSS, B=VSS)
    sh.inst(A + BIG_N + ".sym", "xmnk", x, -110, G="KICK", D="VLPFZ",
            S=VSS, B=VSS)
    sh.text("VHI_N low: VCTRL to VDD_1V8 (powered down, or OLH)",
            -550, -20, 0.3)
    sh.text("VLO high: VCTRL to VSS (OLL). KICK pulls C1 down at power up",
            -550, 10, 0.3)
    return sh


#- --------------------------------------------------------------------
#- REY_PLL, the top
#- --------------------------------------------------------------------
ROSC_PINS = [(VDD, "in"), (VSS, "in"), ("TRIM0", "in"), ("TRIM1", "in"),
             ("TRIM2", "in"), ("VCTRL", "in"), ("CK", "out"),
             ("VBP", "out")]
TOP_PINS = ([(VDD, "in"), (VSS, "in"), ("PWRUP_1V8", "in"),
             ("CK_REF", "in"), ("TRIM0", "in"), ("TRIM1", "in"),
             ("TRIM2", "in"), ("OLH", "in"), ("OLL", "in"), ("CK", "out")]
            + [(f"CKO{k}", "out") for k in range(len(TAPS))])


def top(subs):
    sh = sheet("REY_PLL", TOP_PINS,
               f"REY_PLL: {FREF * 2**NFB} MHz from {FREF} MHz, current starved "
               "ring oscillator")
    for name, s in subs.items():
        sh.add_local(P + name + ".sym", s)
    sh.local[P + "REY_PLL_ROSC.sym"] = box_symbol(ROSC_PINS)
    same = {p: p for p, _ in TOP_PINS}

    def place(cell, name, x, y, pins, wired=()):
        #- a label on every pin but the ones a wire is drawn to
        sh.inst(P + cell + ".sym", name, x, y,
                **{p: same.get(p, p) for p, _ in pins if p not in wired})

    def run(net, rot, *pts, at=0):
        """A wire through pts carrying net, its label on segment at."""
        segs = [(a, b) for a, b in zip(pts, pts[1:]) if a != b]
        for k, ((x1, y1), (x2, y2)) in enumerate(segs):
            if k == at:
                sh.wlab(x1, y1, x2, y2, rot, net)
            else:
                sh.wire(x1, y1, x2, y2)

    sh.text("CK_REF -> PFD -> CP -> LPF -> VCTRL -> ROSC -> DIVN -> CK_FB",
            -1450, -640, 0.4)
    #- The loop drawn as a loop, left to right, its nets as wires. Each
    #- block sits at the height that makes its wire straight: PFD and CP
    #- share UP and DN_N, the oscillator's VCTRL pin is on the charge
    #- pump's, the divider's CK on the oscillator's. The filter hangs
    #- under VCTRL, the control block under the PFD; what the control
    #- block and the bias hand over (KICK, VHI_N, VLO, VBP) stays a label.
    #- Same order of instances as ever, so the netlist does not move
    y = -250
    place("REY_PLL_CTRL", "xctrl", -1150, y + 280, CTRL_PINS)
    place("REY_PLL_PFD", "xpfd", -1150, y, PFD_PINS,
          wired=("UP", "DN_N", "CK_FB"))
    place("REY_PLL_CP", "xcp", -600, y, CP_PINS,
          wired=("UP", "DN_N", "VCTRL", "VLPFZ"))
    place("REY_PLL_LPF", "xlpf", -50, y + 130, LPF_PINS,
          wired=("VCTRL", "VLPFZ"))
    place("REY_PLL_ROSC", "xrosc", 100, y - 140, ROSC_PINS,
          wired=("VCTRL", "CK"))
    place("REY_PLL_DIVN", "xdivn", 650, y - 200, DIVN_PINS,
          wired=("CK", "CK_FB"))
    pin = sh.pin
    run("UP", UP, pin("xpfd", "UP"), pin("xcp", "UP"))
    run("DN_N", DOWN, pin("xpfd", "DN_N"), pin("xcp", "DN_N"))
    #- VCTRL: charge pump to oscillator, the filter's R on a branch down
    (x1, y1), (x2, y2) = pin("xcp", "VCTRL"), pin("xrosc", "VCTRL")
    assert y1 == y2, "VCTRL is drawn straight"
    xt = x1 + 100
    sh.path((x1, y1), (xt, y1), (x2, y2))
    xl, yl = pin("xlpf", "VCTRL")
    run("VCTRL", RIGHT, (xt, y1), (xt, yl), (xl, yl))
    #- VLPFZ: the filter's zero, C1 and the kick, inside that branch
    (x1, y1), (xl, yl) = pin("xcp", "VLPFZ"), pin("xlpf", "VLPFZ")
    run("VLPFZ", LEFT, (x1, y1), (xt - 50, y1), (xt - 50, yl), (xl, yl),
        at=1)
    run("CK", UP, pin("xrosc", "CK"), pin("xdivn", "CK"))
    #- CK_FB: out of the divider and back round under everything
    (x1, y1), (x2, y2) = pin("xdivn", "CK_FB"), pin("xpfd", "CK_FB")
    xr, yb, xw = x1 + 120, y + 450, x2 - 150
    run("CK_FB", RIGHT, (x1, y1), (xr, y1), (xr, yb), (xw, yb), (xw, y2),
        (x2, y2), at=1)
    return sh


def main():
    subs = {}
    for blk in BLOCKS:
        s = columns(blk)
        s.write(outdir)
        subs[s.cell] = s
    s = cp()
    s.write(outdir)
    subs[s.cell] = s
    top(subs).write(outdir)


if __name__ == "__main__":
    logging.basicConfig(level=logging.INFO, format="%(message)s")
    main()
