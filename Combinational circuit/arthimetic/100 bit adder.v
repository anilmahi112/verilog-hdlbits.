// Problem 5: 100-bit binary adder (ripple carry using generate)
module top_module (
    input  [99:0] a, b,
    input         cin,
    output        cout,
    output [99:0] sum );

    wire [98:0] con_vect;   // carries between bit 0..99

    // first bit
    one_bit_FA FA1 (a[0], b[0], cin, con_vect[0], sum[0]);

    // last bit: its carry out is the final cout
    one_bit_FA FA2 (a[99], b[99], con_vect[98], cout, sum[99]);

    // middle bits 1 to 98
    genvar i;
    generate
        for (i = 1; i < 99; i = i + 1) begin : Full_adder_block
            one_bit_FA FA (a[i], b[i], con_vect[i-1], con_vect[i], sum[i]);
        end
    endgenerate

endmodule

// One-bit full adder used above
module one_bit_FA (
    input  a, b,
    input  cin,
    output cout, sum );

    assign sum  = a ^ b ^ cin;
    assign cout = (a & b) | (b & cin) | (cin & a);

endmodule
