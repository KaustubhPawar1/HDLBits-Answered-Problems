# Vectors

**Section:** Verilog Language
**Subsection:** Vectors
**Difficulty:** Basic
**Status:** Completed

## Problem Description

Vectors group related signals under one name. For example, `wire [7:0] w` declares an 8-bit vector equivalent to eight separate wires.

Vector declarations place the dimensions before the vector name. A part-select places the bit position after the vector name:

```verilog
wire [99:0] my_vector;
assign out = my_vector[10];
```

Build a circuit with one 3-bit input that outputs the complete vector and also splits it into three separate 1-bit outputs:

- `o0` = `vec[0]`
- `o1` = `vec[1]`
- `o2` = `vec[2]`

In a diagram, a tick mark with a number indicates the width of a vector or bus rather than drawing a separate line for every bit.

![Vectors circuit](images/circuit.png)

## Requirements

- Create a `top_module`.
- Accept a 3-bit `vec` input.
- Output `vec` through `outv`.
- Split `vec` into outputs `o0`, `o1`, and `o2`.
- Use `vec[0]`, `vec[1]`, and `vec[2]` for the individual bits.

## Concepts Learned

- Vector declarations
- Vector widths
- Bit indexing
- Vector-to-scalar connections

## My Approach

I assigned the complete input vector directly to `outv`, then assigned each scalar output from the corresponding bit of `vec`.

```verilog
assign outv = vec;
assign o0 = vec[0];
assign o1 = vec[1];
assign o2 = vec[2];
```

## Verilog Solution

See [`solution.v`](solution.v).

## Simulation Results

The 3-bit vector and all three split outputs matched the expected input values.

![Vectors simulation results](images/simulation_results.png)

## Reference

[HDLBits – Verilog Language: Vectors](https://hdlbits.01xz.net/wiki/Vector1)

