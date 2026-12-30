# Vector Reversal 1

**Section:** Verilog Language
**Subsection:** Vectors
**Difficulty:** Basic
**Status:** Completed

## Problem Description

Given an 8-bit input vector `[7:0]`, reverse its bit ordering.

For example, `in[7:0] = 10110010` becomes `out[7:0] = 01001101`.

## Requirements

- Create a `top_module`.
- Accept an 8-bit `in` input.
- Produce an 8-bit `out` output.
- Assign `out[0]` from `in[7]` through `out[7]` from `in[0]`.

## Concepts Learned

- Bit ordering
- Vector concatenation
- Individual bit part-selects

## My Approach

I used concatenation to place `in[0]` through `in[7]` into the output in reverse index order.

```verilog
assign out = {
    in[0], in[1], in[2], in[3],
    in[4], in[5], in[6], in[7]
};
```

This is equivalent to reversing the vector with an explicit concatenation.

## Verilog Solution

See [`solution.v`](solution.v).

## Simulation Results

The output was the bit-reversed form of the input vector.

![Vector reversal simulation results](images/simulation_results.png)

## Reference

[HDLBits – Verilog Language: Vector5](https://hdlbits.01xz.net/wiki/Vector5)

