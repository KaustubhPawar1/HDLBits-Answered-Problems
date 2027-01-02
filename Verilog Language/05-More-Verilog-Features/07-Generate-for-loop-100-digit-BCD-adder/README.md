# 100-Digit BCD Adder

**Section:** Verilog Language
**Subsection:** More Verilog Features
**Difficulty:** Intermediate
**Status:** Completed

## Problem Description

The provided `bcd_fadd` module adds two BCD digits and a carry-in, producing a 4-bit sum and carry-out:

```verilog
module bcd_fadd(
    input [3:0] a,
    input [3:0] b,
    input cin,
    output cout,
    output [3:0] sum
);
```

Instantiate 100 copies to build a ripple-carry adder for two 100-digit BCD values packed into 400-bit vectors. The top-level adder also accepts a carry-in and produces a final carry-out.

## Requirements

- Create a `top_module`.
- Accept two 400-bit packed BCD inputs and a carry-in.
- Instantiate 100 `bcd_fadd` modules using a generate loop.
- Ripple the carry between adjacent BCD digits.
- Produce the 400-bit sum and final carry-out.

## Concepts Learned

- Generate loops
- BCD arithmetic
- Packed vectors and indexed part-selects
- Ripple-carry structures
- Module instantiation

## My Approach

I used a 101-bit carry vector. The input carry initializes digit 0, each generated adder consumes one carry and produces the next, and the final carry vector element drives `cout`.

```verilog
assign carry[0] = cin;
assign cout = carry[100];

for (i = 0; i < 100; i = i + 1) begin : bcd_adders
    bcd_fadd adder (
        .a(a[i*4 +: 4]),
        .b(b[i*4 +: 4]),
        .cin(carry[i]),
        .cout(carry[i+1]),
        .sum(sum[i*4 +: 4])
    );
end
```

## Verilog Solution

See [`solution.v`](solution.v).

## Simulation Results

No simulation image is currently available in this problem's `images` folder.

## Reference

[HDLBits – Verilog Language: Bcdadd100](https://hdlbits.01xz.net/wiki/Bcdadd100)

