"""REY_PLL_ROSC_MIR: every mirror of the oscillator, in one array.

Four columns of eight equal units, and each mirror has the same centre
point as the others, in both directions:

    row 9   -  -  -  -      -  dummies, off
    row 8   T  T  T  T      D  the diode on VBP
    row 7   F  F  F  F      B  the mirror into the bias, VX
    row 6   T  T  T  T      F  the fixed current of the ring, VS
    row 5   B  D  D  B      T  the tuned current, NCA and NCB
    row 4   D  B  B  D
    row 3   T  T  T  T
    row 2   F  F  F  F
    row 1   T  T  T  T
    row 0   -  -  -  -

The fifth column is the devices on VCTRL. xme5 takes the tuned current of
the first column, NCA, and turns off first. xme1 to xme4, in series, are weak
and take that of the other three, NCB, so the frequency falls evenly over the
range of VCTRL. xme9 is the start-up pmos of the bias, the rest is dummies.
"""
from cicpy.core.path import pin, PITCH
from cicpy.sidecar import SidecarCell, Stack


class _Col(Stack):
    """One column. The gates are one straight strip on M1, and each drain
    net has a lane of its own on M2, straight up over the other drains."""
    group = "pmos"
    fill = False
    blocked = [("VDD_1V8", "sources and bulks; the guard carries it")]
    #- net: (its rows, its lane, counted in pitches from the middle)
    lanes = {}

    @property
    def order(self):
        return [f"xm{self.__name__}{k}" for k in range(10)]

    @property
    def paths(self):
        u = f"xm{self.__name__}"
        out = [dict(net="VBP", start=(u + "1", "VBP"), stop=(u + "8", "VBP"),
                    steps=[("movey", pin(u + "8", "VBP", "y")), ("end",)])]
        for net, (rows, lane) in self.lanes.items():
            x = pin(f"{u}{rows[0]}", net, "x") + lane * PITCH
            out += [dict(net=net, start=(f"{u}{a}", net), stop=(f"{u}{b}", net),
                         options="1cuts,2vcuts",
                         steps=[("movex", x), ("up", "M2"),
                                ("movey", pin(f"{u}{b}", net, "y")),
                                ("down", "M1"), ("end",)])
                    for a, b in zip(rows, rows[1:])]
        return out

    def beforeRoute(self, entry):
        "The dummies are off: their drains and gates to the guard ring."
        self.layout.addPowerGuardConnection(
            "VDD_1V8", f"^xm{self.name}[09]$", terminals=("D",))

    def afterPorts(self, entry):
        lanes_up(self.layout, self.lanes)


def lanes_up(layout, nets):
    """The top of each net's own wire is the port, so the wire to the channel
    goes straight on from it."""
    for net in nets:
        wires = [r for q in layout.children
                 if q.isRoute() and q.net == net for r in q.children
                 if r.isRect() and r.layer == "M2" and r.height() > r.width()]
        top = max(wires, key=lambda r: r.y2)
        layout.updatePort(net, top.getCopy(), routeLayer="M2")


