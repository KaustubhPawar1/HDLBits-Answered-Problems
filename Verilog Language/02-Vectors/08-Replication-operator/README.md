# Replication Operator

**Section:** Verilog Language
**Subsection:** Vectors
**Difficulty:** Basic
**Status:** Completed

## Problem Description

The concatenation operator joins vectors, but the replication operator repeats a vector a fixed number of times:

```verilog
{num{vector}}
```

Examples:

```verilog
{5{1'b1}}           // 5'b11111
{2{a, b, c}}        // {a, b, c, a, b, c}
{3'd5, {2{3'd6}}}   // 9'b101110110
```

Sign extension preserves a signed value when increasing its width. It is performed by replicating the sign bit, the most-significant bit, before the original number.

Build a circuit that sign-extends an 8-bit input to 32 bits. Replicate `in[7]` 24 times and concatenate it with `in`.

## Requirements

- Create a `top_module`.
- Accept an 8-bit `in` input.
- Produce a 32-bit `out` output.
- Replicate `in[7]` 24 times.
- Concatenate the repeated sign bit with `in`.

## Concepts Learned

- Replication operator
- Concatenation
- Sign extension
- Signed values in fixed-width vectors

## My Approach

I used `{{24{in[7]}}, in}` to add 24 copies of the sign bit in front of the original 8 bits.

```verilog
assign out = {{24{in[7]}}, in};
```

## Verilog Solution

See [`solution.v`](solution.v).

## Simulation Results

No simulation image is currently present in the folder's `images` directory.

## Reference

[HDLBits – Verilog Language: Vector7](https://hdlbits.01xz.net/wiki/Vector7)

