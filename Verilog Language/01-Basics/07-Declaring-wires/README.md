# Declaring Wires

**Section:** Verilog Language
**Subsection:** Basics
**Difficulty:** Basic
**Status:** Completed

## Problem Description

As circuits become more complex, additional wires are needed to connect internal components. A wire must be declared in the module before it is first used.

For example, `in` and `out` may be declared as module ports, while `not_in` must be declared inside the module:

```verilog
module top_module (
    input in,
    output out
);
    wire not_in;

    assign not_in = ~in;
    assign out = ~not_in;
endmodule
```

![Internal wire example](images/circuit.png)

The module above has three wires: `in`, `out`, and `not_in`. The first two are declared through the module ports, while `not_in` is an internal wire. The two `assign` statements create a pair of NOT gates.

## Requirements

- Create a `top_module`.
- Declare the required inputs and outputs.
- Create the two intermediate wires needed to connect the AND and OR gates.
- Use continuous assignments to implement the complete circuit.
- Note that the NOT gate can use `out` directly.

The practice circuit uses inputs `a`, `b`, `c`, and `d`, and produces `out` and `out_n`.

![Declaring wires practice circuit](images/circuit_2.png)

## Concepts Learned

- Internal wire declarations
- Connecting combinational gates
- Continuous assignments
- One driver feeding multiple inputs

## My Approach

I used two intermediate wires to connect the lower and upper AND gates to the OR gate. The OR result was assigned to `out`, and the inverted OR result was assigned to `out_n`.

## Verilog Solution

See [`solution.v`](solution.v).

## Simulation Results

The simulation verified both `out` and `out_n` for the tested input combinations.

![Declaring wires simulation results](images/simulation_results.png)

## Reference

[HDLBits – Getting Started with Verilog: Wire](https://hdlbits.01xz.net/wiki/Wire)

