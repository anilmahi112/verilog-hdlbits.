// Kmap2: 4-variable K-map, written as Product of Sums (POS)
module top_module (
    input  a,
    input  b,
    input  c,
    input  d,
    output out );

    // each bracket is one sum (OR) term, all of them are ANDed together
    assign out = (c | ~d | ~b) & (~a | ~b | c) & (a | b | ~c | ~d) & (~a | ~c | d);

endmodule
