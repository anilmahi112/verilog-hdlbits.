// Problem 3: Four-variable K-map using Sum of Products (SOP)
module top_module (
    input  a,
    input  b,
    input  c,
    input  d,
    output out );

    // Each term is one product (AND), all of them are ORed together
    assign out = a | (~a & ~b & c);

endmodule
