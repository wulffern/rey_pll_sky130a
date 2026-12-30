#!/usr/bin/env python3
"""Draw REY_PLL_ROSC and its blocks: a current starved ring oscillator.

Usage: python3 py/gen_rosc.py design/REY_PLL_SKY130A

  REY_PLL_ROSC       the three blocks below
  REY_PLL_ROSC_BIAS  a Vgs/R source: MN1, its follower MN2, the start-up and
                     the trimmed resistor. The current falls with temperature
                     the way the ring's swing does
  REY_PLL_ROSC_MIR   every pmos mirror of the oscillator in one array, so they
                     can share a centre in the layout, and the device on VCTRL
  REY_PLL_RING       the seven inverters and the output buffer
  REY_PLL_RINV       one inverter, with the pmos source on a pin of its own

The ring's supply, VS, is one net. A fixed current sets the lowest
frequency, and a tuned one goes through the device on VCTRL: the frequency
falls as VCTRL rises.

The instance names say where cicpy places the cells: the letters are the
column and the number the place in it, from the bottom.
"""
import os
import sys

from cicpy.eda.schgen import Sheet, box_symbol

outdir = sys.argv[1]
search = [os.path.join(outdir, "..")]
A, T, P = "REY_ATR_SKY130A/", "REY_TR_SKY130A/", "REY_PLL_SKY130A/"
VDD, VSS = "VDD_1V8", "VSS"
SUP = [(VDD, "in"), (VSS, "in")]
TRIM = [(f"TRIM{k}", "in") for k in range(3)]

N = 7                                   # stages, a prime number
#- the inverters in the ring's column: no ring node goes further than two
#- cells, and stage N-1 is beside the buffer it drives
FOLD = [6, 0, 5, 1, 4, 2, 3]
#- the mirror array, rows 1 to 8 of each column from the bottom. Every kind
#- has the same centre, in both directions:
#-   D  the diode on VBP          B  the mirror into the bias, VX
#-   F  the ring's fixed current  T  the tuned one, to the devices on VCTRL
ARRAY = dict(a="TFTDBTFT", b="TFTBDTFT", c="TFTBDTFT", d="TFTDBTFT")
DRAIN = dict(D="VBP", B="VX", F="VS")
#- the tuned current goes through two devices on VCTRL, so the frequency
#- falls evenly: a strong one for column a, which turns off first, and a
#- weak one, four in series, for b, c and d
TUNED = dict(a="NCA", b="NCB", c="NCB", d="NCB")

MIR = A + "REYATR_LVT_PCH_8C5F0.sym"
CTL = A + "REYATR_LVT_PCH_4C5F0.sym"
RES = A + "REYATR_RES_36C2F0.sym"
SW = A + "REYATR_NCH_4C1F2.sym"


def sheet(cell, pins, title):
    return Sheet(cell, pins, search=search, title=title)


def rinv():
    sh = sheet("REY_PLL_RINV", [("A", "in"), ("Y", "out"), ("VS", "in")] + SUP,
               "REY_PLL_RINV: an inverter of the ring, its supply on VS")
    #- the output at the bottom, both sources at the top
    sh.inst(T + "REYTR_PCHDL.sym", "xp0", -900, -420, D="VS", G="A", S="Y",
            B=VDD)
    sh.inst(T + "REYTR_NCHDL.sym", "xn0", -900, -200, D=VSS, G="A", S="Y",
            B=VSS)
    return sh


