# AND Gate

**Section:** Verilog Language
**Subsection:** Basics
**Difficulty:** Basic
**Status:** Completed

## Problem Description

Create a module that implements an AND gate.

This circuit has three wires: `a`, `b`, and `out`. The input ports drive `a` and `b`, but `out` is not yet driven. Use a continuous assignment to drive `out` with the AND of `a` and `b`.

This circuit is similar to the NOT gate, but it has two inputs.

![AND gate circuit](images/circuit.png)

A signal is considered driven when it has a known logic value determined by something connected to it. Input wires are driven by signals outside the module, and `assign` statements drive a logic level onto a wire. A wire should not have more than one driver, and a wire with no driver has an undefined value.

## Requirements

- Create a `top_module`.
- Declare 1-bit inputs `a` and `b`.
- Declare a 1-bit `out` output.
- Continuously assign `out = a & b`.

## Concepts Learned

- AND gate behavior
- Verilog bitwise AND operator
- Continuous assignments
- Driven and undriven signals

## My Approach

I used the bitwise AND operator in a continuous assignment:

```verilog
assign out = a & b;
```

The output is 1 only when both inputs are 1.

## Verilog Solution

See [`solution.v`](solution.v).

## Simulation Results

The output followed the AND truth table for all tested input combinations.

![AND gate simulation results](images/simulated_results.png)

## Reference

[HDLBits – Getting Started with Verilog: AND Gate](https://hdlbits.01xz.net/wiki/Wire)

