
Ripple divider, six flops. The last flop's output, CK/64, is the feedback
to the phase detector. CK itself and the six stages are buffered to the
pins, CKO<k> = CK/2^k, so the pins do not load the chain. The flops have no
reset, since a ripple divider runs from any state.
