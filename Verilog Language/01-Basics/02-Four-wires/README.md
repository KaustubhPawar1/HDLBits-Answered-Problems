# Four Wires

**Section:** Verilog Language
**Subsection:** Basics
**Difficulty:** Basic
**Status:** Completed

## Problem Description

Create a module with three inputs and four outputs that makes these connections:

- `a` → `w`
- `b` → `x`
- `b` → `y`
- `c` → `z`

The diagram below illustrates how each part of the circuit corresponds to the Verilog code. From outside the module, there are three input ports and four output ports.

![Four wires circuit](images/circuit.png)

When there are multiple `assign` statements, their order in the code does not matter. Unlike a programming language, continuous assignments describe connections between signals rather than sequential copy operations.

The green arrows represent connections between wires, but are not wires themselves. The module already has seven declared wires named `a`, `b`, `c`, `w`, `x`, `y`, and `z`. Input and output declarations implicitly declare wires unless a different net or variable type is specified.

## Requirements

- Create a `top_module`.
- Declare inputs `a`, `b`, and `c`.
- Declare outputs `w`, `x`, `y`, and `z`.
- Continuously connect:
  - `w = a`
  - `x = b`
  - `y = b`
  - `z = c`

## Concepts Learned

- Multiple module ports
- Continuous assignments
- One source driving multiple outputs
- Implicit wire declarations

## My Approach

I used one continuous assignment for each output connection. Because `b` can drive both `x` and `y`, the same input is assigned to two different output ports.

```verilog
assign w = a;
assign x = b;
assign y = b;
assign z = c;
```

## Verilog Solution

See [`solution.v`](solution.v).

## Simulation Results

The outputs matched the expected connections: `w` followed `a`, `x` and `y` followed `b`, and `z` followed `c`. No mismatch was reported.

![Four wires simulation results](images/simulation_results.png)

## Reference

[HDLBits – Getting Started with Verilog: Four Wires](https://hdlbits.01xz.net/wiki/Wire)

