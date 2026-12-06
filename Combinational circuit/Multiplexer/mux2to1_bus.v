// Problem 2: 2-to-1 bus multiplexer (100-bit wide)
// sel = 0 -> out = a, sel = 1 -> out = b
module top_module (
    input  [99:0] a, b,
    input         sel,
    output [99:0] out );

    assign out = sel ? b : a;

endmodule
