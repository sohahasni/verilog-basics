module graytobin_tb;

    // Testbench inputs (reg)
    reg g0, g1, g2, g3;

    // Testbench outputs (wire)
    wire b0, b1, b2, b3;

    // Instantiate the design
    graytobin uut (
        .g0(g0),
        .g1(g1),
        .g2(g2),
        .g3(g3),
        .b0(b0),
        .b1(b1),
        .b2(b2),
        .b3(b3)
    );

    integer i;

    initial begin

        $display("Gray Code | Binary Code");
        $display("-----------------------");

        // Apply all 16 Gray code combinations
        for (i = 0; i < 16; i = i + 1) begin

            {g3, g2, g1, g0} = i;

            #10;

            $display("   %b     |    %b",
                     {g3, g2, g1, g0},
                     {b3, b2, b1, b0});

        end

        $finish;
    end

endmodule
