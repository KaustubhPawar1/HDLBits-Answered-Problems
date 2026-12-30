# Adder 1

**Section:** Verilog Language
**Subsection:** Modules: Hierarchy
**Difficulty:** Intermediate
**Status:** Completed

## Problem Description

Instantiate two provided `add16` modules to create a 32-bit ripple-carry adder. The lower adder receives carry-in 0 and produces the lower 16-bit sum and a carry-out. The upper adder uses that carry-out to calculate the upper 16-bit sum.

```verilog
module add16(
    input [15:0] a,
    input [15:0] b,
    input cin,
    output [15:0] sum,
    output cout
);
```

![32-bit adder circuit](images/circuit.png)

## Requirements

- Instantiate two `add16` modules.
- Set the lower adder's carry-in to 0.
- Connect the lower carry-out to the upper carry-in.
- Combine the lower and upper sums into a 32-bit result.

## Concepts Learned

- Ripple-carry addition
- Carry propagation
- 16-bit adder composition
- Module hierarchy

## My Approach

I split the inputs into lower and upper 16-bit halves. The lower adder started with carry-in 0, and its carry-out was passed to the upper adder.

```verilog
assign sum = {sum_add_2, sum_add_1};
```

## Verilog Solution

See [`solution.v`](solution.v).

## Simulation Results

The 32-bit sum matched the expected addition for all tested inputs.

![32-bit adder simulation results](images/simulation_results.png)

## Reference

[HDLBits – Verilog Language: Module Add](https://hdlbits.01xz.net/wiki/Module_add)