class REY_PLL_ROSC_MIR(SidecarCell):

    class a(_Col):
        match = r"^xma\d$"
        lanes = {"NCA": ((1, 3, 6, 8), -2), "VS": ((2, 7), 0)}

    class b(_Col):
        match = r"^xmb\d$"
        lanes = {"NCB": ((1, 3, 6, 8), -2), "VS": ((2, 7), 0)}

    class c(_Col):
        match = r"^xmc\d$"
        lanes = {"NCB": ((1, 3, 6, 8), -2), "VS": ((2, 7), 0)}

    class d(_Col):
        match = r"^xmd\d$"
        lanes = {"NCB": ((1, 3, 6, 8), -2), "VS": ((2, 7), 0)}

    class e(Stack):
        "The devices on VCTRL, and the start-up pmos on top."
        match = r"^xme\d$"
        group = "pmos"
        fill = False
        order = [f"xme{k}" for k in range(10)]
        blocked = [("VDD_1V8", "sources and bulks; the guard carries it")]

        def beforeRoute(self, entry):
            self.layout.addPowerGuardConnection("VDD_1V8", "^xme[0678]$",
                                                terminals=("D",))

        def afterPorts(self, entry):
            lanes_up(self.layout, ("NCA", "NCB", "VS"))

        @property
        def paths(self):
            """The gates on M1. On M2, the chain in the middle of the drains,
            and VS on up from its end. NCA and NCB on the left, from the M1
            that joins the two sources of a device."""
            top = pin("xme9", "XST", "y") + 3 * PITCH
            mid = pin("xme4", "VS", "x")
            loop = pin("xme5", "VS", "x") - 2.7 * PITCH
            chain = [dict(net=n, start=(a, n), stop=(b, n),
                          options="2cuts,1vcuts",
                          steps=[("movex", mid), ("up", "M2"),
                                 ("movey", pin(b, n, "y")), ("down", "M1"),
                                 ("end",)])
                     for n, a, b in (("NCB1", "xme1", "xme2"),
                                     ("NCB2", "xme2", "xme3"),
                                     ("NCB3", "xme3", "xme4"),
                                     ("VS", "xme4", "xme5"))]
            up = [dict(net="VS", start=("xme5", "VS"), stop=("xme5", "VS"),
                       options="2cuts,1vcuts",
                       #- a little to the left, clear of XST's via on top
                       steps=[("movex", mid), ("up", "M2"),
                              ("movex", pin("xme4", "VS", "x") - 0.9 * PITCH),
                              ("movey", top)])]
            up += [dict(net=n, start=(a, n), stop=(a, n),
                        options="1cuts,2vcuts",
                        steps=[("movex", loop),
                               ("movey", pin(a, n, "y") + 2.5 * PITCH),
                               ("up", "M2"), ("movex", lane), ("movey", top)])
                   for n, a, lane in (
                       ("NCA", "xme5", loop),
                       ("NCB", "xme1",
                        pin("xme5", "VS", "x") - 4.2 * PITCH))]
            gates = [dict(net="VCTRL", start=("xme1", "VCTRL"),
                          stop=("xme5", "VCTRL"),
                          steps=[("movey", pin("xme5", "VCTRL", "y")),
                                 ("end",)])]
            return gates + chain + up

    rows = [[a, b, c, d, e]]
    supplies = [{"net": "VDD_1V8", "ring": "t", "strap": "top",
                 "pin_strap": True, "straps": ["M2"],
                 "port": "M2"}]
    channel = 14 * PITCH
    routes = [{"net": "VBP", "track": 0}, {"net": "VX", "track": 2},
              {"net": "VS", "track": 4}, {"net": "NCB", "track": 6},
              {"net": "NCA", "track": 8}]

    def afterRoute(self, layout):
        """The nets to the bias and the ring, up to the top edge, and VCTRL
        down from its gates. And metal over the guard rings: they carry the
        current of the sources, and locali alone would lose 25 mV."""
        super().afterRoute(layout)
        layout.addGuardStraps("VDD_1V8")
        step = PITCH.resolve("M5")
        for net, k in (("VBP", 0), ("VX", 5), ("VS", 12)):
            layout.promoteRailPort(net, "top", "M5", center=True,
                                   offset=k * step)
        #- XST beside VS's wire, and VG to the side of XST
        gate = layout.getInstanceFromInstanceName("xe").instancePorts["VG"]
        layout.promoteInstancePort("XST", "^xe$", "top", "M4",
                                   offset=step)
        layout.promoteInstancePort("VG", "^xe$", "top", "M5",
                                   jog=("M1", gate.get().centerX() + 1.5 * step))
        layout.promoteInstancePort("VCTRL", "^xe$", "bottom", "M5")
