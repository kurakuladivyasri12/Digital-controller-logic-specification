
`timescale 1ns/1ps

module tb_digital_controller;

    reg clk;
    reg reset;
    reg enable;
    reg input_a;
    reg input_b;

    wire output_y;

    integer i;
    integer errors;
    reg expected;

    digital_controller dut (
        .clk(clk),
        .reset(reset),
        .enable(enable),
        .input_a(input_a),
        .input_b(input_b),
        .output_y(output_y)
    );

    // Clock generation
    initial clk = 0;
    always #5 clk = ~clk;

    initial begin

        errors = 0;

        reset = 0;
        enable = 0;
        input_a = 0;
        input_b = 0;

        $display("DIGITAL CONTROLLER SIMULATION");
        $display("--------------------------------------");
        $display("R EN A B | Y | Expected | Result");

        // Test all 16 combinations
        for (i = 0; i < 16; i = i + 1) begin

            @(negedge clk);

            {reset, enable, input_a, input_b} = i;

            expected = (~reset) & enable
                       & input_a & input_b;

            @(posedge clk);
            #1;

            if (output_y !== expected) begin
                $display("%b %b %b %b | %b | %b | FAIL",
                    reset, enable, input_a, input_b,
                    output_y, expected);

                errors = errors + 1;
            end
            else begin
                $display("%b %b %b %b | %b | %b | PASS",
                    reset, enable, input_a, input_b,
                    output_y, expected);
            end

        end

        $display("--------------------------------------");

        if (errors == 0)
            $display("SIMULATION PASSED: 16/16 TESTS");
        else
            $display("SIMULATION FAILED: %0d ERRORS", errors);

        $finish;

    end

endmodule
