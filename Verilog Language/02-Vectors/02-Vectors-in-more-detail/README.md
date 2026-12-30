# Vectors in More Detail

**Section:** Verilog Language
**Subsection:** Vectors
**Difficulty:** Basic
**Status:** Completed

## Problem Description

Vectors group related signals under one name. A vector declaration has this form:

```verilog
type [upper:lower] vector_name;
```

For example:

```verilog
wire [7:0] w;       // 8-bit wire
reg [4:1] x;        // 4-bit register
wire [0:7] b;       // 8-bit wire with big-endian indexing
```

A part-select accesses a range or individual bit of a vector:

```verilog
w[3:0]  // Lower four bits
x[1]    // A single bit
```

The practice problem requires splitting a 16-bit input into its upper and lower 8-bit halves.

## Requirements

- Create a `top_module`.
- Accept a 16-bit `in` input.
- Output the upper eight bits through `out_hi`.
- Output the lower eight bits through `out_lo`.
- Disable implicit net declarations with `` `default_nettype none ``.

## Concepts Learned

- Vector declarations
- Vector endianness
- Part-selects
- Implicit nets
- Upper and lower byte selection

## My Approach

I used part-selects to split `in` into two 8-bit values:

```verilog
assign out_hi = in[15:8];
assign out_lo = in[7:0];
```

I also added `` `default_nettype none `` to prevent undeclared nets from being created automatically.

## Verilog Solution

See [`solution.v`](solution.v).

## Simulation Results

The simulation verified that `out_hi` and `out_lo` matched the upper and lower halves of `in`.

![Vectors in more detail simulation results](images/simulation_results.png)

## Reference

[HDLBits – Verilog Language: Vector0](https://hdlbits.01xz.net/wiki/Vector0)
