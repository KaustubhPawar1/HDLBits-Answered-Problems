# Carry-Select Adder

**Section:** Verilog Language
**Subsection:** Modules: Hierarchy
**Difficulty:** Intermediate
**Status:** Completed

## Problem Description

The first 16 bits of two 32-bit numbers are added by a ripple-carry adder. To reduce the delay of the upper 16-bit adder, the upper half is computed twice: once assuming the carry-in is 0 and once assuming the carry-in is 1. A fast 16-bit 2-to-1 multiplexer selects the correct upper sum and carry-out once the lower carry-out is known.

In this exercise, instantiate three `add16` modules to build the carry-select adder. The `add16` module adds two 16-bit numbers with a carry-in and produces a 16-bit sum and carry-out.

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

The first `add16` adds the least-significant 16-bit halves with a carry-in of 0. The remaining two `add16` modules add the most-significant halves in parallel, one with a carry-in of 0 and one with a carry-in of 1. The carry-out from the first adder selects the correct upper sum and final carry-out with a 16-bit 2-to-1 multiplexer.

## Verilog Solution

See [`solution.v`](solution.v).

## Simulation Results

Validated by the HDLBits carry-select adder exercise.

## Reference

[HDLBits – Module cseladd](https://hdlbits.01xz.net/wiki/Module_cseladd)