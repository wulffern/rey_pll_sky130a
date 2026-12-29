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

NSTAGE = 7
#- left to right; neighbours in the ring are at most two apart
ORDER = [3, 4, 2, 5, 1, 6, 0]
#- the hop lane each ring node takes, chosen so hops whose x ranges
#- overlap sit on different lanes (N0, N1, N2 step right; N3..N6 back)
LANE = {0: 0, 1: 1, 2: 0, 3: 2, 4: 3, 5: 2, 6: 3}
ONE = "1cuts,1vcuts"


def _stg(k):
    return f"xblk_stg{k}"


def _block(name, match, order, doc, xspace=0):
    """A stack holding finished cells. Named blk_<name> so its wrapper
    REY_PLL_RING_BLK_<NAME> cannot collide with the block itself.
    `xspace` opens a gap on its left."""
    return type(f"blk_{name}", (Stack,),
                dict(__doc__=doc, match=match, group=name, fill=False,
                     order=order, xspace=xspace))


def _lane(src, net, lane):
    """A hop lane, under the source's output port: five pitches below
    it to clear the A port, then two pitches per lane."""
    return pin(src, net, "y") - (5 + 2 * lane) * PITCH


def _hop(net, src, dst, lane, land="M3"):
    """Node `net` from the Y port of `src` to the A port of `dst`:
    down M4 to the lane, along it on M5, back up M4 into the port."""
    return dict(net=net, start=(src, net), stop=(dst, net), options=ONE,
                steps=[("up", "M4"), ("movey", _lane(src, net, lane)),
                       ("up", "M5"), ("movex", pin(dst, net, "x")),
                       ("down", "M4"), ("movey", pin(dst, net, "y")),
                       ("down", land), ("end",)])


def _ring_paths():
    out = []
    for k in range(NSTAGE):
        n = f"N{k}"
        out.append(_hop(n, _stg(k), _stg((k + 1) % NSTAGE), LANE[k]))
    return out


def _bias_paths():
    """VBP and VCTRL across the stages, M5 at the pins' own height; the
    stage pins are M1, deep in the pmos column, so each end is a stack."""
    stg = [_stg(k) for k in ORDER]
    out = []
    for net in ("VBP", "VCTRL"):
        out += [dict(net=net, start=(a, net), stop=(b, net), options=ONE,
                     steps=[("up", "M5"), ("movex", pin(b, net, "x")),
                            ("down", "M1"), ("end",)])
                for a, b in zip(stg, stg[1:])]
    return out


class REY_PLL_RING(SidecarCell):
    supplies = [
        {"net": "VDD_1V8", "ring": "t", "strap": "top", "pin_strap": True},
        {"net": "VSS", "ring": "b", "strap": "bottom", "pin_strap": True},
    ]

    paths = _ring_paths() + _bias_paths()
    routes = []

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


_C = REY_PLL_RING
for _k in range(NSTAGE):
    setattr(_C, f"blk_stg{_k}", _block(
        f"stg{_k}", rf'^xstg<{_k}>$', [f'xstg<{_k}>'],
        f"Ring stage {_k}, REY_PLL_ROSC_STAGE.",
        #- on the guard ring of the stage before
        xspace=0 if _k == ORDER[0] else "share"))
REY_PLL_RING.rows = [[getattr(_C, f"blk_stg{k}") for k in ORDER]]
