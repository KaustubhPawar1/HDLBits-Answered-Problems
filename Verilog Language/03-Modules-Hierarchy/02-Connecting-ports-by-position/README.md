# Connecting Ports by Position

**Section:** Verilog Language
**Subsection:** Modules: Hierarchy
**Difficulty:** Basic
**Status:** Completed

## Problem Description

Instantiate `mod_a`, which has two outputs followed by four inputs. Connect the ports by position to the top-level ports `out1`, `out2`, `a`, `b`, `c`, and `d`, in that order.

```verilog
module mod_a (
    output,
    output,
    input,
    input,
    input,
    input
);
```

![Connecting ports by position](images/circuit.png)

## Requirements

- Instantiate `mod_a`.
- Connect ports in declaration order.
- Use `out1` and `out2` for the first two ports.
- Use `a`, `b`, `c`, and `d` for the remaining ports.

## Concepts Learned

- Positional module port connections
- Module instantiation
- Output and input port ordering

## My Approach

I listed the external signals in the same order as the submodule declaration:

```verilog
mod_a instance1(out1, out2, a, b, c, d);
```

## Verilog Solution

See [`solution.v`](solution.v).

## Simulation Results

The instantiated module produced both outputs from the expected input connections.

![Port position simulation results](images/simulation_results.png)

## Reference

[HDLBits – Verilog Language: Module Pos](https://hdlbits.01xz.net/wiki/Module_pos)

