"""REY_PLL_PFDC: the phase detector, with the control logic over it.

Two columns of rey_tr cells on a shared guard ring, xpfda and xpfdb, in
the order of the instance names. The detector, from REY_PLL_PFD, has its
UP half in the first column and its DN half in the second. The cells over
them are REY_PLL_CTRL. `flip` lets cicpy stand the inverters of the delay
line on their head, so that they share their supply rows two and two.
"""
from cicpy.sidecar import SidecarCell


class REY_PLL_PFDC(SidecarCell):
    place = {"mirror": True, "overlap": True, "flip": "IVX1"}

    def afterRoute(self, layout):
        """The rails, and the nets in the order they are routed. PWRUP_1V8
        is first, since it has the most pins."""
        super().afterRoute(layout)
        layout.addColumnRails("VSS", "VDD_1V8", straps=["M2"],
                              shared="left")
        layout.addNetRoute("^PWRUP_1V8$", "top")
        for net in ("HAU", "HAD", "HU", "HD", "RN_U", "RN_D", "RST", "DN",
                    "xpfd_PWRUP_N", "xctrl_PWRUP_N", "KD0", "KD1", "KD2",
                    "KD3", "KD4", "PWRUP_NB"):
            layout.addNetRoute(f"^{net}$")
        for net in ("UP", "DN_N", "KICK", "VHI_N", "VLO", "CK_FB"):
            layout.addNetRoute(f"^{net}$", "bottom")
        for net in ("CK_REF", "OLL", "OLH"):
            layout.addNetRoute(f"^{net}$", "top")
