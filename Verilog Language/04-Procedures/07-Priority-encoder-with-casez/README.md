# Priority Encoder with `casez`

**Section:** Verilog Language
**Subsection:** Procedures
**Difficulty:** Intermediate
**Status:** Completed

## Problem Description

Build an 8-bit priority encoder. Report the position of the least-significant high bit; if no input bits are high, report zero. For example, `8'b10010000` produces `3'd4`.

The `casez` statement treats `z` bits in a case item as don't-cares. This lets a priority encoder cover many input combinations using only a few patterns. Case items are considered in order, so earlier matching patterns have priority.

## Requirements

- Create a `top_module`.
- Accept an 8-bit `in` input.
- Produce a 3-bit `pos` output.
- Encode the least-significant high bit.
- Use `casez` patterns that ensure lower-index bits take priority.
- Output zero if no bits are high.

## Concepts Learned

- `casez` statements
- Don't-care matching
- Priority encoding
- Pattern ordering
- Default assignments

## My Approach

I wrote patterns from the least-significant bit upward. Each pattern fixes the first high bit and requires all lower-priority positions to be zero, while using `z` for the higher bits that do not affect the result.

```verilog
casez (in)
    8'bzzzzzzz1: pos = 0;
    8'bzzzzzz10: pos = 1;
    // Continue through bit 7.
    default: pos = 0;
endcase
```

## Verilog Solution

See [`solution.v`](solution.v).

## Simulation Results

The encoder reported the position of the first high bit from the least-significant end for all tested inputs.

![Priority encoder casez simulation results](images/simulation_results.png)

## Reference

[HDLBits – Verilog Language: Always casez](https://hdlbits.01xz.net/wiki/Always_casez)
