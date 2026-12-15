# Detecting 10110 with Moore and Mealy machines

[Digital Logic Design](../) · CA5 · University of Tehran · Fall 2025 (پاییز ۱۴۰۴)

The [Moore detector](Qa/moore10110.v) asserts its output in a dedicated sixth state. The [Mealy detector](Qb/mealy10110.v) uses five states and checks the incoming bit while in the last prefix state. The difference is visible around the final zero of a match.

[Assignment](Assignment.pdf) · [Report](Report.pdf)

**Skills practiced**  
State encoding · Moore and Mealy machines · Cycle-level verification

## Compare the RTL

```sh
iverilog -g2012 -s mealy_vs_moore -o detectors.vvp Qa/moore10110.v Qb/mealy10110.v Qc/TB.v
vvp -n detectors.vvp
```

In a waveform viewer, compare `j`, `clk`, `wmoore` and `wmealy` in the [shared bench](Qc/TB.v). It includes short input changes between clock edges.

The separate Quartus projects in [Qa](Qa/) and [Qb](Qb/) support synthesis. Their local `TB.v` files compare RTL with generated netlists and expect the latter's top modules to be named `moore10110post` and `mealy10110post`. Generate and rename those top modules for the comparison. The shared RTL bench above needs neither netlist.
