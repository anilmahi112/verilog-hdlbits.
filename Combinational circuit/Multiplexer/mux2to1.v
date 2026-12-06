// Problem 1: 2-to-1 multiplexer
// sel = 0 -> out = a, sel = 1 -> out = b
module top_module (
    input  a, b, sel,
    output out );

    assign out = sel ? b : a;

endmodule
