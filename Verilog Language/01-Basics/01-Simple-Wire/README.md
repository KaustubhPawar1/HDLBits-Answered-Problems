# Simple Wire

**Section:** Verilog Language
**Subsection:** Basics
**Difficulty:** Basic
**Status:** Completed

## Problem Description

Create a module with one input and one output that behaves like a wire.

Unlike physical wires, wires and other Verilog signals are directional. Information flows from a source, also called a driver, toward a sink. In a continuous assignment:

```verilog
assign left_side = right_side;
```

the value on the right side is continuously driven onto the wire on the left side. A continuous assignment is active whenever the right-side value changes.

Module ports also have directions. An input port is driven by something outside the module, while an output port drives an external signal. From inside the module, an input port is a source and an output port is a sink.

The diagram below shows how the module and its ports correspond to the Verilog code. The module declarations create the black portions of the circuit, and a continuous assignment creates the green wire that connects `in` to `out`.

![Simple wire circuit](images/circuit.png)

## Requirements

- Create a `top_module`.
- Declare a 1-bit `in` input.
- Declare a 1-bit `out` output.
- Continuously assign `in` to `out`.

## Concepts Learned

- Verilog module structure
- Input and output ports
- Continuous assignments
- Directional signals

## My Approach

I connected the input directly to the output using a continuous assignment:

```verilog
assign out = in;
```

This makes `out` continuously follow the value of `in`.

## Verilog Solution

See [`solution.v`](solution.v).

## Simulation Results

The simulated input and output values match, with no mismatch reported.

![Simple wire simulation results](images/simulation_results.png)

## Reference

[HDLBits – Getting Started with Verilog: Wire](https://hdlbits.01xz.net/wiki/Wire)

