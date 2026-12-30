"""REY_PLL: the top, as a cicpy sidecar.

    bias            | divider | phase detector |
    ----------------|         |  and control   | loop
    mirrors | ring  |---------|----------------| filter
            |       |  charge pump             |

The phase detector and the control logic are one block of the layout,
REY_PLL_PFDC: `dissolve` opens the two in the schematic, and the group names
of their instances say where the cells go. The oscillator is opened too, to
place its three blocks one by one. This level places the blocks and draws
only what runs between them, and every path is anchored to a pin or an edge
of a block, never to a coordinate.

Layers (cicpy names):

    under the blocks          M3 lines: VCTRL, VLPFZ and VBP
    between bias and mirrors  M3 lines, a net each; both have their pins
                              on M5 there
    between pump and logic    M3 lines, M4 down from the logic, and the
                              pump's own layer into the pump
    over the blocks           M5 to the pins at the top edge
    supplies                  two rings round the whole that lie on each
                              other, VDD_1V8 on M2 and VSS on M3. VSS comes
                              to its ring on M4, over the lines
"""
from cicpy.core.path import pin, landing, PITCH
from cicpy.core.rect import Rect
from cicpy.sidecar import SidecarCell, Block, Stack

#- the blocks, as instances of the top
MIR, BIAS, RING = "xblk_mir", "xblk_bias", "xblk_ring"
DIVN, PFDC, CP, LPF = "xblk_divn", "xblk_pfdc", "xblk_cp", "xblk_lpf"

#- vias: two cuts side by side, or on top of each other where the pins of
#- the logic stand close, or four for the supplies
TWO, TALL, FOUR = "2cuts,1vcuts", "1cuts,2vcuts", "2cuts,2vcuts"

#- in pitches: between two blocks whose wells stand past their boxes, and
#- the two channels. Between the ring and the divider there is a lane for
#- VBP and one for VSS
GAP, LANES = 2.75, 10
OVER_MIR, OVER_PUMP = 9.5, 11

#- the three lines under the pump, counted down from its rail, and the room
#- under the mirrors, which have only VCTRL's there
LOW_VBP, LOW_VLPFZ, LOW_VCTRL = 1, 2.5, 4
UNDER_MIR = 1.3

#- how many normal wires wide a supply strap is
WIDE = 3

#- the pins of the tile: the logic's own, and the bias's TRIM
PINS = [("CK_REF", PFDC), ("PWRUP_1V8", PFDC), ("OLL", PFDC),
        ("OLH", PFDC)] + [(f"CKO{k}", DIVN) for k in range(7)]
TRIMS = ("TRIM0", "TRIM1", "TRIM2")


class _Cell(Stack):
    "A finished cell."
    fill = False


