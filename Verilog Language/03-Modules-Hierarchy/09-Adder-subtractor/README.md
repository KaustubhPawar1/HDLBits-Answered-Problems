# Adder-Subtractor

**Section:** Verilog Language
**Subsection:** Modules: Hierarchy
**Difficulty:** Intermediate
**Status:** Completed

## Problem Description

An adder-subtractor can optionally negate one input, equivalent to inverting `b` and adding 1. The circuit can perform:

- `a + b` when `sub = 0`
- `a - b` when `sub = 1`

Instantiate two provided `add16` modules:

```verilog
module add16(
    input [15:0] a,
    input [15:0] b,
    input cin,
    output [15:0] sum,
    output cout
);
```

![Adder-subtractor circuit](images/circuit.png)

## Requirements

- Instantiate two `add16` modules.
- XOR `b` with 32 copies of `sub` to conditionally invert it.
- Connect `sub` to the first adder carry-in.
- Propagate the lower carry-out to the upper adder.
- Combine the lower and upper sums.

## Concepts Learned

- Adder-subtractor design
- Two's complement subtraction
- Replication operator
- Conditional XOR
- Carry propagation

## My Approach

I created `b_xor = b ^ {32{sub}}`. When `sub = 0`, this leaves `b` unchanged. When `sub = 1`, it inverts `b`, and the carry-in of 1 completes the two's complement subtraction.

```verilog
assign b_xor = b ^ {32{sub}};
```

## Verilog Solution

See [`solution.v`](solution.v).

## Simulation Results

The result matched `a + b` or `a - b` according to `sub`.

![Adder-subtractor simulation results](images/simulation_results.png)

## Reference

[HDLBits – Verilog Language: Module Addsub](https://hdlbits.01xz.net/wiki/Module_addsub)

