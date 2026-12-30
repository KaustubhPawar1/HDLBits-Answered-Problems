# More Replication

**Section:** Verilog Language
**Subsection:** Vectors
**Difficulty:** Intermediate
**Status:** Completed

## Problem Description

Given five 1-bit signals `a`, `b`, `c`, `d`, and `e`, compute all 25 pairwise comparisons in a 25-bit output vector. Each output bit is 1 when the two compared bits are equal.

Example output assignments:

```verilog
out[24] = ~a ^ a;   // a == a, always 1
out[23] = ~a ^ b;
out[22] = ~a ^ c;
// ...
out[1]  = ~e ^ d;
out[0]  = ~e ^ e;
```

The comparison matrix can be formed more efficiently using replication and concatenation.

![25 pairwise comparison diagram](images/diagram.png)

## Requirements

- Create a `top_module`.
- Accept inputs `a`, `b`, `c`, `d`, and `e`.
- Produce a 25-bit `out` output.
- Compare every input with every input.
- Output 1 for equal bits and 0 for different bits.

## Concepts Learned

- Replication operator
- Vector concatenation
- XNOR pairwise comparison
- Constructing a 25-bit result

## My Approach

I constructed one repeated vector containing five copies of each input and one repeated vector containing each input concatenated five times. XNOR of those vectors produces the pairwise comparison matrix.

```verilog
assign out = {
    ~({5{a}} ^ {a, b, c, d, e}),
    ~({5{b}} ^ {a, b, c, d, e}),
    ~({5{c}} ^ {a, b, c, d, e}),
    ~({5{d}} ^ {a, b, c, d, e}),
    ~({5{e}} ^ {a, b, c, d, e})
};
```

## Verilog Solution

See [`solution.v`](solution.v).

## Simulation Results

No separate simulation image is currently present in the folder's `images` directory.

## Reference

[HDLBits – Verilog Language: Vector4](https://hdlbits.01xz.net/wiki/Vector4)
