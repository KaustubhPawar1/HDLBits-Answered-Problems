# Priority Encoder

**Section:** Verilog Language
**Subsection:** Procedures
**Difficulty:** Basic
**Status:** Completed

## Problem Description

A priority encoder converts an input bit vector into the position of an asserted bit. This 4-bit implementation gives priority to the lowest-index asserted bit: `in[0]` has the highest priority, followed by `in[1]`, `in[2]`, and `in[3]`.

If no input bit is high, the output is zero. The output is also zero when `in[0]` is high, so both cases share the same encoded value.

## Requirements

- Create a `top_module`.
- Accept a 4-bit `in` input.
- Produce a 2-bit `pos` output.
- Encode the lowest-index high input bit.
- Output zero if all input bits are low.

## Concepts Learned

- Priority encoding
- Combinational `case` statements
- Mapping 4 input bits to a 2-bit position
- Handling the no-input case

## My Approach

I used a `case` statement for all input combinations. For combinations with multiple high bits, the lowest-index high bit determines `pos`.

| Input condition | `pos` |
|---|---:|
| `in[0]` is high | `2'b00` |
| Otherwise, `in[1]` is high | `2'b01` |
| Otherwise, `in[2]` is high | `2'b10` |
| Only `in[3]` is high | `2'b11` |
| No bits are high | `2'b00` |

## Verilog Solution

See [`solution.v`](solution.v).

## Simulation Results

The simulation output matched the priority-encoding behavior for all 16 input combinations.

![Priority encoder simulation results](images/simulation_results.png)

## Reference

[HDLBits – Verilog Language: Always case2](https://hdlbits.01xz.net/wiki/Always_case2)