// Problem 1: Three-variable K-map
// out is 0 only when a=b=c=0, otherwise 1
module top_module (
    input  a,
    input  b,
    input  c,
    output out );

    assign out = (a & ~b & ~c) | c | (b & ~c);

endmodule
