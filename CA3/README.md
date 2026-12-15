# A 16-bit ALU before and after synthesis

[Digital Logic Design](../) · CA3 · University of Tehran · Fall 2025 (پاییز ۱۴۰۴)

The [behavioral ALU](Q1/Behavior_ALU_verilog.sv) selects operations with a three-bit opcode. The [structural version](Q2/Structural_ALU_verilog.sv) builds the datapath from smaller components. Operations include addition with carry, increment, signed maximum and bitwise logic. Each version exposes negative and zero flags.

[Assignment](Assignment.pdf) · [Report](Report.pdf)

**Skills practiced**  
SystemVerilog · Arithmetic datapaths · Status flags · Synthesis

```sh
cd Q3
iverilog -g2012 -s final_alu_TB -o alu.vvp *.sv
vvp -n alu.vvp
```

The [combined bench](Q3/final_testB.sv) drives four variants with shared inputs. Compare their output words and flags after the gate delays settle. The mapped netlists and cell models are included because this bench uses them directly. [Yosys](Yosys/) contains the synthesis exercise, cell libraries and example commands.
