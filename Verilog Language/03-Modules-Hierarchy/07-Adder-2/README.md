# Adder 2

**Section:** Verilog Language
**Subsection:** Modules: Hierarchy
**Difficulty:** Intermediate
**Status:** Completed

## Problem Description

Create a circuit with two levels of hierarchy. `top_module` instantiates two copies of the provided `add16` module, and each `add16` internally requires 16 instances of a 1-bit `add1` module.

The design requires writing:

- `top_module`: two 16-bit adder instances
- `add1`: a 1-bit full adder

```verilog
module add16(
    input [15:0] a,
    input [15:0] b,
    input cin,
    output [15:0] sum,
    output cout
);

module add1(
    input a,
    input b,
    input cin,
    output sum,
    output cout
);
```

![Adder hierarchy circuit](images/circuit.png)

## Requirements

- Instantiate two `add16` modules.
- Implement `add1` as a 1-bit full adder.
- Set the lower 16-bit adder carry-in to 0.
- Propagate the lower carry-out to the upper adder.
- Combine both 16-bit sums into a 32-bit result.

## Concepts Learned

- Hierarchical module design
- Full adder logic
- Ripple-carry addition
- Carry propagation across modules

## My Approach

I implemented `add1` using XOR for sum calculation and OR of two AND terms for carry-out. I then used two `add16` instances to assemble a 32-bit adder.

```verilog
assign sum = sum_1 ^ cin;
assign cout = and_1 | and_2;
```

## Verilog Solution

See [`solution.v`](solution.v).

## Simulation Results

The 32-bit result matched the expected sum for all tested inputs.

![Adder 2 simulation results](images/simulation_results.png)

## Reference

[HDLBits – Verilog Language: Module Addsub](https://hdlbits.01xz.net/wiki/Module_fadd)

