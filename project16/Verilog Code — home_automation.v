module home_automation(
    input enable,
    input motion_sensor,
    input temperature_high,
    input manual_light,
    input manual_fan,

    output reg light,
    output reg fan
);

always @(*)
begin

    // Default outputs
    light = 1'b0;
    fan = 1'b0;

    if (enable)
    begin

        // Automatic + manual light control
        if (motion_sensor || manual_light)
            light = 1'b1;
        else
            light = 1'b0;

        // Automatic + manual fan control
        if (temperature_high || manual_fan)
            fan = 1'b1;
        else
            fan = 1'b0;

    end

end

endmodule