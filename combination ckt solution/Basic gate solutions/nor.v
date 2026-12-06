// NOR: out = NOT (in1 OR in2)
module top_module (
    input  in1,
    input  in2,
    output out );

    assign out = ~(in1 | in2);

endmodule
