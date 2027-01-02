# 255-Bit Population Count

**Section:** Verilog Language
**Subsection:** More Verilog Features
**Difficulty:** Intermediate
**Status:** Completed

## Problem Description

A population-count circuit counts the number of 1 bits in an input vector. Build a population counter for a 255-bit input.

## Requirements

- Create a `top_module`.
- Accept a 255-bit `in` vector.
- Produce an 8-bit `out` count.
- Count every set bit in the input.

## Concepts Learned

- Combinational `for` loops
- Conditional accumulation
- Population count
- Sizing outputs for a maximum count

## My Approach

I initialized the output count to zero, then iterated through every input bit and incremented the count whenever that bit was set.

```verilog
out = 0;
for (i = 0; i < 255; i = i + 1)
    if (in[i])
        out = out + 1;
```

An 8-bit output can represent all possible counts from 0 to 255.

## Verilog Solution

See [`solution.v`](solution.v).

## Simulation Results

The simulation verified that the output equals the number of set bits in the input vector.

![255-bit population count simulation results](images/simulation_results.png)

## Reference

[HDLBits – Verilog Language: Count1to255](https://hdlbits.01xz.net/wiki/Count1to255)

