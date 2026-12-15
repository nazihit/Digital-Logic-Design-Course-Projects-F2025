# Multiplexers with output enable

[Digital Logic Design](../) · CA2 · University of Tehran · Fall 2025 (پاییز ۱۴۰۴)

A 2-to-1 multiplexer is built from NAND gates and then extended with output-enable behavior. The exercises compare gate networks, a three-state implementation and delayed continuous assignments.

[Assignment](Assignment.pdf) · [Report](Report.pdf)

**Skills practiced**  
NAND synthesis · Tri-state logic · Continuous assignments · Delay modeling

```sh
cd Q5
iverilog -g2012 -s testlog -o mux.vvp *.sv
vvp -n mux.vvp
```

[Q5](Q5/testlog.sv) drives the same data, select and enable waveforms into two circuits. Inspect `yy1` and `yy2` as the output is disabled. One implementation drives a logic level, while the other can release a shared bus. [Q4](Q4/assignlog.sv) gives a compact expression for the three-state behavior.
