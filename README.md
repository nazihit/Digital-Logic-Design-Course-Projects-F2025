# Digital Logic Design

**University of Tehran** · Fall 2025 (پاییز ۱۴۰۴) · Verilog and SystemVerilog

Five projects explore how circuit structure affects timing. The first two model transistor delays and three-state outputs. The next three compare implementations of an ALU, a shift register and a sequence detector.

## Computer assignments

| Project | What to look for | Materials |
| --- | --- | --- |
| [CA1 · CMOS NAND gates](CA1/) | Compare switch networks with gate primitives during a transition to high impedance. | [Source](CA1/Source/) · [Brief](CA1/Description/CA1-Assignment.pdf) · [Report](CA1/Report/CA1-Report.pdf) |
| [CA2 · Multiplexers](CA2/) | See why one disabled output drives zero and another releases the bus. | [Source](CA2/Source/) · [Briefs](CA2/Description/) · [Report](CA2/Report/CA2-Report.pdf) |
| [CA3 · 16-bit ALU](CA3/) | Compare behavioral and structural designs before and after synthesis. | [Source](CA3/Source/) · [Brief](CA3/Description/CA3-Assignment.pdf) · [Report](CA3/Report/CA3-Report.pdf) |
| [CA4 · Storage elements](CA4/) | Trace a shift through a transparent latch and a falling-edge flip-flop. | [Source](CA4/Source/) · [Brief](CA4/Description/CA4-Assignment.pdf) · [Report](CA4/Report/CA4-Report.pdf) |
| [CA5 · Sequence detectors](CA5/) | Find a pulse between clock edges in a Mealy detector for `10110`. | [Source](CA5/Source/) · [Brief](CA5/Description/CA5-Assignment.pdf) · [Report](CA5/Report/CA5-Report.pdf) |

## Two comparisons to explore

- **Hardware cost** · The [ALU netlists](CA3/Source/Q3/) contain 808 mapped cells for the behavioral version and 730 for the structural version. [CA3](CA3/) breaks down the counts by gate type.
- **Timing** · At 1,241 ns in the [shared detector testbench](CA5/Source/Qc/TB.v), the Mealy output rises for 13 ns. The Moore output stays low throughout that pulse. [CA5](CA5/) explains which state and input cause it.

## Running the simulations

Each project guide includes a command to run from the repository root with Icarus Verilog. Compile one question at a time. Several directories reuse module names for different implementations.

Many benches drive signals without printing a verdict. For waveform inspection in ModelSim or Questa, compile the listed files, load the top module named after `-s`, add the signals listed in the guide and run the simulation. The reports include the original diagrams and waveform captures.

## Written assignments

| Assignment | Topics | Materials |
| --- | --- | --- |
| [HW7 · Latches and flip-flops](HW7/) | SR and JK storage elements, reset behavior and a modulo-16 counter. | [Questions](HW7/Assignment.pdf) · [Solution](HW7/Solution.pdf) |
| [HW9 · State machines](HW9/) | A Moore detector for `11001` and a Mealy detector for `01010` with one-hot encoding. | [Questions](HW9/Assignment.pdf) · [Solution](HW9/Solution.pdf) |
