// 256-to-1 multiplexer (1 bit wide)
// The 256 inputs are packed into one vector "in".
// sel = 0 -> in[0], sel = 1 -> in[1], ... sel = 255 -> in[255]
module top_module (
    input  [255:0] in,
    input  [7:0]   sel,
    output         out );

    assign out = in[sel];

endmodule