def ring(inv):
    sh = sheet("REY_PLL_RING", SUP + [("VS", "in"), ("CK", "out")],
               f"REY_PLL_RING: {N} inverters on VS, and the output buffer")
    sh.add_local(P + inv.cell + ".sym", inv)
    sh.text("Stage k: N<k-1> -> N<k>", -1450, -620)
    for i, k in enumerate(FOLD):
        sh.inst(P + inv.cell + ".sym", f"xring{i + 2}",
                -1250 + 420*(k % 4), -480 + 260*(k // 4),
                **{"A": f"N{(k - 1) % N}", "Y": f"N{k}", "VS": "VS",
                   VDD: VDD, VSS: VSS})
    sh.text("Output buffer", -1450, 40)
    #- the first one is small, since it loads the ring
    sh.inst(T + "REYTR_IVX1_CV.sym", "xring1", -1250, 160, A=f"N{N - 1}",
            Y="CKN", AVDD=VDD, AVSS=VSS)
    sh.inst(T + "REYTR_IVX4_CV.sym", "xring0", -950, 160, A="CKN", Y="CK",
            AVDD=VDD, AVSS=VSS)
    return sh


MIR_PINS = [(VDD, "in"), ("VCTRL", "in"), ("VG", "in"), ("VBP", "out"),
            ("VX", "out"), ("XST", "out"), ("VS", "out")]


def mirrors():
    sh = sheet("REY_PLL_ROSC_MIR", MIR_PINS,
               "REY_PLL_ROSC_MIR: the pmos mirrors, one array with one centre")
    n = {k: "".join(ARRAY.values()).count(k) for k in "DBFT"}
    sh.text(f"Units: {n['D']} in the diode on VBP, {n['B']} into the bias on "
            f"VX, {n['F']} fixed on VS, {n['T']} tuned. Drawn as they "
            "stand, bottom row to the left; dummies at both ends", -1450,
            -640, 0.3)
    step, y = 230, -500
    drain = lambda col, u: TUNED[col] if u == "T" else DRAIN[u]
    for c, (col, units) in enumerate(ARRAY.items()):
        for r in range(10):
            if 1 <= r <= 8:
                pins = dict(D=drain(col, units[r - 1]), G="VBP")
            else:
                pins = dict(D=VDD, G=VDD)
            sh.inst(MIR, f"xm{col}{r}", -1350 + step*r, y + 170*c, S=VDD,
                    B=VDD, **pins)
    y += 170*len(ARRAY)
    off = dict(D=VDD, G=VDD, S=VDD)
    on = lambda d, s: dict(D=d, G="VCTRL", S=s)
    for r, pins in enumerate((
            off, on("NCB1", "NCB"), on("NCB2", "NCB1"), on("NCB3", "NCB2"),
            on("VS", "NCB3"), on("VS", "NCA"), off, off, off)):
        sh.inst(CTL, f"xme{r}", -1350 + step*r, y, B=VDD, **pins)
    sh.inst(A + "REYATR_PCH_2C5F0.sym", "xme9", -1350 + step*9, y, D="XST",
            G="VG", S=VDD, B=VDD)
    sh.text("xme1 to xme4 and xme5 are the devices on VCTRL, xme9 the "
            "start-up pmos", -1450, y + 90, 0.3)
    return sh


BIAS_PINS = [(VSS, "in")] + TRIM + [("VBP", "out"), ("VX", "in"),
                                    ("XST", "in"), ("VG", "out")]


def bias():
    sh = sheet("REY_PLL_ROSC_BIAS", BIAS_PINS,
               "REY_PLL_ROSC_BIAS: I = Vgs(MN1) / R, without its mirrors")
    x, y = -1250, -480
    sh.text("MN2 (LVT) follows VX down to VG, so R carries Vgs(MN1)/R",
            -1450, y - 130, 0.3)
    sh.inst(A + "REYATR_NCH_2C5F0.sym", "xmn1", x, y, D="VX", G="VG", S=VSS,
            B=VSS)
    sh.inst(A + "REYATR_LVT_NCH_2C5F0.sym", "xmn2[3:0]", x + 300, y, D="VBP",
            G="VX", S="VG", B=VSS)
    sh.text("Start-up: while VG is low XST is high, and MS3 pulls VBP down "
            "into VG", x + 560, y - 130, 0.3)
    sh.inst(SW, "xms2[1:0]", x + 650, y, D="XST", G="VG", S=VSS, B=VSS)
    sh.inst(SW, "xms3", x + 950, y, D="VBP", G="XST", S="VG", B=VSS)
    y = -200
    sh.text("R in units of 15.3 kOhm: 38.3 fixed, then 7.65, 15.3 and 30.6, "
            "each shorted when its TRIM is high", -1450, y - 70, 0.3)
    chain = [("xrf0", "VG", "RFA"), ("xrf1", "RFA", "RF"),
             ("xrf2[1:0]", "RF", "RT0"), ("xrt0[1:0]", "RT0", "RT1"),
             ("xrt1", "RT1", "RT2"), ("xrt2a", "RT2", "RT2B"),
             ("xrt2b", "RT2B", VSS)]
    for i, (name, a, b) in enumerate(chain):
        sh.inst(RES, name, x + 300*i, y, P=a, N=b, B=VSS)
    for k, (a, b) in enumerate((("RT0", "RT1"), ("RT1", "RT2"),
                                ("RT2", VSS))):
        sh.inst(SW, f"xst{k}", x + 300*(3 + k), y + 160, D=a, G=f"TRIM{k}",
                S=b, B=VSS)
    return sh


ROSC_PINS = SUP + TRIM + [("VCTRL", "in"), ("CK", "out"), ("VBP", "out")]


def rosc(subs):
    sh = sheet("REY_PLL_ROSC", ROSC_PINS,
               "REY_PLL_ROSC: TRIM sets the bias, VCTRL steers a part of the "
               "ring's current (f falls as VCTRL rises)")
    for name, x in (("bias", -1150), ("mir", -600), ("ring", -50)):
        s = subs[name]
        ref = P + s.cell + ".sym"
        sh.add_local(ref, s)
        sh.inst(ref, "x" + name, x, -350, **{p: p for p, _ in s.pins})
    return sh


def main():
    subs = dict(bias=bias(), mir=mirrors())
    inv = rinv()
    subs["ring"] = ring(inv)
    for s in [inv] + list(subs.values()) + [rosc(subs)]:
        s.write(outdir)


if __name__ == "__main__":
    main()
