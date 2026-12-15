# CA1 · CMOS NAND gates and propagation delay

[Digital Logic Design](../) · University of Tehran · Fall 2025 (پاییز ۱۴۰۴)

[Source](Source/) · [Assignment](Description/CA1-Assignment.pdf) · [Report · 31 pages](Report/CA1-Report.pdf)

A NAND gate can produce the right final value even when two models disagree during a transition. These exercises trace that difference from individual PMOS and NMOS switches to a controlled output.

| Exercise | Circuit | Report pages |
| --- | --- | --- |
| [Q1.a](Source/Q1.a/) and [Q1.b](Source/Q1.b/) | Build two- and three-input NAND gates with parallel pull-up paths and series pull-down paths. | 1–17 |
| [Q2.a](Source/Q2.a/) and [Q2.b](Source/Q2.b/) | Apply the estimated rise and fall delays to NAND primitives and compare the outputs. | 1–17 |
| [Q3](Source/Q3/) | Add an enable input that can disconnect the output. | 18–31 |
| [Q4](Source/Q4/) | Compare the transistor network with a NAND gate followed by `bufif1`. | 18–31 |

## Run the controlled NAND comparison

Run the Icarus Verilog commands from the repository root.

```sh
iverilog -g2012 -s contbench -o gates.vvp CA1/Source/Q4/*.sv
vvp -n gates.vvp
```

The [bench](Source/Q4/PRIMTUV_TEST.sv) applies the same `aa`, `bb` and `cc` to the [switch network](Source/Q4/CONTLOG.sv) and [primitive model](Source/Q4/PRIMTIV.sv). Watch `ww1` and `ww2`.

At time 24, `aa` falls while the gate is enabled. In the Icarus trace, `ww1` briefly becomes unknown at time 34. Both outputs reach 1 at time 39. When `cc` falls at time 702, both outputs reach high impedance (`Z`) at time 714. Times are in the bench’s simulation units.

**Skills practiced** · CMOS networks, switch-level modeling, propagation delay and waveform analysis
