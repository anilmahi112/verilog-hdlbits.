// Problem 8: 7458 chip
// p1y = (p1a AND p1b AND p1c) OR (p1d AND p1e AND p1f)
// p2y = (p2a AND p2b) OR (p2c AND p2d)
module top_module (
    input  p1a, p1b, p1c, p1d, p1e, p1f,
    output p1y,
    input  p2a, p2b, p2c, p2d,
    output p2y );

    wire w1, w2, w3, w4;  // outputs of the AND gates

    assign w1  = p1a & p1b & p1c;
    assign w2  = p1d & p1e & p1f;
    assign w3  = p2a & p2b;
    assign w4  = p2c & p2d;

    assign p1y = w1 | w2;
    assign p2y = w3 | w4;

endmodule
