# Digital Logic Design

**University of Tehran** · Fall 2025 (پاییز ۱۴۰۴)

Five hardware projects move from device delays to finite-state machines. Each folder is a separate simulation. Compile only the files in the selected exercise because several alternatives reuse the same module names.

## Projects

| Project | What it does | Key skills |
| --- | --- | --- |
| [CA1 · CMOS and NAND gates](CA1/) | Compare transistor networks with delayed NAND primitives and examine enable behavior. | CMOS networks, Switch-level Verilog |
| [CA2 · Multiplexers](CA2/) | Compare gated and three-state outputs in a 2-to-1 multiplexer. | NAND synthesis, Tri-state logic |
| [CA3 · 16-bit ALU](CA3/) | Compare behavioral and structural implementations before and after synthesis. | SystemVerilog, Arithmetic datapaths |
| [CA4 · Storage elements](CA4/) | Trace how latch transparency and edge triggering affect the contents of a register. | Sequential logic, Reset timing |
| [CA5 · Sequence detectors](CA5/) | Compare when Moore and Mealy machines signal a match for 10110. | State encoding, Moore and Mealy machines |

## Where to start

Feed the same bit stream to the [Moore](CA5/Qa/moore10110.v) and [Mealy](CA5/Qb/mealy10110.v) designs. Watch the output around the last zero in `10110` to see where the two machines differ.

## Running the examples

The commands use Icarus Verilog in SystemVerilog mode. Most benches generate stimulus for waveform inspection and can finish silently. In ModelSim or Questa, compile the same files, load the named top, add its signals to the Wave window and run to the end.
