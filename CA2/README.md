# CA2 · Output enable in a 2-to-1 multiplexer

[Digital Logic Design](../) · University of Tehran · Fall 2025 (پاییز ۱۴۰۴)

[Source](Source/) · [Assignment](Description/CA2-Assignment-5-Parts.pdf) · [Report · 32 pages](Report/CA2-Report.pdf)

Both multiplexers select between `a` and `b`. When the enable signal falls, one circuit drives a logic zero and the other disconnects its output. Only the second can release a shared line for another driver.

The [five-part brief](Description/CA2-Assignment-5-Parts.pdf) follows the numbering in the source and report. The [four-part brief](Description/CA2-Assignment-4-Parts.pdf) omits the separate gated-output delay exercise, which appears here as Q2.

| Exercise | What changes | Report pages |
| --- | --- | --- |
| [Q1](Source/Q1/) | Use NAND gates and inverters to build a multiplexer that drives zero when disabled. | 1–10 |
| [Q2](Source/Q2/) | Compare the gate network with a [delayed assignment](Source/Q2/assignlog.sv). | 11–14 |
| [Q3](Source/Q3/) | Replace the output stage with a controlled NAND that can drive `Z`. | 15–25 |
| [Q4](Source/Q4/) | Model the three-state version with a [continuous assignment](Source/Q4/assignlog.sv). | 26–29 |
| [Q5](Source/Q5/) | Drive both output stages with the same stimulus. | 30–32 |

## Run the side-by-side comparison

Run the Icarus Verilog commands from the repository root.

```sh
iverilog -g2012 -s testlog -o mux.vvp CA2/Source/Q5/*.sv
vvp -n mux.vvp
```

In the [Q5 bench](Source/Q5/testlog.sv), `yy1` comes from the [gated design](Source/Q5/part1.sv) and `yy2` from the [three-state design](Source/Q5/part3.sv). Both are high when `oee` falls at time 1,049. At time 1,061 the Icarus trace shows `yy1 = 0` and `yy2 = Z`.

**Skills practiced** · Gate-level design, three-state outputs, continuous assignments and delay modeling
