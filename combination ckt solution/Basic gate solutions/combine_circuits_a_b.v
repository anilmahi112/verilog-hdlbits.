// Combine circuits A and B
// z = (output of first A OR first B) XOR (output of second A AND second B)
module top_module (
    input  x,
    input  y,
    output z );

    wire za1, zb1, za2, zb2;

    circuit_a A1 (.x(x), .y(y), .z(za1));
    circuit_b B1 (.x(x), .y(y), .z(zb1));
    circuit_a A2 (.x(x), .y(y), .z(za2));
    circuit_b B2 (.x(x), .y(y), .z(zb2));

    assign z = (za1 | zb1) ^ (za2 & zb2);

endmodule

// Circuit A: z = (x XOR y) AND x
module circuit_a (
    input  x, y,
    output z );

    assign z = (x ^ y) & x;

endmodule

// Circuit B: z = x XNOR y
module circuit_b (
    input  x, y,
    output z );

    assign z = ~(x ^ y);

endmodule
