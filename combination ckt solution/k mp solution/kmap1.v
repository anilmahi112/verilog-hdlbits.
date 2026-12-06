// Kmap1: 3-variable K-map
// out is 0 only when a = b = c = 0, so out = a | b | c
// (this is the simplified form of: a&~b&~c | c | b&~c)
module top_module (
    input  a,
    input  b,
    input  c,
    output out );

    assign out = a | b | c;

endmodule
