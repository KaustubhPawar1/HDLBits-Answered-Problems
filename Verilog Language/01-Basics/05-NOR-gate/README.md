# NOR Gate

**Section:** Verilog Language
**Subsection:** Basics
**Difficulty:** Basic
**Status:** Completed

## Problem Description

Create a module that implements a NOR gate. A NOR gate is an OR gate with its output inverted.

An `assign` statement drives a wire, or net, with a value. The assigned value can be a combinational function of any complexity, as long as it has no hidden state or memory. A continuous assignment recomputes the output whenever one of its inputs changes.

![NOR gate circuit](images/circuit.png)

## Requirements

- Create a `top_module`.
- Declare 1-bit inputs `a` and `b`.
- Declare a 1-bit `out` output.
- Continuously assign `out` to the inverse of `a OR b`.

## Concepts Learned

- NOR gate behavior
- Logical OR and negation operators
- Continuous assignments
- Combinational logic

## My Approach

I combined Verilog's logical OR and negation operators:

```verilog
assign out = !(a || b);
```

The output is 1 only when both inputs are 0.

## Verilog Solution

See [`solution.v`](solution.v).

## Simulation Results

The output matched the NOR truth table for all tested input combinations.

![NOR gate simulation results](images/simulated_results.png)

## Reference

[HDLBits – Getting Started with Verilog: NOR Gate](https://hdlbits.01xz.net/wiki/Wire)

