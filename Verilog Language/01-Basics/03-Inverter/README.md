# Inverter

**Section:** Verilog Language
**Subsection:** Basics
**Difficulty:** Basic
**Status:** Completed

## Problem Description

Create a module that implements a NOT gate.

This circuit is similar to a wire, but the connection between `in` and `out` is an inverter, also called a NOT gate. Use an `assign` statement to continuously drive the inverse of `in` onto `out`.

![Inverter circuit](images/circuit.png)

## Requirements

- Create a `top_module`.
- Declare a 1-bit `in` input.
- Declare a 1-bit `out` output.
- Continuously assign the inverse of `in` to `out`.

## Concepts Learned

- NOT gate behavior
- Verilog bitwise negation
- Continuous assignments

## My Approach

I used Verilog's bitwise negation operator with a continuous assignment:

```verilog
assign out = !in;
```

Whenever `in` is 0, `out` becomes 1. Whenever `in` is 1, `out` becomes 0.

## Verilog Solution

See [`solution.v`](solution.v).

## Simulation Results

The output is the logical inverse of the input for every tested value.

![Inverter simulation results](images/simulation_results.png)

## Reference

[HDLBits – Getting Started with Verilog: Inverter](https://hdlbits.01xz.net/wiki/Wire)

