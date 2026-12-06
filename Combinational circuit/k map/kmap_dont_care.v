// Problem 6: K-map with don't-care conditions
// x is declared [4:1], so x[1] is the lowest bit and x[4] the highest
module top_module (
    input  [4:1] x,
    output       f );

    assign f = (x[2] & x[4]) | (x[3] & x[4]) | (x[3] & ~x[1]);

endmodule
