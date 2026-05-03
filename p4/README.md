# Project 4 -- 8-to-1 Multiplexer with Behavioral Modeling

This project implements an 8-to-1 multiplexer using **Behavioral Modeling** in Verilog.

## Code Description
The module `mux8to1_behavioral` (in `p4.v`) describes the multiplexer using an `always` block and a `case` statement.
- The `always @(*)` block triggers whenever any of its inputs (`d` or `sel`) change.
- The `case (sel)` statement evaluates the 3-bit selector and assigns the corresponding data bit to the output `y`.
- The output `y` is declared as a `reg` type because it is assigned a value inside a procedural block (the `always` block).

## Relevant Material
Behavioral modeling is the highest level of abstraction in Verilog. It describes what the circuit does rather than how it is built. It uses procedural blocks (`always`, `initial`) and high-level programming constructs like `if-else` and `case` statements. This approach is highly readable and is widely used for both combinational and sequential logic design. Note that variables assigned within procedural blocks must be of type `reg`, even if they ultimately synthesize to combinational logic (wires).