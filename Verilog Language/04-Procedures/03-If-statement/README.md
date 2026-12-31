# If Statement

**Section:** Verilog Language
**Subsection:** Procedures
**Difficulty:** Basic
**Status:** Completed

## Problem Description

An `if` statement in a combinational block commonly describes a 2-to-1 multiplexer: choose one input when the condition is true and another when it is false.

```verilog
always @(*) begin
    if (condition)
        out = x;
    else
        out = y;
end
```

This is equivalent to a conditional continuous assignment:

```verilog
assign out = condition ? x : y;
```

For combinational logic, every branch must assign the output to avoid inferring a latch.

Build the mux twice: once with `assign` and once with a procedural `if`. Select `b` only when both `sel_b1` and `sel_b2` are true; otherwise select `a`.

![2-to-1 multiplexer](images/mux.png)

## Requirements

- Create a `top_module` with inputs `a`, `b`, `sel_b1`, and `sel_b2`.
- Drive `out_assign` using a conditional continuous assignment.
- Drive `out_always` using `always @(*)` and `if`.
- Choose `b` only when both select inputs are 1.

## Concepts Learned

- Conditional mux behavior
- Procedural `if` statements
- Conditional operator
- Complete assignment in combinational blocks

## My Approach

I used `sel_b1 & sel_b2` as the select condition in both implementations.

```verilog
assign out_assign = (sel_b1 & sel_b2) ? b : a;

always @(*) begin
    if (sel_b1 & sel_b2)
        out_always = b;
    else
        out_always = a;
end
```

## Verilog Solution

See [`solution.v`](solution.v).

## Simulation Results

Both outputs selected `b` only when both select signals were high; otherwise they selected `a`.

![If statement simulation results](images/simulation_results.png)

## Reference

[HDLBits – Verilog Language: Always if](https://hdlbits.01xz.net/wiki/Always_if)
