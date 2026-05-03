# Project 1 -- Simple Gates

This project demonstrates the implementation of fundamental logic gates in Verilog. It serves as an introduction to basic hardware description.

## Code Description
The module `p1` takes two input switches (`switch_a` and `switch_b`) and produces three outputs using basic Verilog bitwise operators:
- **AND gate** (`led_and`): Uses the `&` operator. Output is high only when both inputs are high.
- **OR gate** (`led_or`): Uses the `|` operator. Output is high when at least one input is high.
- **XOR gate** (`led_xor`): Uses the `^` operator. Output is high when inputs are different.

## Relevant Material
In Verilog, bitwise operators operate on each bit of the operands. Continuous assignments (`assign`) are used to drive values onto `wire` variables. They represent combinational logic where the output is updated immediately whenever an input changes.