# Carry-Select Adder

**Section:** Verilog Language
**Subsection:** Modules: Hierarchy
**Difficulty:** Intermediate
**Status:** Completed

## Problem Description

The lower 16 bits of two 32-bit numbers are added by a ripple-carry adder. To reduce delay, the upper 16-bit sum is computed twice: once assuming carry-in 0 and once assuming carry-in 1. The lower carry-out then selects the correct upper sum through a 16-bit 2-to-1 multiplexer.

Instantiate three `add16` modules to build the carry-select adder.

![Carry-select adder circuit](images/circuit.png)

## Requirements

- Instantiate three `add16` modules.
- Implement a 16-bit 2-to-1 multiplexer.
- Select the correct sum and carry-out.

## Concepts Learned

- Ripple carry adders
- Carry-select adders
- Module instantiation
- Multiplexers
- Carry-in and carry-out

## My Approach

The lower `add16` received carry-in 0 and produced `lower_cout`. Two upper adders calculated the upper sum with carry-in 0 and 1 in parallel. I used the lower carry-out to select the correct upper sum.

```verilog
assign upper_sum =
    ({16{~lower_cout}} & upper_sum_0)
  | ({16{ lower_cout}} & upper_sum_1);
```

## Verilog Solution

See [`solution.v`](solution.v).

## Simulation Results

The 32-bit sum matched the expected result for all tested inputs.

![Carry-select adder simulation results](images/simulation_results.png)

## Reference

[HDLBits – Module cseladd](https://hdlbits.01xz.net/wiki/Module_cseladd)