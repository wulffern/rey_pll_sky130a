
Charge pump. The oscillator slows down as VCTRL rises, so UP sinks current
from VCTRL and DN sources it. The current is mirrored from the
oscillator's bias (VBP) and is about 0.3 uA: three LVT_PCH_2C5F0 in series
make one device a ninth as strong as the oscillator's mirror unit. The
three devices on the right park VCTRL at VDD_1V8 or VSS for power down and
the open loop modes, and pull the big capacitor down at power up (KICK).

The switches stand at the rails and the mirrors at VCTRL. The other way
round, the mirrors' nodes drift to the rails while the switches are off,
and that charge lands on VCTRL at every pulse. It does not shrink with the
pump current, so with a small current it sets the ripple.
