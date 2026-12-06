// Problem 7: Declaring wires
// out = (a AND b) OR (c AND d), out_n = NOT out
module top_module (
    input  a,
    input  b,
    input  c,
    input  d,
    output out,
    output out_n );

    wire and1, and2;      // intermediate wires

    assign and1  = a & b;
    assign and2  = c & d;
    assign out   = and1 | and2;
    assign out_n = ~out;

endmodule