class REY_PLL(SidecarCell):
    dissolve = ("xrosc", "xpfd", "xctrl")

    class blk_mir(_Cell):
        "REY_PLL_ROSC_MIR, every mirror of the oscillator."
        match = "^xmir$"

    class blk_bias(_Cell):
        "REY_PLL_ROSC_BIAS, the rest of the bias."
        match = "^xbias$"

    class blk_ring(_Cell):
        "REY_PLL_RING, the inverters of the oscillator and its buffer."
        match = "^xring$"

    class blk_divn(_Cell):
        "REY_PLL_DIVN, the divider."
        match = "^xdivn$"

    class blk_pfdc(Block):
        "The phase detector and the control logic."
        cell = "REY_PLL_PFDC"
        groups = ["xpfda", "xpfdb"]

    class blk_cp(_Cell):
        "REY_PLL_CP, the charge pump."
        match = "^xcp$"

    class blk_lpf(_Cell):
        "REY_PLL_LPF, eight RCU cells."
        match = "^xlpf$"

    rows = [[blk_mir, blk_ring, blk_cp],
            [blk_bias, blk_divn, blk_pfdc, blk_lpf]]
    supplies = []
    routes = []

    @property
    def paths(self):
        """Every wire between the blocks, in the order it is drawn."""
        return (self.oscillator() + self.pump() + self.loop() + self.clock()
                + self.rails() + self.pins())

    @staticmethod
    def wire(net, start, stop, steps, at=None, options=TWO, wide=None):
        d = dict(net=net, start=start, stop=stop, options=options, steps=steps)
        if wide:
            d["wide"] = wide
        if at:
            d["at"] = at
        return d

    def oscillator(self):
        """The four nets of the bias and VS, each on a line of its own over
        the mirrors."""
        line = lambda k: pin(MIR, "VDD_1V8", "y2") + k * PITCH
        out = [self.wire(net, (MIR, net), (BIAS, net), [
                   ("movey", line(k)), ("down", "M3"),
                   ("movex", pin(BIAS, net, "x")), ("up", "M5"),
                   ("movey", pin(BIAS, net, "y")), ("end",)])
               for net, k in (("VBP", 1.5), ("VX", 3), ("XST", 4.5),
                              ("VG", 6))]
        out.append(self.wire("VS", (MIR, "VS"), (RING, "VS"), [
            ("movey", line(7.5)), ("down", "M3"),
            ("movex", pin(RING, "VS", "x")), ("up", "M4"),
            ("movey", pin(RING, "VS", "y")), ("end",)]))
        return out

    def pump(self):
        """The nets between the logic and the pump. Down from the logic's
        edge on M4 to a line of the net's own, along it on M3, and into the
        pump on the layer of its pin there."""
        line = lambda k: pin(CP, "VDD_1V8", "y2") + k * PITCH
        out = []
        for net, k, lay in (("VLO", 1.5, "M4"), ("DN_N", 3, "M5"),
                            ("VHI_N", 4.5, "M4"), ("KICK", 6, "M5"),
                            ("UP", 7.5, "M5")):
            out.append(self.wire(net, (PFDC, net), (CP, net), [
                ("movey", line(k)), ("down", "M3"),
                ("movex", pin(CP, net, "x")), ("up", lay),
                ("movey", pin(CP, net, "y")), ("end",)], options=TALL))
        out.append(self.wire("CK_FB", (DIVN, "CK_FB"), (PFDC, "CK_FB"), [
            ("movey", line(9)), ("down", "M3"),
            ("movex", pin(PFDC, "CK_FB", "x")), ("up", "M4"),
            ("movey", pin(PFDC, "CK_FB", "y")), ("end",)], options=TALL))
        return out

    def loop(self):
        """VCTRL, VLPFZ and VBP, a line each under the blocks, VCTRL lowest
        since it goes under the mirrors too. The filter has VCTRL at its left
        side and VLPFZ at its right. VBP comes down between the ring and the
        pump."""
        low = lambda k: pin(CP, "VSS", "y1") - k * PITCH
        lane = pin(CP, "VSS", "x1") - 5.5 * PITCH
        line = pin(MIR, "VDD_1V8", "y2") + 1.5 * PITCH
        return [
            self.wire("VLPFZ", (CP, "VLPFZ"), (LPF, "VLPFZ"), [
                ("movey", low(LOW_VLPFZ)), ("down", "M3"),
                ("movex", pin(LPF, "VLPFZ", "x")), ("up", "M5"),
                ("movey", pin(LPF, "VLPFZ", "y1") + PITCH), ("end",)]),
            self.wire("VCTRL", (CP, "VCTRL"), (LPF, "VCTRL"), [
                ("movey", low(LOW_VCTRL)), ("down", "M3"),
                ("movex", pin(LPF, "VCTRL", "x")), ("up", "M5"),
                ("movey", pin(LPF, "VCTRL", "y1") + PITCH), ("end",)]),
            self.wire("VCTRL", (MIR, "VCTRL"), (CP, "VCTRL"), [
                ("movey", low(LOW_VCTRL)), ("down", "M3"),
                ("movex", pin(CP, "VCTRL", "x")), ("up", "M5"), ("end",)]),
            self.wire("VBP", (BIAS, "VBP"), (CP, "VBP"), [
                ("movey", line), ("down", "M3"), ("movex", lane),
                ("up", "M4"), ("movey", low(LOW_VBP)), ("down", "M3"),
                ("movex", pin(CP, "VBP", "x")), ("up", "M5"), ("end",)]),
        ]

    def clock(self):
        "CK, straight across from the ring and up into the divider."
        return [self.wire("CK", (RING, "CK"), (DIVN, "CK"), [
            ("movex", pin(DIVN, "CK", "x")), ("up", "M4"),
            ("movey", pin(DIVN, "CK", "y")), ("end",)])]

    def rails(self):
        """The supplies of the blocks to the two rings, three wires wide."""
        out = []
        vdd, vss = "VDD_1V8", "VSS"

        def along(blk, net, n):
            "n places along a rail, the outer two in from its ends"
            a, b = pin(blk, net, "x1"), pin(blk, net, "x2")
            ends = [a + 2.5 * PITCH, b - 2.5 * PITCH]
            return ends[:1] + ([pin(blk, net, "x")] if n > 2 else []) + ends[1:]

        def ground(blk, to, x, **more):
            "from a rail to the ring on M4"
            axis = "x" if to == "l" else "y"
            return self.wire(vss, (blk, vss), f"ring_{to}_{vss}",
                             [("movex", x), ("up", "M4"),
                              ("move" + axis, landing(axis)), ("down", "M3")],
                             options=FOUR, wide=WIDE, **more)

        for blk in (RING, CP):
            out += [ground(blk, "b", x) for x in along(blk, vss, 3)]
        for blk in (DIVN, PFDC):
            for x in along(blk, vdd, 3):
                out.append(self.wire(vdd, (blk, vdd), f"ring_t_{vdd}",
                                     [("movex", x), ("movey", landing("y")),
                                      ("end",)], wide=WIDE))
        #- the bias's VSS and the mirrors' VDD_1V8 out to the left, and the
        #- mirrors' on to the ring beside them
        out.append(ground(BIAS, "l", pin(BIAS, vss, "x1") + 2.5 * PITCH))
        out.append(self.wire(vdd, (MIR, vdd), f"ring_l_{vdd}",
                             [("movex", landing("x")), ("end",)], at="w",
                             wide=WIDE))
        out.append(self.wire(vdd, (MIR, vdd), (RING, vdd),
                             [("movex", pin(RING, vdd, "x")), ("end",)],
                             at="e", wide=WIDE))
        #- the divider's VSS down in the gap beside the pump, and the phase
        #- detector's up beside the filter
        out.append(ground(DIVN, "b", pin(DIVN, vss, "x1") - 2 * PITCH, at="w"))
        out.append(ground(PFDC, "t", pin(PFDC, vss, "x2") + 1.4 * PITCH, at="e"))
        #- the pump's VDD_1V8 straight up over the logic, to the logic's
        for x in (pin(DIVN, "CKO0", "x") + 3.5 * PITCH,
                  pin(CP, "UP", "x") + 10 * PITCH):
            out.append(self.wire(vdd, (CP, vdd), (DIVN, vdd), [
                ("movex", x), ("up", "M5"),
                ("movey", pin(DIVN, vdd, "y")), ("down", "M2"),
                ("end",)], at="w", options=TALL, wide=2))
        #- the filter's rails, both M2, VDD_1V8 the upper one
        for x in along(LPF, vdd, 3):
            out.append(self.wire(vdd, (LPF, vdd), f"ring_t_{vdd}",
                                 [("movex", x), ("movey", landing("y")),
                                  ("end",)], wide=WIDE))
        #- clear of the risers from VDD_1V8 to the capacitors' plates
        inner = pin(LPF, vss, "x1") + 4.5 * PITCH
        out += [ground(LPF, "t", x) for x in [inner] + along(LPF, vss, 3)[1:]]
        return out

    def pins(self):
        """Every pin up to the top edge on M5, the layer of the pads. The
        logic's leave their block on M4, and TRIM goes up over the bias."""
        out = [self.wire(net, (blk, net), "ring_t_VSS",
                         [("up", "M5"), ("movey", landing("y"))],
                         options=TALL) for net, blk in PINS]
        for k, net in enumerate(TRIMS):
            out.append(self.wire(net, (BIAS, net), "ring_t_VSS", [
                ("up", "M3"),
                ("movex", pin(BIAS, net, "x") - (5 + 1.5 * k) * PITCH),
                ("up", "M5"), ("movey", landing("y"))], options=TALL))
        return out

    def place(self):
        """The floorplan: pairs of blocks, not rows."""
        super().place()
        P = PITCH.resolve("M3")
        mir, bias, ring, divn, pfdc, cp, lpf = (
            self.getInstanceFromInstanceName(n)
            for n in (MIR, BIAS, RING, DIVN, PFDC, CP, LPF))
        w = lambda i: int(i.x2 - i.x1)
        h = lambda i: int(i.y2 - i.y1)
        from cicpy.core.sidecarcell import sharedRing
        shared = sharedRing(self.log, divn.layoutcell, pfdc.layoutcell)
        low = (LOW_VCTRL - UNDER_MIR) * P
        top = int(max(h(mir) + OVER_MIR * P + h(bias),
                      low + h(cp) + OVER_PUMP * P + h(divn), h(lpf) + 3 * P))
        mir.moveTo(0, 0)
        bias.moveTo(0, top - h(bias))
        ring.moveTo(int(mir.x2 + 1.6 * GAP * P), h(mir) - h(ring))
        divn.moveTo(int(max(ring.x2 + LANES * P, bias.x2 + GAP * P)),
                    top - h(divn))
        pfdc.moveTo(int(divn.x2 - shared), top - h(pfdc))
        cp.moveTo(int(divn.x1), int(low))
        lpf.moveTo(int(pfdc.x2 + GAP * P), top - h(lpf))
        self.updateBoundingRect()

    def beforeRoute(self, layout):
        """The two supply rings, on each other, round the blocks."""
        layout.updateBoundingRect()
        #- VCTRL's line is inside them too
        low = int(PITCH.resolve("M3"))
        box = Rect("M1", layout.x1, layout.y1 - low, layout.width(),
                   layout.height() + low)
        layout.addRouteRingOnRect("M2", "VDD_1V8", box, "rtbl", widthmult=3)
        layout.addRouteRingOnRect("M3", "VSS", box, "rtbl", widthmult=3)
        super().beforeRoute(layout)

    def afterRoute(self, layout):
        """The ports, on the last piece of each pin's own wire, and the
        supplies on the left side of their rings."""
        super().afterRoute(layout)
        layout.updateBoundingRect()
        for net, layer in (("VSS", "M3"), ("VDD_1V8", "M2")):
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
