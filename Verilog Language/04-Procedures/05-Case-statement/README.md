# Case Statement

**Section:** Verilog Language
**Subsection:** Procedures
**Difficulty:** Basic
**Status:** Completed

## Problem Description

A Verilog `case` statement compares one expression against a list of values and executes the matching branch. It is useful when a circuit has multiple selection options.

Build a 6-to-1 multiplexer with 4-bit data inputs. Select `data0` through `data5` for `sel` values 0 through 5. For all other select values, output 0. Assign an output in every branch to avoid inferring a latch.

## Requirements

- Create a `top_module`.
- Accept a 3-bit `sel` input and six 4-bit data inputs.
- Select the matching data input for `sel` values 0–5.
- Output `4'b0000` for other select values.
- Use a combinational `case` statement.

## Concepts Learned

- Combinational `case` statements
- Multiway selection
- Default branches
- Avoiding latch inference

## My Approach

I used `case (sel)` to map each valid select value to its data input and assigned zero in the `default` branch.

```verilog
case (sel)
    3'b000: out = data0;
    3'b001: out = data1;
    3'b010: out = data2;
    3'b011: out = data3;
    3'b100: out = data4;
    3'b101: out = data5;
    default: out = 4'b0000;
endcase
```

## Verilog Solution

See [`solution.v`](solution.v).

## Simulation Results

The output selected the requested data input for values 0–5 and returned zero for the remaining select values.

![Case statement simulation results](images/simulation_results.png)

## Reference

[HDLBits – Verilog Language: Always case](https://hdlbits.01xz.net/wiki/Always_case)

