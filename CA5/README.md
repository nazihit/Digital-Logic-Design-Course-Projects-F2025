# CA5 · Detecting 10110 with Moore and Mealy machines

[Digital Logic Design](../) · University of Tehran · Fall 2025 (پاییز ۱۴۰۴)

[Source](Source/) · [Assignment](Description/CA5-Assignment.pdf) · [Report · 22 pages](Report/CA5-Report.pdf)

The [Moore detector](Source/Qa/moore10110.v) asserts its output in a dedicated sixth state. The [Mealy detector](Source/Qb/mealy10110.v) uses five states. After the prefix `1011`, a low input can raise its output immediately, even between clock edges.

## Compare the RTL

Run the Icarus Verilog commands from the repository root.

```sh
iverilog -g2012 -s mealy_vs_moore -o detectors.vvp CA5/Source/Qa/moore10110.v CA5/Source/Qb/mealy10110.v CA5/Source/Qc/TB.v
vvp -n detectors.vvp
```

In the [shared bench](Source/Qc/TB.v), display `clk`, `j`, `wmoore` and `wmealy`. This section of the RTL simulation shows the effect of a short pulse.

| Time | Input or clock event | `wmoore` | `wmealy` |
| --- | --- | ---: | ---: |
| 1,241 ns | `j` falls while the clock is low | 0 | 1 |
| 1,254 ns | `j` rises before the next clock edge | 0 | 0 |
| 1,267 ns | `j` falls again | 0 | 1 |
| 1,275 ns | The rising edge captures the final zero | 1 | 0 |

The first 13 ns pulse appears only on the Mealy output. The [report](Report/CA5-Report.pdf) covers the Moore implementation on pages 1–8, the Mealy implementation on pages 9–16 and the timing comparison and FPGA views on pages 17–22.

## Quartus timing files

The [post-synthesis folder](Source/PostSynthesis/) contains one copy of each submitted netlist and its matching delay file. The two designs target different Cyclone IV E devices. Keep each pair together.

| Design | Project | Netlist | Timing | Comparison bench |
| --- | --- | --- | --- | --- |
| Moore | [Quartus](Source/Qa/moore10110.qpf) | [`.vo`](Source/PostSynthesis/moore10110.vo) | [`.sdo`](Source/PostSynthesis/moore10110_v.sdo) | [Qa](Source/Qa/TB.v) |
| Mealy | [Quartus](Source/Qb/mealy10110.qpf) | [`.vo`](Source/PostSynthesis/mealy10110.vo) | [`.sdo`](Source/PostSynthesis/mealy10110_v.sdo) | [Qb](Source/Qb/TB.v) |

The Qa and Qb comparisons need a simulator with the Quartus device libraries. The generated top names match the RTL names. For each comparison, make a temporary copy of the netlist and give its top module the name expected by the bench, `moore10110post` or `mealy10110post`. Compile that copy with the matching RTL and bench. Each netlist calls `$sdf_annotate` with its own delay filename, so start the simulator in [`PostSynthesis/`](Source/PostSynthesis/). Check the simulator log for successful annotation on `m2`. Run the two comparisons separately.

The Qc command above uses the RTL pair. The same bench can drive the two netlists in a separate timing simulation using their original top names and separate libraries for the shared `hard_block` module. The RTL timestamps above exclude device delays.

**Skills practiced** · State encoding, sequence detection, asynchronous reset and timing analysis
