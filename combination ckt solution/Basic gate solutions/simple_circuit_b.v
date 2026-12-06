// Simple circuit B: z = 1 when x and y are equal (XNOR)
module top_module (
    input  x,
    input  y,
    output z );

    assign z = ~(x ^ y);

endmodule
