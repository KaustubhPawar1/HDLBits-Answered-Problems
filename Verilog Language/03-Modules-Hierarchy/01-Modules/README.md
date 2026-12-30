# Modules

**Section:** Verilog Language
**Subsection:** Modules: Hierarchy
**Difficulty:** Basic
**Status:** Completed

## Problem Description

Complex circuits are built by composing larger modules from smaller modules and other Verilog logic. This creates a hierarchy because modules can contain instances of other modules.

Create one instance of `mod_a` and connect its three ports, `in1`, `in2`, and `out`, to the top-level ports `a`, `b`, and `out`.

```verilog
module mod_a (
    input in1,
    input in2,
    output out
);
    // Module body
endmodule
```

![Modules circuit](images/circuit.png)

## Requirements

- Instantiate `mod_a`.
- Connect `a` to `in1`.
- Connect `b` to `in2`.
- Connect `out` to the output port.
- Use either positional or named port connections.

## Concepts Learned

- Module hierarchy
- Module instantiation
- Named port connections
- Positional port connections

## My Approach

I instantiated `mod_a` and used named port connections so each external signal was explicitly matched to the submodule port.

```verilog
mod_a instance1 (
    .in1(a),
    .in2(b),
    .out(out)
);
```

## Verilog Solution

See [`solution.v`](solution.v).

## Simulation Results

The instance output matched the expected behavior for all tested inputs.

![Modules simulation results](images/simulation_results.png)

## Reference

[HDLBits – Verilog Language: Module](https://hdlbits.01xz.net/wiki/Module)

