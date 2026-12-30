# Modules and Vectors

**Section:** Verilog Language
**Subsection:** Modules: Hierarchy
**Difficulty:** Intermediate
**Status:** Completed

## Problem Description

This exercise extends the shift-register example to vector ports. The provided `my_dff8` module contains eight D flip-flops:

```verilog
module my_dff8(
    input clk,
    input [7:0] d,
    output [7:0] q
);
```

Instantiate three `my_dff8` modules and chain them as an 8-bit, three-stage shift register. Use `sel[1:0]` to select the input or the output after one, two, or three clock cycles.

![Modules and vectors circuit](images/circuit.png)

## Requirements

- Instantiate three `my_dff8` modules.
- Create an 8-bit shift register with three stages.
- Implement a 4-to-1 selection of the input and stage outputs.
- For `sel == 0`, 1, 2, or 3, select zero, one, two, or three cycles of delay.

## Concepts Learned

- Vector ports
- Module instantiation
- 8-bit shift registers
- 4-to-1 multiplexers
- Replication in multiplexer logic

## My Approach

I chained three 8-bit flip-flop modules through two internal 8-bit wires. I then used masked 8-bit expressions for each `sel` value so the multiplexer output selected exactly one stage.

## Verilog Solution

See [`solution.v`](solution.v).

## Simulation Results

The output changed according to the selected number of clock-cycle delays.

![Modules and vectors simulation results](images/simulation_results.png)

## Reference

[HDLBits – Verilog Language: Module Shift8](https://hdlbits.01xz.net/wiki/Module_shift8)

