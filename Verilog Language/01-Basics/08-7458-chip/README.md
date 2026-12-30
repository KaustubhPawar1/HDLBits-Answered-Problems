# 7458 Chip

**Section:** Verilog Language
**Subsection:** Basics
**Difficulty:** Basic
**Status:** Completed

## Problem Description

The 7458 is a chip containing four AND gates and two OR gates.

Create a module with the same functionality as the 7458 chip. It has 10 inputs and two outputs. You may directly assign each output from a combination of the inputs, or declare four intermediate wires driven by the outputs of the AND gates.

![7458 chip circuit](images/circuit.png)

## Requirements

- Create a `top_module`.
- Declare the six inputs `p1a` through `p1f`.
- Declare the four inputs `p2a` through `p2d`.
- Produce outputs `p1y` and `p2y`.
- Implement the chip's two OR gates, with the AND gate combinations feeding them.

## Concepts Learned

- Combinational logic
- AND and OR gates
- Internal wire declarations
- Connecting multiple logic gates
- Module input and output ports

## My Approach

I declared four intermediate wires for the outputs of the AND gates. One OR gate combined the appropriate AND outputs to produce `p1y`, and the other produced `p2y`.

```verilog
assign p1y = (and_a_c_b || and_f_e_d);
assign p2y = (and_c_d || and_a_b);
```

## Verilog Solution

See [`solution.v`](solution.v).

## Simulation Results

The two outputs matched the expected behavior of the 7458 circuit for all tested inputs.

![7458 chip simulation results](images/simulation_results.png)

## Reference

[HDLBits – Getting Started with Verilog: 7458 Chip](https://hdlbits.01xz.net/wiki/Wire)

