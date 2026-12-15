# From D latches to an eight-bit register

[Digital Logic Design](../) · CA4 · University of Tehran · Fall 2025 (پاییز ۱۴۰۴)

The first exercises vary latch timing and reset behavior. The [latch-based register](Q6/) and [flip-flop version](Q8/) make it possible to see what happens when feedback is active during a clock level. [Q10](Q10/) compares a primitive implementation with one using procedural logic.

[Assignment](Assignment.pdf) · [Report](Report.pdf)

**Skills practiced**  
Sequential logic · Reset timing · Shift registers · Waveform analysis

```sh
cd Q10
iverilog -g2012 -s testMSRR8 -o register.vvp *.sv
vvp -n register.vvp
```

Follow `mode` in [the register logic](Q10/RegistorAlw.sv). The four settings hold the current value, shift right with zero fill, rotate right or shift two positions using the serial input. Compare both outputs around clock edges and reset transitions.
