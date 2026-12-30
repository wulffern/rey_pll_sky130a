"""REY_PLL_DIVN: the divider, six flops and a buffer per output.

Two columns of rey_tr cells on a shared guard ring, xdiva and xdivb, in the
order of the instance names. The clock comes in at the bottom of the first
column, goes up it, and down the second.
"""
from cicpy.sidecar import SidecarCell


class REY_PLL_DIVN(SidecarCell):
    place = {"mirror": True, "overlap": True}

    def afterRoute(self, layout):
        """The rails, the nets inside from the fastest to the slowest, and
        then the ones that leave. Each takes the first way that is free."""
        super().afterRoute(layout)
        layout.addColumnRails("VSS", "VDD_1V8", straps=["M2"])
        layout.addNetRoute("^CK$", "bottom")
        for k in range(6):
            layout.addNetRoute(f"^QN{k}$")
        for k in range(5):
            layout.addNetRoute(f"^Q{k}$")
        layout.addNetRoute("^CK_FB$", "bottom")
        for k in range(7):
            layout.addNetRoute(f"^CKO{k}$", "top")
