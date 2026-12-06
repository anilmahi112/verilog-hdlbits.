// Thermostat: mode = 1 heating, mode = 0 cooling
module top_module (
    input  too_cold,
    input  too_hot,
    input  mode,
    input  fan_on,
    output heater,
    output aircon,
    output fan );

    assign heater = mode  & too_cold;
    assign aircon = ~mode & too_hot;
    assign fan    = fan_on | heater | aircon;   // fan runs whenever heater or aircon runs

endmodule
