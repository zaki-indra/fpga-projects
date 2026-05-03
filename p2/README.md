# Project 2 -- 8-to-1 Multiplexer with Structural Modeling

This project implements an 8-to-1 multiplexer using **Structural Modeling** in Verilog. 

## Code Description
The module `p2` explicitly instantiates primitive logic gates (`not`, `and`, `or`) and wires them together, much like drawing a schematic diagram.
1. **Inverters**: The 3 selector bits (`sel[2:0]`) are inverted to create `not_s2`, `not_s1`, and `not_s0`.
2. **AND Gates**: Eight 4-input AND gates are used to decode the selector bits and pass the corresponding data bit (`d[0]` to `d[7]`).
3. **OR Gate**: A single 8-input OR gate combines the outputs of all AND gates to produce the final 1-bit output `y`.

## Relevant Material
Structural modeling is the lowest level of abstraction in Verilog (apart from switch-level). It describes a system as a collection of logic gates and the wires connecting them. While it provides fine-grained control over the exact hardware realization, it can be tedious and prone to errors for complex designs.