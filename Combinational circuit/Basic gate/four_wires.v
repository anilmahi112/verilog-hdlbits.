// Problem 2: Four wires
// a -> w, b -> x, b -> y, c -> z
module top_module (
    input  a, b, c,
    output w, x, y, z );

    assign w = a;
    assign x = b;
    assign y = b;
    assign z = c;

endmodule
