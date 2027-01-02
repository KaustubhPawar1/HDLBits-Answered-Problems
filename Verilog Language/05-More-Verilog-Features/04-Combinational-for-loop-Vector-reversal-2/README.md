# Vector Reversal 2 (100 Bits)

**Section:** Verilog Language
**Subsection:** More Verilog Features
**Difficulty:** Intermediate
**Status:** Completed

## Problem Description

Given a 100-bit input vector `[99:0]`, reverse its bit ordering. Each output bit should receive the input bit at the mirrored index:

```text
out[0]  = in[99]
out[1]  = in[98]
...
out[99] = in[0]
```

## Requirements

- Create a `top_module`.
- Accept a 100-bit `in` vector.
- Produce a 100-bit `out` vector.
- Reverse the bit order using a combinational loop.

## Concepts Learned

- Combinational `for` loops
- Vector indexing
- Bit-order reversal
- Procedural assignments

## My Approach

I iterated over all 100 output positions and copied from the corresponding reversed input index:

```verilog
for (i = 0; i < 100; i = i + 1)
    out[i] = in[99-i];
```

## Verilog Solution

See [`solution.v`](solution.v).

## Simulation Results

No simulation image is currently available in this problem's `images` folder.

## Reference

[HDLBits – Verilog Language: Vector Reversal 2](https://hdlbits.01xz.net/wiki/Vector100r)

