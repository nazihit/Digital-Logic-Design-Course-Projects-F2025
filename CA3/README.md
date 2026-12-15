# CA3 · A 16-bit ALU before and after synthesis

[Digital Logic Design](../) · University of Tehran · Fall 2025 (پاییز ۱۴۰۴)

[Source](Source/) · [Assignment](Description/CA3-Assignment.pdf) · [Report · 31 pages](Report/CA3-Report.pdf)

Two implementations share a three-bit opcode, two signed 16-bit operands and a carry input. The [behavioral version](Source/Q1/Behavior_ALU_verilog.sv) selects an operation with a `case` statement. The [structural version](Source/Q2/Structural_ALU_verilog.sv) shares arithmetic hardware across several operations. Both expose negative and zero flags.

## Compare the mapped circuits

The supplied Yosys netlists use the same [cell models](Source/Q3/mycells_lib.sv). Counting instances in the two files gives the following result.

| Netlist | NAND | NOR | NOT | Total |
| --- | ---: | ---: | ---: | ---: |
| [Behavioral](Source/Q3/Behavioral_postSynth.sv) | 181 | 478 | 149 | 808 |
| [Structural](Source/Q3/Structural_postSynth.sv) | 152 | 440 | 138 | 730 |

The structural implementation uses 78 fewer mapped cells in this synthesis run. The count depends on the library and mapping flow. The [report](Report/CA3-Report.pdf) shows the datapath sketches on pages 1–4 and the synthesis statistics on pages 7–8 and 20–21.

| Design | Simulation files | Circuit diagram | Graphviz source |
| --- | --- | --- | --- |
| Behavioral | [Q1](Source/Q1/) | [SVG](Report/Schematics/Behavioral.svg) | [DOT](Report/Schematics/Behavioral.dot) |
| Structural | [Q2](Source/Q2/) | [SVG](Report/Schematics/Structural.svg) | [DOT](Report/Schematics/Structural.dot) |

The [Yosys folder](Source/Yosys/) contains the cell libraries, synthesis inputs and outputs. Its [command example](Source/Yosys/Commands.txt) targets `simple.v`. The combined simulation uses the two existing ALU netlists.

## Run the four-way comparison

Run the Icarus Verilog commands from the repository root.

```sh
iverilog -g2012 -s final_alu_TB -o alu.vvp CA3/Source/Q3/*.sv
vvp -n alu.vvp
```

The [shared bench](Source/Q3/final_testB.sv) applies five randomized input sequences to each of eight opcodes. Compare the four `outWW_*` results and their `zzer_*` and `nneg_*` flags after the mapped gates settle. The bench supplies stimulus for visual comparison.

**Skills practiced** · Signed arithmetic, shared datapaths, structural RTL, synthesis and netlist analysis
