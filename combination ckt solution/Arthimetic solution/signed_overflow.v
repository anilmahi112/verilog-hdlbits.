// Signed addition overflow (8-bit, 2's complement)
//
// The MSB (bit 7) is the sign bit: 1 = negative, 0 = positive.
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
