# XNOR Gate

**Section:** Verilog Language
**Subsection:** Basics
**Difficulty:** Basic
**Status:** Completed

## Problem Description

Create a module that implements an XNOR gate.

![XNOR gate circuit](images/circuit.png)

## Requirements

- Create a `top_module`.
- Declare 1-bit inputs `a` and `b`.
- Declare a 1-bit `out` output.
- Continuously assign `out` to the inverse of `a XOR b`.

## Concepts Learned

- XNOR gate behavior
- XOR and negation operators
- Continuous assignments
- Combinational logic

## My Approach

I used the XOR operator and negated its result:

```verilog
assign out = !(a ^ b);
```

The output is 1 when `a` and `b` have the same value, and 0 when they differ.

## Verilog Solution

See [`solution.v`](solution.v).

## Simulation Results

The output matched the XNOR truth table for all tested input combinations.

![XNOR gate simulation results](images/simulated_results.png)

## Reference

[HDLBits – Getting Started with Verilog: XNOR Gate](https://hdlbits.01xz.net/wiki/Wire)

