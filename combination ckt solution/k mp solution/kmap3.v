// Kmap3: 4-variable K-map (with don't-care cells), written as Sum of Products (SOP)
module top_module (
    input  a,
    input  b,
    input  c,
    input  d,
    output out );

    // each term is one product (AND), all of them are ORed together
    assign out = a | (~a & ~b & c);

endmodule
