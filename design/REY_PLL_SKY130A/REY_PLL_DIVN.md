
Ripple divider, four flops. The last flop's output, CK/16, is the feedback
to the phase detector. CK itself and the four stages are buffered to the
pins, CKO<k> = CK/2^k, so the pins do not load the chain. The flops have no
reset, since a ripple divider runs from any state. In the layout it is in
REY_PLL_DIVB, with the oscillator's output buffer.
