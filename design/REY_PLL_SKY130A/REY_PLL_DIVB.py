"""REY_PLL_DIVB: the oscillator's output buffer and the divider.

Two columns of rey_tr cells on a shared guard ring, xdiva and xdivb. The
instance names say it all: xdiva0 is at the bottom of the first column.
xdiva0 and xdiva1 are the buffer, from REY_PLL_ROSC, and the rest is
REY_PLL_DIVN. The clock goes up the first column and down the second.
"""
from cicpy.sidecar import SidecarCell


class REY_PLL_DIVB(SidecarCell):
    place = {"mirror": True, "overlap": True}

    def afterRoute(self, layout):
        """The rails, the nets inside, and then the ones that leave. The
        nets are routed in this order, and each takes the first way that
        is free."""
        super().afterRoute(layout)
        layout.addColumnRails("VSS", "VDD_1V8")
        for net in ("CKN", "QN0", "QN1", "QN2", "QN3", "Q0", "Q2", "CK",
                    "Q1", "CK_FB"):
            layout.addNetRoute(f"^{net}$")
        layout.addNetRoute("^N6$", "left")
        layout.addNetRoute("^CK_FB$", "bottom")
        for k in range(5):
            layout.addNetRoute(f"^CKO{k}$", "top")
