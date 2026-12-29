"""REY_PLL: the top, as a cicpy sidecar.

    ring, 7 stages | divider, buffer | PFD, control |
    ------------------------------------------------| loop filter
    bias                             | charge pump  |

The layout is not divided as the schematic is. `dissolve` opens the
schematic's blocks, and the group names of the instances say which block
of the layout they go to. The blocks have sidecars of their own. This level places them and draws only what runs between them,
and every path is anchored to a pin or an edge of a block, never to a
coordinate.

The blocks do not stand in rows: the pump is high and the logic over it
is low, the bias is low and the ring over it is high. So each pair has
the same height, and the filter fills the right side.

Layers (cicpy names):

    under the pump           M3 lines to the filter and to the bias
    between pump and logic   M3 lines, a net each; M4 down from the
                             logic, the pump's own layer into the pump
    between bias and pump    VBP and VCTRL up to the ring, on M4
    over the logic           M5 to the pins at the top edge, TRIM too
    supplies                 two rings round the whole that lie on each
                             other, VSS on M1 and VDD_1V8 on M2
"""
from cicpy.core.path import pin, landing, PITCH
from cicpy.core.rect import Rect
from cicpy.sidecar import SidecarCell, Block, Stack

#- the blocks, as instances of the top
RING, DIVB, PFDC = "xblk_ring", "xblk_divb", "xblk_pfdc"
BIAS, CP, LPF = "xblk_bias", "xblk_cp", "xblk_lpf"

#- vias: two cuts side by side, or on top of each other where the pins of
#- the logic stand close, or four for the supplies
TWO, TALL, FOUR = "2cuts,1vcuts", "1cuts,2vcuts", "2cuts,2vcuts"

#- in pitches: between two blocks whose wells stand past their boxes,
#- where both have an n-well at that edge, and the two channels
GAP, WELLGAP = 2.75, 4.25
OVER_PUMP, OVER_BIAS = 10, 9

#- how many normal wires wide a supply strap is
WIDE = 3

#- the pins of the tile: the logic's own, and the bias's TRIM
PINS = [("CK_REF", PFDC), ("PWRUP_1V8", PFDC), ("OLL", PFDC),
        ("OLH", PFDC)] + [(f"CKO{k}", DIVB) for k in range(5)]
TRIMS = ("TRIM0", "TRIM1", "TRIM2")


