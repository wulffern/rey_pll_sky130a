"""REY_PLL_RINV: the inverter of a ring stage.

The transistors of rey_tr, nmos on the left and pmos on the right, with
one gate in poly across both. It is rey_tr's IVX1, but for the source of
the pmos, which has its own pin: VS, the starved supply. The output is at
the bottom, and the sources at the top, by the mirrors of the stage.
"""
from cicpy.sidecar import SidecarCell


class REY_PLL_RINV(SidecarCell):

    def beforeRoute(self, layout):
        super().beforeRoute(layout)
        layout.addGateContact("xn0:G", 0, "high", "GA")
        layout.addGuardTie("VSS")
        layout.addDirectedRoute("PO", "A", "xn0:G-xp0:G")
        layout.addDirectedRoute("M1", "Y", "xn0:S-xp0:S")

    def afterRoute(self, layout):
        super().afterRoute(layout)
        layout.addPortOnRect("A", "M1", "GA")
