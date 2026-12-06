// Problem 6: XNOR gate
module top_module (
    input  a,
    input  b,
    output out );

    assign out = ~(a ^ b);

endmodule
