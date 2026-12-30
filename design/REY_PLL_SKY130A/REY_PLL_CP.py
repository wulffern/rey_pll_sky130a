"""REY_PLL_CP: the charge pump, three columns side by side.

    k                n                       p  (n-well)
                                             xp4  VCTRL park high
                     xn3  the UP switch      xp3  the DN switch
                     xn2  the sink           xp2  the source
    xk1 park low     xn1  its reference      xp1  its reference
    xk0 the kick     xn0  a switch, on       xp0  a switch, on

The two devices of a mirror are neighbours, and each has its own switch on
the far side, so the pairs look alike. No coordinates here.
"""
from cicpy.core.path import pin, PITCH
from cicpy.sidecar import SidecarCell, Stack


class _Col(Stack):
    """A column with wires of its own. The channel takes the nets in `up`
    from the top of these wires, on the layer they are on."""
    fill = False
    up = {}

    def afterPorts(self, entry):
        for net, layer in self.up.items():
            wires = [r for q in self.layout.children
                     if q.isRoute() and q.net == net for r in q.children
                     if r.isRect() and r.layer == layer
                     and r.height() > r.width()]
            top = max(wires, key=lambda r: r.y2)
            self.layout.updatePort(net, top.getCopy(), routeLayer=layer)


class REY_PLL_CP(SidecarCell):

    class k(Stack):
        "The two big nmos, only used at power up and open loop."
        match = r"^xk\d$"
        group = "nmos"
        fill = False
        order = ["xk0", "xk1"]
        blocked = [("VSS", "sources and bulks; the guard carries it")]

    class n(_Col):
        match = r"^xn\d$"
        group = "nmos"
        up = {"VBN": "M2"}
        order = ["xn0", "xn1", "xn2", "xn3"]
        blocked = [("VSS", "sources and bulks; the guard carries it")]

        @property
        def paths(self):
            "VBN: the two gates on M1, and up on M2 to the right of UP's gate."
            return [
                dict(net="VBN", start=("xn2", "VBN"), stop=("xn1", "VBN"),
                     steps=[("movey", pin("xn1", "VBN", "y"))]),
                dict(net="VBN", start=("xn2", "VBN"), stop=("xn1", "VBN"),
                     options="1cuts,2vcuts",
                     steps=[("up", "M2"),
                            ("movex", pin("xn2", "VBN", "x") + 1.6 * PITCH),
                            ("movey", pin("xn3", "UP", "y") + 4 * PITCH)])]

    class p(_Col):
        match = r"^xp\d$"
        group = "pmos"
        up = {"VCTRL": "M4", "VBN": "M2"}
        #- the n-well against the nmos guard ring
        xspace = 3.5 * PITCH
        order = ["xp0", "xp1", "xp2", "xp3", "xp4"]
        blocked = [("VDD_1V8", "sources and bulks; the guard carries it")]

        @property
        def paths(self):
            """A layer or a side for each: VPS on M2 in the middle of the
            drains, VCTRL there on M4, and VBN on M2 out to the left, since
            the pins of the gates leave on the right. Flat vias."""
            flat = "2cuts,1vcuts"
            return [
                dict(net="VPS", start=("xp2", "VPS"), stop=("xp3", "VPS"),
                     options=flat,
                     steps=[("movex", pin("xp3", "VPS", "x")), ("up", "M2"),
                            #- round VCTRL's vias
                            ("movex", pin("xp3", "VPS", "x") - 1.4 * PITCH),
                            ("movey", pin("xp3", "VPS", "y")),
                            ("movex", pin("xp3", "VPS", "x")),
                            ("down", "M1"), ("end",)]),
                dict(net="VCTRL", start=("xp2", "VCTRL"),
                     stop=("xp4", "VCTRL"), options=flat,
                     steps=[("up", "M4"), ("movey", pin("xp4", "VCTRL", "y")),
                            ("down", "M1"), ("end",)]),
                dict(net="VBN", start=("xp1", "VBN"), stop=("xp1", "VBN"),
                     options=flat,
                     steps=[("up", "M2"),
                            ("movex", pin("xp1", "VBN", "x") - 4 * PITCH),
                            ("movey", pin("xp4", "VCTRL", "y") + 3 * PITCH)])]

    rows = [[k, n, p]]
    supplies = [
        {"net": "VDD_1V8", "ring": "t", "strap": "top",
         "straps": ["M2"],
         "port": "M2"},
        {"net": "VSS", "ring": "b", "strap": "bottom",
         "straps": ["M2"],
         "port": "M2"},
    ]
    channel = 7 * PITCH
    routes = [{"net": "VCTRL", "track": 0, "drops": [[p, "M4", "center"]]},
              {"net": "VBN", "track": 2}]

    def beforeRoute(self, layout):
        """The supplies from the columns that have them on their guard
        rings. The two switches that are always on have their gate on the
        other supply: those go over the column to the other rail."""
        super().beforeRoute(layout)
        layout.addPowerConnection("VDD_1V8", "^xp$", "top")
        layout.addPowerConnection("VSS", "^x[kn]$", "bottom")
        layout.addRailConnection("VDD_1V8", "^xn$", "t", "M4")
        layout.addRailConnection("VSS", "^xp$", "b", "M2")

    def afterRoute(self, layout):
        """The ports at the edges. From the logic above: a layer each for
        the two gates that stand over each other in a column. The bias and
        the filter are reached from below."""
        super().afterRoute(layout)
        for net, inst, side, layer in (
                ("KICK", "xk", "top", "M5"), ("VLO", "xk", "top", "M4"),
                ("VHI_N", "xp", "top", "M4"),
                ("VLPFZ", "xk", "bottom", "M5"),
                ("VBP", "xp", "bottom", "M5")):
            layout.promoteInstancePort(net, rf"^{inst}$", side, layer)
        #- UP and DN_N step aside, clear of the wire of the other switch in
        #- their column
        step = PITCH.resolve("M5")
        for net, inst in (("UP", "xn"), ("DN_N", "xp")):
            gate = layout.getInstanceFromInstanceName(inst).instancePorts[net]
            layout.promoteInstancePort(
                net, f"^{inst}$", "top", "M5",
                jog=("M3", gate.get().centerX() + 4 * step))
        layout.promoteRailPort("VCTRL", "bottom", "M5", center=True,
                               offset=-6 * step)
