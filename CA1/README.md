# CMOS switch models and NAND delays

[Digital Logic Design](../) · CA1 · University of Tehran · Fall 2025 (پاییز ۱۴۰۴)

The [two-input](Q1.a/) and [three-input](Q1.b/) NAND circuits use PMOS pull-up and NMOS pull-down networks. [Q2.a](Q2.a/) and [Q2.b](Q2.b/) compare these implementations with delayed NAND primitives. The final exercises add an enable signal.

[Assignment](Assignment.pdf) · [Report](Report.pdf)

**Skills practiced**  
CMOS networks · Switch-level Verilog · Propagation delay

```sh
cd Q4
iverilog -g2012 -s contbench -o gates.vvp *.sv
vvp -n gates.vvp
```

The [comparison bench](Q4/PRIMTUV_TEST.sv) drives the transistor network and a `nand` plus `bufif1` model together. Inspect `ww1` and `ww2` as `cc` changes. In the disabled state, the output should be high impedance. Around a transition, the two implementations can settle at different times.
