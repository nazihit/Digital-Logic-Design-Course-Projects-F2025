# CA4 · From D latches to an eight-bit shift register

[Digital Logic Design](../) · University of Tehran · Fall 2025 (پاییز ۱۴۰۴)

[Source](Source/) · [Assignment](Description/CA4-Assignment.pdf) · [Report · 26 pages](Report/CA4-Report.pdf)

A latch can pass a changing input through to its output while the clock is active. With feedback, that can move a bit more than once during one clock pulse. This project compares that behavior with a register built from falling-edge flip-flops.

| Exercise | Focus | Report pages |
| --- | --- | --- |
| [Q1](Source/Q1/) · [Q2](Source/Q2/) · [Q3](Source/Q3/) | Start with a NAND latch, add gate delays and observe transparency and asynchronous reset. | 1–7 |
| [Q4](Source/Q4/) | Gate the data path for synchronous initialization. | 8–10 |
| [Q5](Source/Q5/) · [Q6](Source/Q6/) | Connect eight latches to a feedback path and simulate the shift modes. Q5 contains the design and Q6 includes the bench. | 11–14 |
| [Q7](Source/Q7/) · [Q8](Source/Q8/) | Build a flip-flop from two latches and use it in the register. | 15–20 |
| [Q9](Source/Q9/) · [Q10](Source/Q10/) | Describe the flip-flop with an `always` block and compare the complete registers. | 21–26 |

## Compare the two registers

Run the Icarus Verilog commands from the repository root.

```sh
iverilog -g2012 -s testMSRR8 -o register.vvp CA4/Source/Q10/*.sv
vvp -n register.vvp
```

In [Q10](Source/Q10/testB.sv), `Qp` is the [gate-level result](Source/Q10/RegistorPrem.sv) and `Qa` is the [procedural result](Source/Q10/RegistorAlw.sv). Set the waveform viewer to binary and track the two outputs around falling clock edges.

| `mode` | Operation |
| --- | --- |
| `00` | Hold the current word |
| `01` | Shift right by one and insert zero |
| `10` | Rotate right by one |
| `11` | Shift right by two and fill both high bits with `sIn` |

With `mode = 11` and `sIn = 1`, the Icarus trace shows `Qa` reaching `11000000` at time 459 and `Qp` reaching the same value at time 481. The gate-level path includes propagation delays.

## Simulator warning in Q5, Q6 and Q8

The submitted `MSRR8` declarations in [Q5](Source/Q5/Register8.sv), [Q6](Source/Q6/Register8.sv) and [Q8](Source/Q8/Register8.sv) apply the two-bit range of `mode` to `clk`, `Rst`, `inZ` and `sIn` as well. Those signals are intended to be single bits. The original declarations are preserved.

In Q6 and Q8, Icarus reports `Padding` when the bench drives those two-bit ports with one-bit signals. In all three designs it reports `Pruning` when `clk`, `Rst` and `inZ` connect to one-bit latch or flip-flop inputs. Only the low bit reaches each input. For comparison, Q10 declares the controls separately from `mode`.

**Skills practiced** · Sequential logic, feedback, reset timing, shift registers and waveform analysis
