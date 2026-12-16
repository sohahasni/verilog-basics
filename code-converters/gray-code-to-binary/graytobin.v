module graytobin(
    input wire g0, g1, g2, g3,
    output wire b0, b1, b2, b3
);

    // Gray to Binary conversion
    // MSB remains the same
    assign b3 = g3;

    // Each binary bit is obtained using XOR
    // of the previous binary bit and current Gray bit
    assign b2 = b3 ^ g2;
    assign b1 = b2 ^ g1;
    assign b0 = b1 ^ g0;

endmodule
