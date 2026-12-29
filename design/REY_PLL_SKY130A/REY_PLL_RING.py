"""REY_PLL_RING: the seven stages of the oscillator, on the 8 um grid.

Neighbouring stages share their guard rings. The stages are INTERLEAVED,

    stg3 stg4 stg2 stg5 stg1 stg6 stg0

so no ring hop is longer than two stages (the closing N6 -> N0
included) and every node sees about the same wire. N6 is at the right
end, where the output buffer stands. Layers between the
stages (cicpy names):

    M4  verticals, from a stage's A/Y port down to the hop lanes
    M5  the hop lanes, under the ports over the nmos half; VBP and
        VCTRL across the stages at their pins' own height

No coordinates here: every lane is a pin's own coordinate, or a whole
number of pitches from one.
"""
from cicpy.core.path import pin, PITCH
from cicpy.sidecar import SidecarCell, Stack

#- left to right; neighbours in the ring are at most two apart
ORDER = [3, 4, 2, 5, 1, 6, 0]
#- the hop lane each ring node takes, chosen so hops whose x ranges
#- overlap sit on different lanes (N0, N1, N2 step right; N3..N6 back)
LANE = {0: 0, 1: 1, 2: 0, 3: 2, 4: 3, 5: 2, 6: 3}
ONE = "1cuts,1vcuts"


class _Stage(Stack):
    """One REY_PLL_ROSC_STAGE, a finished cell, on the guard ring of the
    one to its left."""
    fill = False
    xspace = "share"


class REY_PLL_RING(SidecarCell):

    class blk_stg3(_Stage):
        match = "^xstg<3>$"
        xspace = 0

    class blk_stg4(_Stage):
        match = "^xstg<4>$"

    class blk_stg2(_Stage):
        match = "^xstg<2>$"

    class blk_stg5(_Stage):
        match = "^xstg<5>$"

    class blk_stg1(_Stage):
        match = "^xstg<1>$"

    class blk_stg6(_Stage):
        match = "^xstg<6>$"

    class blk_stg0(_Stage):
        match = "^xstg<0>$"

    rows = [[blk_stg3, blk_stg4, blk_stg2, blk_stg5, blk_stg1, blk_stg6,
             blk_stg0]]

    supplies = [
        {"net": "VDD_1V8", "ring": "t", "strap": "top", "pin_strap": True},
        {"net": "VSS", "ring": "b", "strap": "bottom", "pin_strap": True},
    ]
    routes = []

    @property
    def paths(self):
        """The ring's own nodes, and the two nets every stage has."""
        n = len(ORDER)
        return [self.hop(f"N{k}", f"xblk_stg{k}", f"xblk_stg{(k + 1) % n}",
                         LANE[k]) for k in range(n)] + self.bias()

    @staticmethod
    def lane(src, net, lane):
        """A hop lane, under the source's output port: five pitches below
        it to clear the A port, then two pitches per lane."""
        return pin(src, net, "y") - (5 + 2 * lane) * PITCH

    def hop(self, net, src, dst, lane, land="M3"):
        """Node `net` from the Y port of `src` to the A port of `dst`:
        down M4 to the lane, along it on M5, back up M4 into the port."""
        return dict(net=net, start=(src, net), stop=(dst, net), options=ONE,
                    steps=[("up", "M4"), ("movey", self.lane(src, net, lane)),
                           ("up", "M5"), ("movex", pin(dst, net, "x")),
                           ("down", "M4"), ("movey", pin(dst, net, "y")),
                           ("down", land), ("end",)])

    def bias(self):
        """VBP and VCTRL across the stages, M5 at the pins' own height; the
        stage pins are M1, deep in the pmos column, so each end is a stack."""
        stg = [f"xblk_stg{k}" for k in ORDER]
        out = []
        for net in ("VBP", "VCTRL"):
            out += [dict(net=net, start=(a, net), stop=(b, net), options=ONE,
                         steps=[("up", "M5"), ("movex", pin(b, net, "x")),
                                ("down", "M1"), ("end",)])
                    for a, b in zip(stg, stg[1:])]
        return out

    #- the stages whose left half, which has no M4, takes the two bias
    #- nets down to the edge
    VBP_STAGE, VCTRL_STAGE = 6, 0

    def afterRoute(self, layout):
        """The ports: N6 out to the right, at the pin's own height, and
        VBP and VCTRL down to the bottom edge on M4, off the M5 bars
        that join the stages."""
        super().afterRoute(layout)
        layout.promoteInstancePort("N6", r"^xblk_stg0$", "right", "M3")
        for net, k, step in (("VBP", self.VBP_STAGE, 7),
                             ("VCTRL", self.VCTRL_STAGE, 6)):
            layout.promoteInstancePort(net, rf"^xblk_stg{k}$", "bottom", "M4",
                                       stopLayer="M5",
                                       offset=-step * PITCH.resolve("M4"))
