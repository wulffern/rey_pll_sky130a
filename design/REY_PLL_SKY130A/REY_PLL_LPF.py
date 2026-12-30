"""REY_PLL_LPF: the loop filter, two columns of four RCU cells.

The resistor goes up the first column, xlpfa, and down the second, xlpfb,
so every hop is between neighbours. It crosses under the top cells, whose
resistors are not in use and hang on the crossing. The MiM covers each cell on M4 and M5
(met3 and met4), and unrelated met3, via2 and via3 have to keep clear of
it. So the resistor stays on M2, and VCTRL and VLPFZ leave sideways on M3
and climb to M5 on their bars outside the cells. The top plates join along
the bottom of the cells on M5, the bottom plates, on VDD_1V8, by a strap
per column.
"""
from cicpy.sidecar import SidecarCell

A, B, ROWS = "xlpfa", "xlpfb", 4
#- the row the resistor crosses in, from the bottom
TOP = 2


class REY_PLL_LPF(SidecarCell):

    def afterPlace(self, layout):
        """The rails on M2, above the cells only: on M1 they come too close
        to the cells' own. The bars of the two signals on each side."""
        super().afterPlace(layout)
        for net in ("VSS", "VDD_1V8"):
            layout.addRouteRing("M2", net, "t", 4, 2)
        layout.addRouteRing("M5", "VCTRL", "l", 1, 2)
        layout.addRouteRing("M5", "VLPFZ", "r", 1, 2)

    def beforeRoute(self, layout):
        super().beforeRoute(layout)
        #- the hops of the resistor, but for the one between the columns
        over = f"R{4 * (TOP + 1)}"
        layout.addConnectivityRoute("M2", rf"^(R(?!{over[1:]}$)\d+|T[AB][123])$",
                                    "-|--", "track1", "", "", "")
        layout.addDirectedRoute("M3", over, f"{A}{TOP}:N3-{B}{TOP}:N3")
        for col in (A, B):
            layout.addDirectedRoute("M2", over,
                                    f"{col}{TOP}:N3-|--{col}{TOP+1}:P0", "track1")
        for col in (A, B):
            layout.addDirectedRoute("M4", "VDD_1V8",
                                    rf"{col}\d+:A||rail_t_VDD_1V8")
            layout.addDirectedRoute("M2", "VSS", rf"{col}\d+:BR||rail_t_VSS")
        for k in range(ROWS):
            layout.addDirectedRoute("M5", "VLPFZ", f"{A}{k}:B-{B}{k}:B")
            layout.addDirectedRoute("M5", "VLPFZ", f"{B}{k}:B-rail_r_VLPFZ")
        #- the ends of the resistor, and C2, which is in the first cell
        layout.addDirectedRoute("M3", "VCTRL", f"{A}0:P0-rail_l_VCTRL")
        layout.addDirectedRoute("M5", "VCTRL", f"{A}0:C-rail_l_VCTRL")
        layout.addDirectedRoute("M3", "VLPFZ", f"{B}0:P0-rail_r_VLPFZ")
