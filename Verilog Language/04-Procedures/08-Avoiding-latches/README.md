# Avoiding Latches

**Section:** Verilog Language
**Subsection:** Procedures
**Difficulty:** Intermediate
**Status:** Completed

## Problem Description

Build a circuit that recognizes the four PS/2 keyboard arrow-key scancodes and asserts the corresponding output.

| Scancode | Arrow key |
|---|---|
| `16'he06b` | Left |
| `16'he072` | Down |
| `16'he074` | Right |
| `16'he075` | Up |
| Anything else | None |

The circuit has a 16-bit `scancode` input and four outputs. To avoid inferring latches, each output must receive a value for every possible input.

## Requirements

- Create a `top_module`.
- Recognize the four arrow-key scancodes.
- Assert only the corresponding arrow output for a matching scancode.
- Set every output low for unrecognized scancodes.
- Ensure all outputs are assigned on every combinational path.

## Concepts Learned

- Combinational `case` statements
- Default signal assignments
- Latch prevention
- Scancode decoding

## My Approach

I set all four outputs to zero at the beginning of the combinational block. The `case` statement then raises the matching output for recognized scancodes. For all other inputs, the default assignments remain in effect.

```verilog
always @(*) begin
    left = 1'b0;
    down = 1'b0;
    right = 1'b0;
    up = 1'b0;

    case (scancode)
        16'he06b: left = 1'b1;
        16'he072: down = 1'b1;
        16'he074: right = 1'b1;
        16'he075: up = 1'b1;
    endcase
end
```

## Verilog Solution

See [`solution.v`](solution.v).

## Simulation Results

The simulation verified each arrow-key decode and that all outputs remained low for other scancodes.

![Avoiding latches simulation results](images/simulation_results.png)

## Reference

[HDLBits – Verilog Language: Always nolatches](https://hdlbits.01xz.net/wiki/Always_nolatches)

