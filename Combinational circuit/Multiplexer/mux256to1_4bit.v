// Problem 4: 256-to-1 multiplexer, 4 bits wide
// 256 inputs x 4 bits = 1024 bits packed in "in"
// sel = 0 -> in[3:0], sel = 1 -> in[7:4], sel = 2 -> in[11:8], ...
module top_module (
    input  [1023:0] in,
    input  [7:0]    sel,
    output [3:0]    out );

    // vector[start +: width] picks 'width' bits starting at 'start'
    assign out = in[sel*4 +: 4];

endmodule
