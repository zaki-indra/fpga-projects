module p1 (
    input wire switch_a,
    input wire switch_b,
    output wire led_and,
    output wire led_or,
    output wire led_xor
);

    // AND gate
    assign led_and = switch_a & switch_b;

    // OR gate
    assign led_or = switch_a | switch_b;

    // XOR (Exclusive OR) gate
    assign led_xor = switch_a ^ switch_b;

endmodule