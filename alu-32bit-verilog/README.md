# 32-bit Structural ALU in Verilog (Debugging Exercise)

A 32-bit ALU built **structurally from gate primitives**: a ripple-carry adder made of 32 full adders, a two's-complement subtractor and bitwise logic units, with an 8-to-1 multiplexer selecting the result.

This was a project exam. The task was to simulate a provided ALU design, find the modules producing wrong results and fix them.

## Supported Operations

| `alu_op` | Operation | Module |
|---|---|---|
| `0000` | A + B | `adder_32bit` (32 × `full_adder`) |
| `0001` | A − B | `subtractor_32bit` (A + ~B + 1) |
| `0010` | A AND B | `bitwise_and` |
| `0011` | A OR B | `bitwise_or` |
| `0100` | A XOR B | `bitwise_xor` |
| `0101` | A NOR B | `bitwise_nor` |

```
a, b ──► adder ──────┐
     ──► subtractor ─┤
     ──► AND ────────┤
     ──► OR ─────────┼──► mux_8to1 ──► result
     ──► XOR ────────┤        ▲
     ──► NOR ────────┘     alu_op
```

## Bugs Found & Fixed

1. **`full_adder.v`**: the carry-out term used `a & cin`. The correct term is `(a ⊕ b) & cin`, so the gate was changed to `and (and2_out, xor1_out, cin)`.
2. **`subtractor_32bit.v`**: the adder was instantiated with `.cin(1'b0)`. Two's-complement subtraction needs `A + ~B + 1`, so it was changed to `.cin(1'b1)`.

The details are in [`debugging-notes.txt`](debugging-notes.txt).

## Simulation

`alu_tb.v` applies one test vector per operation every 10 time units and prints each result with `$monitor`.

![ALU waveform](screenshots/waveform-1.png)

More waveforms are in [`screenshots/`](screenshots).

Run it with Icarus Verilog:

```bash
iverilog -o alu_sim alu_tb.v alu.v adder_32bit.v subtractor_32bit.v full_adder.v \
         bitwise_and.v bitwise_or.v bitwise_xor.v bitwise_nor.v mux_8to1.v
vvp alu_sim
```

It also works in ModelSim / Questa by compiling all `.v` files and simulating `alu_tb`.
