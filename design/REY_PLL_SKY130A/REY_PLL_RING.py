"""REY_PLL_RING: the ring itself, the seven inverters and the output buffer.

One column of logic, placed by the instance names. The inverters are folded,

    buffer  6  0  5  1  4  2  3

so no ring node goes further than two cells, and the buffer is beside
stage 6, which drives it. The pmos sources are one net, VS, the starved
supply. With a node each, stage 6 has to drive the buffer on the current of
one stage, and its swing gets too small. The wire to the mirrors can be
long: the capacitance only helps to hold VS still.
"""
from cicpy.sidecar import SidecarCell


class REY_PLL_RING(SidecarCell):
    place = {"overlap": True}

    def afterRoute(self, layout):
        """The ring nodes first, so they get the shortest ways."""
        super().afterRoute(layout)
        layout.addColumnRails("VSS", "VDD_1V8", straps=["M2"])
        for k in range(7):
            layout.addNetRoute(f"^N{k}$")
        layout.addNetRoute("^CKN$")
        layout.addNetRoute("^VS$", "top")
        layout.addNetRoute("^CK$", "right")
