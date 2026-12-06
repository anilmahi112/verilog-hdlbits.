// Adder: 4-bit adder with a 5-bit sum
// The carry out of the last full adder becomes sum[4]
module top_module (
    input  [3:0] x,
    input  [3:0] y,
    output [4:0] sum );

    wire [2:0] cout;      // carries between the full adders

    FA FA1 (x[0], y[0], 1'b0,    cout[0], sum[0]);   // carry in = 0
    FA FA2 (x[1], y[1], cout[0], cout[1], sum[1]);
    FA FA3 (x[2], y[2], cout[1], cout[2], sum[2]);
    FA FA4 (x[3], y[3], cout[2], sum[4],  sum[3]);   // last carry = sum[4]

endmodule

// One-bit full adder used above
module FA (
    input  a, b, cin,
    output cout, sum );

    assign sum  = a ^ b ^ cin;
    assign cout = (a & b) | (b & cin) | (a & cin);

endmodule
