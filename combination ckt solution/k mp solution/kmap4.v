// Kmap4: 4-variable K-map with a checkerboard pattern = XOR of all inputs
module top_module (
    input  a,
    input  b,
    input  c,
    input  d,
    output out );

    assign out = a ^ b ^ c ^ d;

endmodule
