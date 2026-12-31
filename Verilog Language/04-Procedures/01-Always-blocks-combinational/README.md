# Always Blocks (Combinational)

**Section:** Verilog Language
**Subsection:** Procedures
**Difficulty:** Basic
**Status:** Completed

## Problem Description

Combinational logic can be described using continuous assignments or a combinational `always` block. Both forms recompute their outputs whenever an input changes.

```verilog
assign out1 = a & b;
always @(*) out2 = a & b;
```

For combinational `always` blocks, use `@(*)` so every input signal is included in the sensitivity list. In Verilog, a continuous assignment drives a net such as `wire`, while a procedural assignment in an `always` block assigns to a variable such as `reg`.

Build an AND gate using both an `assign` statement and a combinational `always` block.

![Combinational always-block circuit](images/circuit.png)

## Requirements

- Create a `top_module` with inputs `a` and `b`.
- Drive `out_assign` using a continuous assignment.
- Drive `out_alwaysblock` using `always @(*)`.
- Make both outputs equal to `a & b`.

## Concepts Learned

- Combinational `always` blocks
- Continuous versus procedural assignments
- `@(*)` sensitivity lists
- `wire` and `reg` declarations

## My Approach

I described the same AND function in both required styles:

```verilog
assign out_assign = a & b;
always @(*) out_alwaysblock = a & b;
```

## Verilog Solution

See [`solution.v`](solution.v).

## Simulation Results

Both outputs matched the AND function for every tested input combination.

![Combinational always-block simulation results](images/simulations_result.png)

## Reference

[HDLBits – Verilog Language: Alwaysblock1](https://hdlbits.01xz.net/wiki/Alwaysblock1)

