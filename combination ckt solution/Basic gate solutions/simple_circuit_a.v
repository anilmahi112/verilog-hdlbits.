// Simple circuit A: z = (x XOR y) AND x
module top_module (
    input  x,
    input  y,
    output z );

    assign z = (x ^ y) & x;

endmodule
