# Digital Logic Design

**University of Tehran** · Fall 2025 (پاییز ۱۴۰۴)

Five simulations move from transistor delays to state machines. The written work covers latches, flip-flops and the steps from a state diagram to a gate-level implementation.

## Computer assignments

| Assignment | Focus | Materials |
| --- | --- | --- |
| [CA1 · CMOS and NAND gates](CA1/) | Compare transistor networks with delayed NAND primitives and examine enable behavior. | [Assignment](CA1/Assignment.pdf) · [Report](CA1/Report.pdf) |
| [CA2 · Multiplexers](CA2/) | Compare gated and three-state outputs in a 2-to-1 multiplexer. | [Assignment](CA2/Assignment.pdf) · [Report](CA2/Report.pdf) |
| [CA3 · 16-bit ALU](CA3/) | Compare behavioral and structural implementations before and after synthesis. | [Assignment](CA3/Assignment.pdf) · [Report](CA3/Report.pdf) |
| [CA4 · Storage elements](CA4/) | Trace how latch transparency and edge triggering affect the contents of a register. | [Assignment](CA4/Assignment.pdf) · [Report](CA4/Report.pdf) |
| [CA5 · Sequence detectors](CA5/) | Compare when Moore and Mealy machines signal a match for 10110. | [Assignment](CA5/Assignment.pdf) · [Report](CA5/Report.pdf) |

## Written assignments

| Assignment | Topics | Files |
| --- | --- | --- |
| [HW7 · Latches and flip-flops](HW7/) | Build an SR latch from cross-coupled NAND gates. Use timing diagrams to track how clock pulses and input transitions change the stored bit. | [Questions](HW7/Assignment.pdf) · [Solution](HW7/Solution.pdf) |
| [HW9 · State machines](HW9/) | Design a Moore detector for 11001 and translate the states into gates and D flip-flops. Compare how the state and input determine the output. | [Questions](HW9/Assignment.pdf) · [Solution](HW9/Solution.pdf) |

The written sets retain their original numbers. HW7 pairs with [storage elements](CA4/), and HW9 pairs with [sequence detectors](CA5/).

## Where to start

Feed the same bit stream to the [Moore](CA5/Qa/moore10110.v) and [Mealy](CA5/Qb/mealy10110.v) designs. Watch the output around the last zero in `10110` to see where the two machines differ.

## Running the examples

The commands use Icarus Verilog in SystemVerilog mode. Most benches generate stimulus for waveform inspection and can finish silently. In ModelSim or Questa, compile the same files, load the named top, add its signals to the Wave window and run to the end.
