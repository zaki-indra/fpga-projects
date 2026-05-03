// Structural Modeling: Manually placing and wiring gates
module p2 (
    input  [7:0] d,    // 8 data inputs (d[0] through d[7])
    input  [2:0] sel,  // 3-bit selector
    output       y     // 1-bit output
);

    wire not_s2, not_s1, not_s0;
    wire and_out[7:0];

    // 1. Invert the selector bits
    not g_not2 (not_s2, sel[2]);
    not g_not1 (not_s1, sel[1]);
    not g_not0 (not_s0, sel[0]);

    // 2. Create 4-input AND gates for each data line
    and g_and0 (and_out[0], d[0], not_s2, not_s1, not_s0); // sel = 000
    and g_and1 (and_out[1], d[1], not_s2, not_s1, sel[0]); // sel = 001
    and g_and2 (and_out[2], d[2], not_s2, sel[1], not_s0); // sel = 010
    and g_and3 (and_out[3], d[3], not_s2, sel[1], sel[0]); // sel = 011
    and g_and4 (and_out[4], d[4], sel[2], not_s1, not_s0); // sel = 100
    and g_and5 (and_out[5], d[5], sel[2], not_s1, sel[0]); // sel = 101
    and g_and6 (and_out[6], d[6], sel[2], sel[1], not_s0); // sel = 110
    and g_and7 (and_out[7], d[7], sel[2], sel[1], sel[0]); // sel = 111

    // 3. Funnel all the AND gate outputs into a single 8-input OR gate
    or g_or (y, and_out[0], and_out[1], and_out[2], and_out[3],
                and_out[4], and_out[5], and_out[6], and_out[7]);

endmodule