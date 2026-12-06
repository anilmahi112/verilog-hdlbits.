// Gates and vectors (4-bit input)
// out_both:      bit i = 1 if in[i] and its left neighbour in[i+1] are both 1
// out_any:       bit i = 1 if in[i] or its right neighbour in[i-1] is 1
// out_different: bit i = 1 if in[i] differs from its left neighbour (in[3] wraps to in[0])
module top_module (
    input  [3:0] in,
    output [2:0] out_both,
    output [3:1] out_any,
    output [3:0] out_different );

    assign out_both      = in[2:0] & in[3:1];
    assign out_any       = in[3:1] | in[2:0];
    assign out_different = in ^ {in[0], in[3:1]};

endmodule
