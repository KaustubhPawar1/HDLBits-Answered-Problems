# Conditional Ternary Operator

**Section:** Verilog Language
**Subsection:** More Verilog Features
**Difficulty:** Basic
**Status:** Completed

## Problem Description

The conditional ternary operator `condition ? if_true : if_false` selects one of two values, acting as a 2-to-1 multiplexer.

```verilog
assign out = sel ? b : a;
```

Use the conditional operator and unsigned comparisons to find the minimum of four 8-bit inputs: `a`, `b`, `c`, and `d`.

## Requirements

- Create a `top_module`.
- Accept four 8-bit unsigned inputs.
- Produce an 8-bit `min` output.
- Use conditional comparisons to determine the smallest input.

## Concepts Learned

- Ternary conditional operator
- 2-to-1 mux behavior
- Unsigned comparisons
- Composing intermediate results

## My Approach

I compared `a` with `b`, then compared that result with `c`, and finally compared the smallest value so far with `d`.

```verilog
wire [7:0] middle_1 = (a < b) ? a : b;
wire [7:0] middle_2 = (middle_1 < c) ? middle_1 : c;
assign min = (middle_2 < d) ? middle_2 : d;
```

## Verilog Solution

See [`solution.v`](solution.v).

## Simulation Results

The output matched the minimum of all four inputs for the tested cases.

![Conditional ternary operator simulation results](images/simulation_results.png)

## Reference

[HDLBits – Verilog Language: Conditional](https://hdlbits.01xz.net/wiki/Conditional)

