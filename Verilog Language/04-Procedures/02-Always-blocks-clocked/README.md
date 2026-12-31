# Always Blocks (Clocked)

**Section:** Verilog Language
**Subsection:** Procedures
**Difficulty:** Basic
**Status:** Completed

## Problem Description

Clocked `always` blocks describe sequential logic. A block triggered by `posedge clk` updates its output on the rising edge of the clock, typically using a flip-flop.

Verilog provides continuous assignments, blocking procedural assignments (`=`), and non-blocking procedural assignments (`<=`). Use blocking assignments in combinational blocks and non-blocking assignments in clocked blocks.

Build an XOR gate in three ways: with a continuous assignment, a combinational `always` block, and a clocked `always` block. The clocked output is delayed until a rising clock edge.

![Clocked always-block circuit](images/circuit.png)

## Requirements

- Create a `top_module` with inputs `clk`, `a`, and `b`.
- Drive `out_assign` using `assign`.
- Drive `out_always_comb` using `always @(*)`.
- Drive `out_always_ff` using `always @(posedge clk)`.
- Use a non-blocking assignment for the clocked output.

## Concepts Learned

- Clocked `always` blocks
- Positive clock edges
- Flip-flops and sequential behavior
- Blocking versus non-blocking assignments

## My Approach

I implemented the same XOR expression in all three styles. The first two outputs are combinational; the third updates only on the rising edge of `clk`.

```verilog
assign out_assign = a ^ b;
always @(*) out_always_comb = a ^ b;
always @(posedge clk) out_always_ff <= a ^ b;
```

## Verilog Solution

See [`solution.v`](solution.v).

## Simulation Results

The combinational outputs followed the XOR of the inputs immediately, while `out_always_ff` updated at clock edges.

![Clocked always-block simulation results](images/simulation_results.png)

## Reference

[HDLBits – Verilog Language: Alwaysblock2](https://hdlbits.01xz.net/wiki/Alwaysblock2)

