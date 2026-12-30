# Bitwise Operators

**Section:** Verilog Language
**Subsection:** Vectors
**Difficulty:** Basic
**Status:** Completed

## Problem Description

Build a circuit with two 3-bit inputs that computes:

- the bitwise OR of `a` and `b`
- the logical OR of `a` and `b`
- the inverse of both vectors

Place `~b` in the upper half of `out_not` (`[5:3]`) and `~a` in the lower half (`[2:0]`).

![Bitwise operators circuit](images/circuit.png)

## Bitwise vs. Logical Operators

A bitwise operation processes corresponding bits of two N-bit vectors and produces an N-bit result. A logical operation treats each entire vector as a Boolean value and produces a 1-bit result:

- non-zero = true
- zero = false

## Requirements

- Create a `top_module`.
- Accept 3-bit inputs `a` and `b`.
- Produce a 3-bit `out_or_bitwise`.
- Produce a 1-bit `out_or_logical`.
- Produce a 6-bit `out_not`.
- Place `~b` in `out_not[5:3]` and `~a` in `out_not[2:0]`.

## Concepts Learned

- Bitwise OR
- Logical OR
- Bitwise NOT
- Vector slicing
- Bitwise versus logical operators

## My Approach

I used `|` for bitwise OR and `||` for logical OR. I used part-select assignments to place the two inverted vectors in separate halves of `out_not`.

```verilog
assign out_or_bitwise = a | b;
assign out_or_logical = a || b;
assign out_not[5:3] = ~b;
assign out_not[2:0] = ~a;
```

## Verilog Solution

See [`solution.v`](solution.v).

## Simulation Results

The waveforms show the difference between bitwise OR and logical OR:

![Bitwise operators simulation results](images/simulation_results.png)

## Reference

[HDLBits – Verilog Language: Vector4](https://hdlbits.01xz.net/wiki/Vector4)

