# Switch-Level Modelling in Verilog

This collection explores how transistor connections produce digital logic. It starts with a CMOS inverter, builds an XOR from five copies of a transistor-level NAND gate, and reuses the XOR and NAND modules in a one-bit full adder. Two multiplexer examples show how controlled switches can also route data.

## Circuit guide

| Circuit | How it works | Source |
| --- | --- | --- |
| CMOS inverter | One PMOS pulls the output high when the input is low. One NMOS pulls it low when the input is high. | [Inverter](./Cmos_inverter.v) |
| Two-input CMOS NAND | Two PMOS switches in parallel pull the output high. Two NMOS switches in series pull it low when both inputs are high. | [NAND](./Cmos_NAND.v) |
| Pseudo-NMOS NOR | An always-on pull-up is modelled with `pullup`. Either of two parallel NMOS switches can pull the output low. | [NOR](./Pseudo_NMOS_NOR.v) |
| Two-input XOR | Five NAND instances implement XOR. Two have their inputs tied together to act as inverters. | [XOR](./Cmos_XOR.v) |
| 2-to-1 multiplexer | Two `cmos` transmission gates select `i0` when `s = 0` and `i1` when `s = 1`. | [2-to-1 MUX](./Cmos_2x1mux.v) |
| 4-to-1 multiplexer | Bidirectional `tranif0` and `tranif1` switches connect one of four inputs to a common output. The supplied testbench drives the network in the MUX direction. | [4-to-1 MUX / 1-to-4 DEMUX network](./Cmos_4x1mux_1x4demux.v) |
| One-bit full adder | Two XOR stages compute the sum. A six-NAND carry network sets `Cout` when at least two of `a`, `b`, and `Cin` are high. | [Full adder](./Cmos_fa.v) · [Sum](./Cmos_fa_sum.v) · [Carry](./Cmos_fa_carry.v) |

## Run a simulation

Install Icarus Verilog and run these commands from the repository root. Each example compiles from source and prints its results to the terminal.

**1. Full adder — all 8 input combinations**

```powershell
iverilog -s cmosfa_test -o adder_sim.vvp Cmos_NAND.v Cmos_XOR.v Cmos_fa_sum.v Cmos_fa_carry.v Cmos_fa.v Cmos_fa_tb.v
vvp adder_sim.vvp
```

To check a row, read `Carry` and `Sum` together as a two-bit number. For inputs `011`, the three bits add to two, so the expected result is `Carry = 1`, `Sum = 0`.

**2. Four-input multiplexer — all 64 select and data combinations**

```powershell
iverilog -s mux_4x1_test -o mux_sim.vvp Cmos_4x1mux_1x4demux.v Cmos_4x1mux_1x4demux_tb.v
vvp mux_sim.vvp
```

The testbench prints the select bits in the order `{s0, s1}` and the data bits as `{i0, i1, i2, i3}`. Select values `00`, `01`, `10`, and `11` route `i0`, `i1`, `i2`, and `i3`, respectively.

**3. Two-input NAND — all 4 input combinations**

```powershell
iverilog -s cmosnand_test -o nand_sim.vvp Cmos_NAND.v Cmos_nandtest.v
vvp nand_sim.vvp
```

The expected output sequence for inputs `00`, `01`, `10`, `11` is `1, 1, 1, 0`. The NAND testbench calls `$display` immediately after changing the inputs, so it can print the previous output before the switches settle. To sample the settled value, use `$strobe` in place of `$display` on that line.
