// K-map implemented with a 4-to-1 multiplexer (ece241_2014_q3)
// a and b are the mux select lines (ab = 00, 01, 10, 11 picks mux_in[0..3]).
// c and d feed the mux data inputs, so each input is a function of c and d only.
module top_module (
    input        c,
    input        d,
    output [3:0] mux_in );

    assign mux_in[0] = c | d;    // ab = 00
    assign mux_in[1] = 1'b0;     // ab = 01
    assign mux_in[2] = ~d;       // ab = 10
    assign mux_in[3] = c & d;    // ab = 11

endmodule
