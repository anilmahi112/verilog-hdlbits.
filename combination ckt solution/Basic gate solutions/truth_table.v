// Truth table: f = 1 for x3x2x1 = 010, 011, 101, 111
// f = (NOT x3 AND x2) OR (x3 AND x1)
module top_module (
    input  x3,
    input  x2,
    input  x1,
    output f );

    assign f = (~x3 & x2) | (x3 & x1);

endmodule
