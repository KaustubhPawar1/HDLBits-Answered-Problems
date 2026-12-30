# Vector Part-Select

**Section:** Verilog Language
**Subsection:** Vectors
**Difficulty:** Basic
**Status:** Completed

## Problem Description

A 32-bit vector can be treated as four bytes:

- bits `[31:24]`
- bits `[23:16]`
- bits `[15:8]`
- bits `[7:0]`

Build a circuit that reverses the byte order of the 32-bit input word.

```text
AaaaaaaaBbbbbbbbCcccccccDddddddd
            ↓
DdddddddCcccccccBbbbbbbbAaaaaaaa
```

This operation is commonly used to change endianness between systems.

## Requirements

- Create a `top_module`.
- Accept a 32-bit `in` input.
- Produce a 32-bit `out` output.
- Assign each output byte to the corresponding reversed input byte.

## Concepts Learned

- Vector part-selects
- 32-bit word byte layout
- Endianness conversion
- Multiple continuous assignments

## My Approach

I used byte-range part-selects to move the least-significant input byte to the most-significant output position and continue reversing the remaining bytes.

```verilog
assign out[31:24] = in[7:0];
assign out[23:16] = in[15:8];
assign out[15:8]  = in[23:16];
assign out[7:0]   = in[31:24];
```

## Verilog Solution

See [`solution.v`](solution.v).

## Simulation Results

The simulation verified that the four input bytes appeared in reverse order in the output.

![Vector part-select simulation results](images/simulation_results.png)

## Reference

[HDLBits – Verilog Language: Vector2](https://hdlbits.01xz.net/wiki/Vector2)

