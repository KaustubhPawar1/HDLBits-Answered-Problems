# Reduction Operators

**Section:** Verilog Language
**Subsection:** More Verilog Features
**Difficulty:** Basic
**Status:** Completed

## Problem Description

Reduction operators apply a bitwise operation across every bit of a vector and return a single bit:

```verilog
&a[3:0]  // AND of all four bits
|b[3:0]  // OR of all four bits
^c[2:0]  // XOR of all three bits
```

Inverting a reduction result produces NAND, NOR, or XNOR behavior. Use a reduction operator to compute the even-parity bit for an 8-bit input byte.

## Requirements

- Create a `top_module`.
- Accept an 8-bit `in` vector.
- Produce a 1-bit `parity` output.
- XOR all input bits using a reduction operator.

## Concepts Learned

- Reduction AND, OR, and XOR
- Unary operators on vectors
- XOR parity
- Combinational logic

## My Approach

I used the reduction XOR operator, which returns 1 when an odd number of input bits are set.

```verilog
assign parity = ^in;
```

Appending this parity bit to the data produces even parity.

## Verilog Solution

See [`solution.v`](solution.v).

## Simulation Results

No simulation image is currently available in this problem's `images` folder.

## Reference

[HDLBits – Verilog Language: Reduction](https://hdlbits.01xz.net/wiki/Reduction)