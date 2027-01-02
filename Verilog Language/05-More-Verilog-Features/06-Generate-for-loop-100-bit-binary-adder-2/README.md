# 100-Bit Binary Adder

**Section:** Verilog Language
**Subsection:** More Verilog Features
**Difficulty:** Intermediate
**Status:** Completed

## Problem Description

Build a 100-bit ripple-carry adder from full-adder instances. The circuit adds two 100-bit values and a carry-in to produce a 100-bit sum. It also exposes the carry-out from every bit; `cout[99]` is the final carry-out.

The full-adder module computes one bit of sum and carry:

```verilog
module full_adder(
    input a,
    input b,
    input cin,
    output sum,
    output cout
);
```

## Requirements

- Create a `top_module`.
- Accept 100-bit inputs `a` and `b`, plus `cin`.
- Produce the 100-bit `sum` and per-bit `cout` vectors.
- Connect each full-adder carry-out to the next bit's carry-in.
- Implement the full-adder logic.

## Concepts Learned

- Generate loops
- Ripple-carry adders
- Full-adder logic
- Carry propagation
- Generate-time module instantiation

## My Approach

I connected the least-significant full adder to `cin`, then used a generate loop to instantiate the remaining full adders. Each stage uses the preceding stage's carry-out.

```verilog
for (i = 1; i < 100; i = i + 1) begin : adders
    full_adder adder(a[i], b[i], cout[i-1], sum[i], cout[i]);
end
```

## Verilog Solution

See [`solution.v`](solution.v).

## Simulation Results

No simulation image is currently available in this problem's `images` folder.

## Reference

[HDLBits – Verilog Language: Bcdadd100](https://hdlbits.01xz.net/wiki/Exams/ece241_2014_q1c)