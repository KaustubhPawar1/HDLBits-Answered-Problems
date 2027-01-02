# Reduction: Even Wider Gates

**Section:** Verilog Language
**Subsection:** More Verilog Features
**Difficulty:** Basic
**Status:** Completed

## Problem Description

Build a combinational circuit with a 100-bit input, `in[99:0]`, and three outputs:

- `out_and`: reduction AND of all 100 input bits
- `out_or`: reduction OR of all 100 input bits
- `out_xor`: reduction XOR of all 100 input bits

## Requirements

- Create a `top_module`.
- Accept a 100-bit `in` vector.
- Produce the three 1-bit reduction outputs.
- Use Verilog reduction operators.

## Concepts Learned

- Reduction operators
- Wide vector operations
- AND, OR, and XOR behavior

## My Approach

I applied each reduction operator directly to the full input vector:

```verilog
assign out_and = &in;
assign out_or  = |in;
assign out_xor = ^in;
```

## Verilog Solution

See [`solution.v`](solution.v).

## Simulation Results

The simulation checked the reduction outputs against the complete 100-bit input.

![100-bit reduction gates simulation results](images/simulation_results.png)

## Reference

[HDLBits – Verilog Language: Gates100](https://hdlbits.01xz.net/wiki/Gates100)
