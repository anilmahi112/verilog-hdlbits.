// One-digit BCD adder, needed only to compile 07_bcdadd4.v on your own PC.
// HDLBits already provides this module, so do not submit it there.
module bcd_fadd (
    input  [3:0] a,
    input  [3:0] b,
    input        cin,
    output       cout,
    output [3:0] sum );

    wire [4:0] t;                       // plain binary sum (max 9+9+1 = 19)

    assign t    = a + b + cin;
    assign cout = (t > 5'd9);           // carry if the digit sum is above 9
    assign sum  = cout ? (t[3:0] + 4'd6) : t[3:0];   // add 6 to correct it

endmodule
