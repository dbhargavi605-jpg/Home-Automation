# Home Automation System using Verilog

## Project Description

This project implements a basic **Home Automation System using Verilog HDL**.

The system controls home appliances such as **lights and a fan** based on sensor inputs and manual control signals.

The design demonstrates how digital logic can be used to automate household appliances.

## Features

* Automatic light control
* Automatic fan control
* Motion sensor input
* Temperature sensor input
* Manual light control
* Manual fan control
* Testbench included
* Simulation waveform included

## Inputs

| Signal             | Description                   |
| ------------------ | ----------------------------- |
| `motion_sensor`    | Detects human presence        |
| `temperature_high` | Indicates high temperature    |
| `manual_light`     | Manual light control          |
| `manual_fan`       | Manual fan control            |
| `enable`           | Enables the automation system |

## Outputs

| Signal  | Description        |
| ------- | ------------------ |
| `light` | Controls the light |
| `fan`   | Controls the fan   |

## Working Principle

### Light Control

The light turns ON when motion is detected.

```text
Motion detected → Light ON
No motion → Light OFF
```

Manual control can also turn the light ON.

### Fan Control

The fan turns ON when the temperature is high.

```text
High temperature → Fan ON
Normal temperature → Fan OFF
```

Manual control can also turn the fan ON.

## Control Logic

```text
Light = Motion Sensor OR Manual Light

Fan = High Temperature OR Manual Fan
```

The `enable` signal must be HIGH for the automation system to operate.

## Block Diagram

```text
 Motion Sensor ───────┐
                      │
 Manual Light ────────┤
                      ▼
                 ┌──────────┐
                 │  Home    │──────► Light
                 │Automation│
                 │  System  │──────► Fan
                 └────┬─────┘
                      ▲
 Manual Fan ──────────┤
                      │
 Temperature ─────────┘
```

## Truth Table

### Light

| Motion | Manual Light | Light |
| -----: | -----------: | ----: |
|      0 |            0 |     0 |
|      0 |            1 |     1 |
|      1 |            0 |     1 |
|      1 |            1 |     1 |

### Fan

| Temperature High | Manual Fan | Fan |
| ---------------: | ---------: | --: |
|                0 |          0 |   0 |
|                0 |          1 |   1 |
|                1 |          0 |   1 |
|                1 |          1 |   1 |

## Tools Used

* Verilog HDL
* VS Code
* Icarus Verilog
* GTKWave

## Project Files

### `home_automation.v`

Main Verilog design for controlling home appliances.

### `home_automation_tb.v`

Testbench used to verify the system.

### `simulation.png`

GTKWave simulation waveform screenshot.

### `README.md`

Project documentation.

## Applications

* Smart homes
* Automatic lighting systems
* Automatic fan control
* Energy management
* IoT-based home automation
* Embedded systems
* FPGA projects

## Future Improvements

* Add automatic door control
* Add temperature sensor interface
* Add LDR-based light control
* Add password-based security
* Add LCD display
* Add IoT/Wi-Fi connectivity
* Implement on FPGA hardware

## Author

Bhargavi
ECE Student
