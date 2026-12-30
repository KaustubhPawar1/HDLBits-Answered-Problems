# Vector Concatenation Operator

**Section:** Verilog Language
**Subsection:** Vectors
**Difficulty:** Basic
**Status:** Completed

## Problem Description

The concatenation operator `{a, b, c}` combines smaller vectors into a larger vector.

```verilog
{3'b111, 3'b000}       // 6'b111000
{1'b1, 1'b0, 3'b101}   // 5'b10101
{4'ha, 4'd10}          // 8'b10101010
```

Every concatenated component must have a known width. For example, `{1, 2, 3}` is invalid because unsized constants do not provide widths.

Given six 5-bit input vectors `a`, `b`, `c`, `d`, `e`, and `f`, concatenate them in that order with `2'b11`. The 32-bit result is then split across four 8-bit outputs: `w`, `x`, `y`, and `z`.

## Requirements

- Create a `top_module`.
- Accept six 5-bit inputs.
- Produce four 8-bit outputs.
- Concatenate `a`, `b`, `c`, `d`, `e`, `f`, and `2'b11`.
- Assign the concatenated 32-bit value to `{w, x, y, z}`.

## Concepts Learned

- Vector concatenation
- Sized constants
- Concatenation assignment
- Splitting a 32-bit result into four 8-bit outputs

## My Approach

I concatenated all six 5-bit inputs followed by two 1 bits. Because the concatenation has 32 bits, assigning it to `{w, x, y, z}` assigns the appropriate eight bits to each output.

```verilog
assign {w, x, y, z} = {a, b, c, d, e, f, 2'b11};
```

## Verilog Solution

See [`solution.v`](solution.v).

## Simulation Results

The simulation verified that the concatenated input values and trailing `11` appeared across the four output vectors.

![Vector concatenation simulation results](images/simulation_results.png)

## Reference

[HDLBits – Verilog Language: Vector3](https://hdlbits.01xz.net/wiki/Vector3)