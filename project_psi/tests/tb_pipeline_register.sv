`timescale 1ns/1ps

module tb_pipeline_register;
    logic        clk = 1'b0;
    logic        reset;
    logic        enable;
    logic        flush;
    logic        valid_in;
    logic [15:0] data_in;
    logic        valid_out;
    logic [15:0] data_out;
    logic        narrow_valid_out;
    logic [7:0]  narrow_data_out;
    bit          test_passed = 1'b0;
    int unsigned checks = 0;

    pipeline_register dut (.*);

    pipeline_register #(.WIDTH(8)) narrow_dut (
        .clk(clk),
        .reset(reset),
        .enable(enable),
        .flush(flush),
        .valid_in(valid_in),
        .data_in(data_in[7:0]),
        .valid_out(narrow_valid_out),
        .data_out(narrow_data_out)
    );

    always #5 clk = ~clk;

    task automatic step_and_expect(
        input bit          next_reset,
        input bit          next_enable,
        input bit          next_flush,
        input bit          next_valid,
        input logic [15:0] next_data,
        input bit          expected_valid,
        input logic [15:0] expected_data,
        input string       description
    );
        logic        previous_valid;
        logic [15:0] previous_data;
        logic        previous_narrow_valid;
        logic [7:0]  previous_narrow_data;

        @(negedge clk);
        previous_valid = valid_out;
        previous_data = data_out;
        previous_narrow_valid = narrow_valid_out;
        previous_narrow_data = narrow_data_out;

        reset = next_reset;
        enable = next_enable;
        flush = next_flush;
        valid_in = next_valid;
        data_in = next_data;
        #1;

        if (valid_out !== previous_valid ||
            narrow_valid_out !== previous_narrow_valid) begin
            $fatal(1, "%s: valid changed before the rising edge", description);
        end
        if ((previous_valid === 1'b1 && data_out !== previous_data) ||
            (previous_narrow_valid === 1'b1 &&
             narrow_data_out !== previous_narrow_data)) begin
            $fatal(1, "%s: valid payload changed before the rising edge",
                   description);
        end

        @(posedge clk);
        #1;
        if (valid_out !== expected_valid ||
            narrow_valid_out !== expected_valid) begin
            $fatal(1, "%s: expected valid=%b, got wide=%b narrow=%b",
                   description, expected_valid, valid_out, narrow_valid_out);
        end
        if (expected_valid &&
            (data_out !== expected_data ||
             narrow_data_out !== expected_data[7:0])) begin
            $fatal(1, "%s: expected data=%h/%h, got %h/%h",
                   description, expected_data, expected_data[7:0],
                   data_out, narrow_data_out);
        end
        checks++;
    endtask

    initial begin
        reset = 1'b1;
        enable = 1'b0;
        flush = 1'b0;
        valid_in = 1'b0;
        data_in = '0;

        // rst en fl valid  data     expected-valid/data
        step_and_expect(1, 1, 1, 1, 16'hFFFF, 0, '0,
                        "reset with capture and flush requested");
        step_and_expect(0, 1, 0, 1, 16'hA55A, 1, 16'hA55A,
                        "enabled capture");
        step_and_expect(0, 0, 0, 1, 16'h1234, 1, 16'hA55A,
                        "hold a valid entry");
        step_and_expect(0, 0, 0, 0, 16'hFFFF, 1, 16'hA55A,
                        "hold despite an invalid input");
        step_and_expect(0, 1, 0, 1, 16'h0FF0, 1, 16'h0FF0,
                        "replace a valid entry");
        step_and_expect(0, 1, 0, 0, 16'h4321, 0, '0,
                        "capture a bubble");
        step_and_expect(0, 0, 0, 1, 16'hCAFE, 0, '0,
                        "hold a bubble");
        step_and_expect(0, 1, 0, 1, 16'hBEEF, 1, 16'hBEEF,
                        "capture after a bubble");
        step_and_expect(0, 0, 1, 1, 16'h9876, 0, '0,
                        "flush overrides a stall");
        step_and_expect(0, 1, 0, 1, 16'h1357, 1, 16'h1357,
                        "capture after flush");
        step_and_expect(0, 1, 1, 1, 16'h2468, 0, '0,
                        "flush overrides capture");
        step_and_expect(0, 1, 0, 1, 16'h0AAA, 1, 16'h0AAA,
                        "restore a valid entry");
        step_and_expect(1, 0, 0, 1, 16'h5555, 0, '0,
                        "synchronous reset overrides a stall");
        step_and_expect(0, 0, 0, 1, 16'hFFFF, 0, '0,
                        "hold the reset bubble");
        step_and_expect(0, 1, 0, 1, 16'h8001, 1, 16'h8001,
                        "resume after reset");

        test_passed = 1'b1;
        $display("pipeline-register exercise: PASS (%0d checks, widths 16/8)",
                 checks);
        $finish;
    end

    initial begin
        #1000;
        $fatal(1, "pipeline-register exercise timed out");
    end
endmodule
