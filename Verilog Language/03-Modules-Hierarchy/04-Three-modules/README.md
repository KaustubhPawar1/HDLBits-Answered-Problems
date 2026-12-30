# Three Modules

**Section:** Verilog Language
**Subsection:** Modules: Hierarchy
**Difficulty:** Intermediate
**Status:** Completed

## Problem Description

The provided `my_dff` module implements a D flip-flop:

```verilog
module my_dff(
    input clk,
    input d,
    output q
);
```

Instantiate three `my_dff` modules and chain them to create a three-stage shift register. Connect the `clk` port to every instance.

![Three modules circuit](images/circuit.png)

## Requirements

- Instantiate three `my_dff` modules.
- Share the `clk` signal across all instances.
- Connect each flip-flop output to the next flip-flop input.
- Declare internal wires for the first and second stage outputs.

## Concepts Learned

- Module chaining
- Internal wire declarations
- Shift registers
- D flip-flop instantiation

## My Approach

I declared two internal wires, then connected the input to the first flip-flop, the first output to the second, and the second output to the third.

```verilog
my_dff instance1(clk, d, instance1_q);
my_dff instance2(clk, instance1_q, instance2_q);
my_dff instance3(clk, instance2_q, q);
```

## Verilog Solution

See [`solution.v`](solution.v).

## Simulation Results

The output formed a three-clock-cycle delayed version of the input.

![Three modules simulation results](images/simulation_results.png)

## Reference

[HDLBits – Verilog Language: Module Shift](https://hdlbits.01xz.net/wiki/Module_shift)

