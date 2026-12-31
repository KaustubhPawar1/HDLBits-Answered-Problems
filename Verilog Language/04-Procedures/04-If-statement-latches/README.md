# If Statement Latches

**Section:** Verilog Language
**Subsection:** Procedures
**Difficulty:** Basic
**Status:** Completed

## Problem Description

Combinational logic must assign every output under every possible condition. If a procedural block leaves an output unassigned on some path, Verilog keeps its previous value, which requires storage and infers a latch.

Fix the incomplete `if` statements so that:

- The computer is shut off only when `cpu_overheated` is true.
- Driving continues only if the destination has not been reached and the gas tank is not empty.

![Latch inference illustration](images/circuit.png)

## Requirements

- Assign `shut_off_computer` for both values of `cpu_overheated`.
- Assign `keep_driving` for all combinations of `arrived` and `gas_tank_empty`.
- Avoid inferring latches by providing complete assignments.

## Concepts Learned

- Latch inference
- Complete combinational assignments
- `if`/`else` branches
- Combinational output behavior

## My Approach

I added `else` branches so both outputs are explicitly assigned regardless of their conditions.

```verilog
if (cpu_overheated)
    shut_off_computer = 1;
else
    shut_off_computer = 0;

if (~arrived)
    keep_driving = ~gas_tank_empty;
else
    keep_driving = 0;
```

## Verilog Solution

See [`solution.v`](solution.v).

## Simulation Results

The outputs followed the requested conditions for all tested input combinations.

![If statement latches simulation results](images/simulation_results.png)

## Reference

[HDLBits – Verilog Language: Always if2](https://hdlbits.01xz.net/wiki/Always_if2)
