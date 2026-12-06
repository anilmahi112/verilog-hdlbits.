// Problem 4: Four-variable K-map (checkerboard pattern = XOR)
module top_module (
    input  a,
    input  b,
    input  c,
    input  d,
    output out );

    assign out = a ^ b ^ c ^ d;

endmodule
