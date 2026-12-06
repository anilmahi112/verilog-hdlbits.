// 3-bit population count: count how many of the 3 input bits are 1 (result 0 to 3)
module top_module (
    input  [2:0] in,
    output [1:0] out );

    assign out = in[0] + in[1] + in[2];

endmodule
