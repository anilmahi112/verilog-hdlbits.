// Problem 6: 4-digit BCD adder
// Each BCD digit is 4 bits. Digits are added one by one using bcd_fadd,
// and the carry goes from one digit to the next.
// NOTE: On HDLBits, bcd_fadd is already provided - do NOT paste it there.
//       For compiling on your own PC, use bcd_fadd.v too.
//
// BCD rule: if the digit sum is greater than 9, add 6 to fix it.
//   ex: 5+3 = 8  -> 0000 1000
//       8+9 = 17 -> 0001 0111  (1000 + 1001 + 0110)
module top_module (
    input  [15:0] a, b,
    input         cin,
    output        cout,
    output [15:0] sum );

    wire [2:0] con1;    // carries between the digits

    bcd_fadd B_add1 (a[3:0],   b[3:0],   cin,     con1[0], sum[3:0]);
    bcd_fadd B_add2 (a[7:4],   b[7:4],   con1[0], con1[1], sum[7:4]);
    bcd_fadd B_add3 (a[11:8],  b[11:8],  con1[1], con1[2], sum[11:8]);
    bcd_fadd B_add4 (a[15:12], b[15:12], con1[2], cout,    sum[15:12]);

endmodule
