# Four-Input Gates

**Section:** Verilog Language
**Subsection:** Vectors
**Difficulty:** Basic
**Status:** Completed

## Problem Description

Build a combinational circuit with a 4-bit input `in[3:0]` and three outputs:

- `out_and`: output of a 4-input AND gate
- `out_or`: output of a 4-input OR gate
- `out_xor`: output of a 4-input XOR gate

## Requirements

- Create a `top_module`.
- Accept a 4-bit `in` input.
- Produce `out_and`, `out_or`, and `out_xor`.
- Use reduction operators across all four input bits.

## Concepts Learned

- Reduction AND
- Reduction OR
- Reduction XOR
- 4-input gate behavior
- Combinational logic

## My Approach

I used Verilog reduction operators to combine every bit of `in`:

```verilog
assign out_and = &in;
assign out_or  = |in;
assign out_xor = ^in;
```

`&in` is 1 only when all input bits are 1, `|in` is 1 when at least one bit is 1, and `^in` is 1 when an odd number of input bits are 1.

## Verilog Solution

See [`solution.v`](solution.v).

## Simulation Results

The outputs matched the four-input AND, OR, and XOR truth behavior.

![Four-input gates simulation results](images/simulation_results.png)

## Reference

[HDLBits – Verilog Language: Gates4](https://hdlbits.01xz.net/wiki/Gates4)

