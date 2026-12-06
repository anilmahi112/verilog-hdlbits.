// Problem 7: Signed addition overflow (8-bit, 2's complement)
//
// In 2's complement the MSB (bit 7) is the sign: 1 = negative, 0 = positive.
//   ex: 1101 = -8 + 4 + 0 + 1 = -3
//
// Overflow happens when:
//   - both numbers are positive and the sum is negative, or
//   - both numbers are negative and the sum is positive.
module top_module (
    input  [7:0] a,
    input  [7:0] b,
    output [7:0] s,
    output       overflow );

    assign s = a + b;

    assign overflow = (a[7] & b[7] & ~s[7]) | (~a[7] & ~b[7] & s[7]);

endmodule
