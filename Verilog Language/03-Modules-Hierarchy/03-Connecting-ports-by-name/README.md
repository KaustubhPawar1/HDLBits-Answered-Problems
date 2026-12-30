# Connecting Ports by Name

**Section:** Verilog Language
**Subsection:** Modules: Hierarchy
**Difficulty:** Basic
**Status:** Completed

## Problem Description

Instantiate `mod_a` and connect each submodule port to the corresponding top-level port by name.

| `mod_a` port | Top-level port |
|---|---|
| `out1` | `out1` |
| `out2` | `out2` |
| `in1` | `a` |
| `in2` | `b` |
| `in3` | `c` |
| `in4` | `d` |

![Connecting ports by name](images/circuit.png)

## Requirements

- Instantiate `mod_a`.
- Connect ports using `.port_name(signal_name)` syntax.
- Match both output ports and all four input ports by name.

## Concepts Learned

- Named module port connections
- Port mapping independent of declaration order
- Module instantiation

## My Approach

I used an explicit named connection for every port, making the mapping clear and independent of port order.

```verilog
mod_a instance1 (
    .out1(out1),
    .out2(out2),
    .in1(a),
    .in2(b),
    .in3(c),
    .in4(d)
);
```

## Verilog Solution

See [`solution.v`](solution.v).

## Simulation Results

The named-port connections produced the expected `out1` and `out2` signals.

![Port name simulation results](images/simulation_results.png)

## Reference

[HDLBits – Verilog Language: Module Name](https://hdlbits.01xz.net/wiki/Module_name)

