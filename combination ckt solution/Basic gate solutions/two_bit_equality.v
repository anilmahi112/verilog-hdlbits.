// Two-bit equality: z = 1 when A and B are the same
module top_module (
    input  [1:0] A,
    input  [1:0] B,
    output       z );

    assign z = (A == B);

endmodule
