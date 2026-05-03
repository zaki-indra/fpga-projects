# Project 3 -- 8-to-1 Multiplexer with Dataflow Modeling

This project implements an 8-to-1 multiplexer using **Dataflow Modeling** in Verilog.

## Code Description
The module `p3` uses a single continuous assignment to describe the multiplexer:
```verilog
assign y = d[sel];
```
This single line succinctly uses the selector bits (`sel`) as an index to select the specific bit from the input data bus (`d`) and assigns it to the output `y`.

## Relevant Material
Dataflow modeling specifies the functionality of a circuit by showing how data flows through it. It heavily utilizes continuous assignments (`assign`) and expressions. This level of abstraction is higher than structural modeling and is very effective for expressing combinational logic concisely, letting the synthesis tool figure out the optimal gate-level implementation.