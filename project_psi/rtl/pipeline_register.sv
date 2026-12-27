// One pipeline entry: a payload plus a valid bit.
module pipeline_register #(
    parameter int unsigned WIDTH = 16
) (
    input  logic             clk,
    input  logic             reset,
    input  logic             enable,
    input  logic             flush,
    input  logic             valid_in,
    input  logic [WIDTH-1:0] data_in,
    output logic             valid_out,
    output logic [WIDTH-1:0] data_out
);
    // TODO: implement synchronous storage and the reset/flush/enable contract.
endmodule
