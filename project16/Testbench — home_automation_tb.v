`timescale 1ns/1ps

module home_automation_tb;

reg enable;
reg motion_sensor;
reg temperature_high;
reg manual_light;
reg manual_fan;

wire light;
wire fan;

home_automation uut (
    .enable(enable),
    .motion_sensor(motion_sensor),
    .temperature_high(temperature_high),
    .manual_light(manual_light),
    .manual_fan(manual_fan),
    .light(light),
    .fan(fan)
);

initial
begin

    // Create waveform
    $dumpfile("waveform.vcd");
    $dumpvars(0, home_automation_tb);

    // Initial condition
    enable = 0;
    motion_sensor = 0;
    temperature_high = 0;
    manual_light = 0;
    manual_fan = 0;
    #10;

    // Enable automation
    enable = 1;
    #10;

    // Motion detected
    motion_sensor = 1;
    #10;

    // Motion stopped
    motion_sensor = 0;
    #10;

    // High temperature
    temperature_high = 1;
    #10;

    // Normal temperature
    temperature_high = 0;
    #10;

    // Manual light ON
    manual_light = 1;
    #10;

    // Manual fan ON
    manual_fan = 1;
    #10;

    // Turn manual controls OFF
    manual_light = 0;
    manual_fan = 0;
    #10;

    // Disable system
    enable = 0;
    #10;

    $finish;

end

initial
begin

    $monitor(
        "Time=%0t | Enable=%b | Motion=%b | TempHigh=%b | ManualLight=%b | ManualFan=%b | Light=%b | Fan=%b",
        $time,
        enable,
        motion_sensor,
        temperature_high,
        manual_light,
        manual_fan,
        light,
        fan
    );

end

endmodule