class REY_PLL(SidecarCell):
    dissolve = ("xrosc", "xdivn", "xpfd", "xctrl")

    class blk_ring(Block):
        "The seven stages of the oscillator."
        cell = "REY_PLL_RING"
        groups = ["xstg"]

    class blk_divb(Block):
        "The oscillator's output buffer and the divider."
        cell = "REY_PLL_DIVB"
        groups = ["xdiva", "xdivb"]

    class blk_pfdc(Block):
        "The phase detector and the control logic."
        cell = "REY_PLL_PFDC"
        groups = ["xpfda", "xpfdb"]

    class blk_bias(Stack):
        "REY_PLL_ROSC_BIAS, the bias of the ring, a finished cell."
        match = "^xbias$"
        fill = False

    class blk_cp(Stack):
        "REY_PLL_CP, the charge pump, a finished cell."
        match = "^xcp$"
        fill = False

    class blk_lpf(Stack):
        "REY_PLL_LPF, eight RCU cells, a finished cell."
        match = "^xlpf$"
        fill = False

    rows = [[blk_bias, blk_cp],
            [blk_ring, blk_divb, blk_pfdc, blk_lpf]]
    supplies = []
    routes = []

    @property
    def paths(self):
        """Every wire between the blocks, in the order it is drawn."""
        return (self.pump() + self.loop() + self.n6() + self.rails()
                + self.pins())

    @staticmethod
    def wire(net, start, stop, steps, at=None, options=TWO, wide=None):
        d = dict(net=net, start=start, stop=stop, options=options, steps=steps)
        if wide:
            d["wide"] = wide
        if at:
            d["at"] = at
        return d

    def pump(self):
        """The six nets between the logic and the pump. Down from the PFD's
        edge on M4 to a line of the net's own, along it on M3, and into the
        pump on the layer of its pin there. A net that goes on down on M4 or
        M3 has a line below the ones it would meet."""
        line = lambda net, k: pin(CP, "UP", "y2") + k * PITCH
        out = []
        for net, k, lay in (("DN_N", 1.5, "M4"), ("VHI_N", 4, "M3"),
                            ("VLO", 5.75, "M4"), ("UP", 6, "M5"),
                            ("KICK", 6, "M5")):
            #- M5 is free here, so a net that is M5 in the pump goes over
            #- to it at once and crosses there: one via, no line on M3
            steps = [("movey", line(net, k))]
            steps += [("up", "M5")] if lay == "M5" else [("down", "M3")]
            steps.append(("movex", pin(CP, net, "x")))
            if lay == "M4":
                steps.append(("up", lay))
            steps += [("movey", pin(CP, net, "y")), ("end",)]
            out.append(self.wire(net, (PFDC, net), (CP, net), steps, options=TALL))
        out.append(self.wire("CK_FB", (DIVB, "CK_FB"), (PFDC, "CK_FB"), [
            ("movey", line("CK_FB", 7.75)), ("down", "M3"),
            ("movex", pin(PFDC, "CK_FB", "x")), ("up", "M4"),
            ("movey", pin(PFDC, "CK_FB", "y")), ("end",)], options=TALL))
        return out

    def loop(self):
        """VCTRL, VLPFZ and VBP. The pump has them at its bottom edge, one
        line each under it: VLPFZ lowest, under the filter to its right
        side, then VCTRL to the filter's left side and VBP. VCTRL and VBP
        also go up between the bias and the pump, over the bias, and into
        the ring from below."""
        low = lambda net, k: pin(CP, net, "y1") + k * PITCH
        lane = lambda k: pin(CP, "VSS", "x1") - k * PITCH
        over = lambda k: pin(RING, "VSS", "y1") - k * PITCH
        return [
            self.wire("VLPFZ", (CP, "VLPFZ"), (LPF, "VLPFZ"), [
                ("movey", low("VLPFZ", 0.5)), ("down", "M3"),
                ("movex", pin(LPF, "VLPFZ", "x")), ("up", "M5"),
                ("movey", pin(LPF, "VLPFZ", "y1") + PITCH), ("end",)]),
            self.wire("VCTRL", (CP, "VCTRL"), (LPF, "VCTRL"), [
                ("movey", low("VCTRL", 1.75)), ("down", "M3"),
                ("movex", pin(LPF, "VCTRL", "x")), ("up", "M5"),
                ("movey", pin(LPF, "VCTRL", "y1") + PITCH), ("end",)]),
            self.wire("VCTRL", (RING, "VCTRL"), (CP, "VCTRL"), [
                ("movey", over(1.5)), ("down", "M3"), ("movex", lane(1)),
                ("up", "M4"), ("movey", low("VCTRL", 1.75)), ("down", "M3"),
                ("movex", pin(CP, "VCTRL", "x")), ("up", "M5"), ("end",)]),
            self.wire("VBP", (RING, "VBP"), (CP, "VBP"), [
                ("movey", over(3)), ("down", "M3"), ("movex", lane(2.75)),
                ("up", "M4"), ("movey", low("VBP", 3)), ("down", "M3"),
                ("movex", pin(CP, "VBP", "x")), ("up", "M5"), ("end",)]),
            self.wire("VBP", (BIAS, "VBP"), (CP, "VBP"), [
                ("movex", lane(2.75)), ("up", "M4"),
                ("movey", low("VBP", 3)), ("down", "M3"),
                ("movex", pin(CP, "VBP", "x")), ("up", "M5"), ("end",)],
               at="e"),
        ]

    def n6(self):
        """The ring's last node into its buffer, in the gap between them."""
        return [self.wire("N6", (RING, "N6"), (DIVB, "N6"), [
            ("movex", pin(DIVB, "N6", "x1") - 1.4 * PITCH), ("up", "M4"),
            ("movey", pin(DIVB, "N6", "y")), ("down", "M3"),
            ("movex", pin(DIVB, "N6", "x")), ("end",)])]

    def rails(self):
        """Each block's rails to the two rings, every quarter of the way
        along a rail, three wires wide."""
        out = []
        vdd, vss = "VDD_1V8", "VSS"

        def along(blk, net, n):
            "n places along a rail, the outer two in from its ends"
            a, b = pin(blk, net, "x1"), pin(blk, net, "x2")
            ends = [a + 2.5 * PITCH, b - 2.5 * PITCH]
            return ends[:1] + ([pin(blk, net, "x")] if n > 2 else []) + ends[1:]

        for blk in (BIAS, CP):
            for x in along(blk, vss, 3):
                out.append(self.wire(vss, (blk, vss), f"ring_b_{vss}",
                              [("movex", x), ("movey", landing("y")),
                               ("end",)], wide=WIDE))
        for blk in (RING, DIVB, PFDC):
            for x in along(blk, vdd, 3):
                out.append(self.wire(vdd, (blk, vdd), f"ring_t_{vdd}",
                              [("movex", x), ("up", "M2"),
                               ("movey", landing("y")), ("end",)],
                              options=FOUR, wide=WIDE))
        #- the ring's VSS and the bias's VDD_1V8 out to the left
        out.append(self.wire(vss, (RING, vss), f"ring_l_{vss}",
                      [("movex", landing("x")), ("end",)], at="w", wide=WIDE))
        out.append(self.wire(vdd, (BIAS, vdd), f"ring_l_{vdd}",
                      [("movex", pin(BIAS, vdd, "x1") + 2.5 * PITCH),
                       ("up", "M2"), ("movex", landing("x")), ("end",)],
                      options=FOUR, wide=WIDE))
        #- the logic's VSS to the ring's, in the gap between them, and up
        #- beside the filter
        out.append(self.wire(vss, (DIVB, vss), (RING, vss), [
            ("movex", pin(DIVB, vss, "x1") - 1.4 * PITCH),
            ("movey", pin(RING, vss, "y")),
            ("movex", pin(RING, vss, "x2")), ("end",)], at="w", wide=2))
        out.append(self.wire(vss, (PFDC, vss), f"ring_t_{vss}", [
            ("movex", pin(PFDC, vss, "x2") + 1.4 * PITCH),
            ("movey", landing("y")), ("end",)], at="e", wide=2))
        #- the pump's VDD_1V8 straight up over the logic, to the logic's: at
        #- the pump's left end, and to the right of the logic's last pin, where
        #- it stands close to a tie to the ring and needs the narrow vias
        for x, cuts in ((pin(CP, vdd, "x1") + 1.4 * PITCH, TWO),
                        (pin(PFDC, "OLL", "x") + 2 * PITCH, TALL)):
            out.append(self.wire(vdd, (CP, vdd), (PFDC, vdd), [
                ("movex", x), ("up", "M5"),
                ("movey", pin(PFDC, vdd, "y")), ("down", "M1"),
                ("end",)], at="w", options=cuts, wide=2))
        #- the filter's rails, both M2, VDD_1V8 the upper one
        for x in along(LPF, vdd, 3):
            out.append(self.wire(vdd, (LPF, vdd), f"ring_t_{vdd}",
                          [("movex", x), ("movey", landing("y")), ("end",)],
                          wide=WIDE))
            out.append(self.wire(vss, (LPF, vss), f"ring_t_{vss}",
                          [("movex", x), ("down", "M1"),
                           ("movey", landing("y")), ("end",)],
                          options=FOUR, wide=WIDE))
        return out

    def pins(self):
        """Every pin up to the top edge on M5, the layer of the pads. The
        logic's leave their block on M4. TRIM goes up out of the bias on M4,
        under the ring to the logic, and up over the divider: M5 is empty
        there, and the seven stages of the ring stay equal."""
        out = []
        for net, blk in PINS:
            out.append(self.wire(net, (blk, net), "ring_t_VSS",
                          [("up", "M5"), ("movey", landing("y"))], options=TALL))
        for k, net in enumerate(TRIMS):
            out.append(self.wire(net, (BIAS, net), "ring_t_VSS", [
                ("up", "M3"), ("movex", pin(BIAS, net, "x") - (5 + 1.5 * k) * PITCH),
                ("up", "M4"), ("movey", pin(RING, "VSS", "y1") - (4.5 + 1.5 * k) * PITCH),
                ("down", "M3"),
                ("movex", pin(DIVB, "CKO0", "x") + (5 + 2 * k) * PITCH),
                ("up", "M5"), ("movey", landing("y"))], options=TALL))
        return out

    def place(self):
        """The floorplan: pairs of blocks, not rows."""
        super().place()
        P = PITCH.resolve("M3")
        bias, cp, ring, divb, pfdc, lpf = (
            self.getInstanceFromInstanceName(n)
            for n in (BIAS, CP, RING, DIVB, PFDC, LPF))
        w = lambda i: int(i.x2 - i.x1)
        h = lambda i: int(i.y2 - i.y1)
        bias.moveTo(0, 0)
        cp.moveTo(int(bias.x2 + WELLGAP * P), 0)
        #- the logic blocks share a guard ring
        from cicpy.core.sidecarcell import sharedRing
        own = lambda i: i.layoutcell
        shared = sharedRing(self.log, own(divb), own(pfdc))
        top = max(cp.y2 + OVER_PUMP * P + h(pfdc),
                  bias.y2 + OVER_BIAS * P + h(ring), h(lpf) + 3 * P)
        top = int(top)
        ring.moveTo(0, top - h(ring))
        divb.moveTo(int(ring.x2 + GAP * P), top - h(divb))
        pfdc.moveTo(int(divb.x2 - shared), top - h(pfdc))
        lpf.moveTo(int(max(cp.x2, pfdc.x2) + GAP * P), top - h(lpf))
        self.updateBoundingRect()

    def beforeRoute(self, layout):
        """The two supply rings, on each other, round the blocks."""
        layout.updateBoundingRect()
        box = Rect("M1", layout.x1, layout.y1, layout.width(), layout.height())
        layout.addRouteRingOnRect("M1", "VSS", box, "rtbl", widthmult=3)
        layout.addRouteRingOnRect("M2", "VDD_1V8", box, "rtbl", widthmult=3)
        super().beforeRoute(layout)

    def afterRoute(self, layout):
        """The ports, on the last piece of each pin's own wire, and the
        supplies on the left side of their rings."""
        super().afterRoute(layout)
        layout.updateBoundingRect()
        for net, layer in (("VSS", "M1"), ("VDD_1V8", "M2")):
            side = layout.named_rects[f"ring_l_{net}"]
            layout.updatePort(net, Rect(layer, side.x1, side.y1, side.width(),
                                        side.height()), routeLayer=layer)
        for net in [n for n, _ in PINS] + list(TRIMS):
            wires = [r for p in layout.children if p.isRoute() and p.net == net
                     for r in p.children if r.isRect() and r.layer == "M5"]
            r = max(wires, key=lambda q: (q.y2, q.height()))
            w = r.width()
            up = Rect("M5", r.x1, r.y1, w, int(layout.y2 - r.y1))
            up.net = net
            layout.add(up)
            layout.updatePort(net, Rect("M5", r.x1, int(layout.y2 - w), w, w),
                              routeLayer="M5")
