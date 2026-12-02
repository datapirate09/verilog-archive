# Automotive Anti-Theft System | SystemVerilog

A modular automotive anti-theft system designed using SystemVerilog as part of the MIT 6.111 Introduction to Digital Systems laboratory exercises.

The design implements an automotive security controller with programmable entry delays, automatic arming and disarming, an alarm system, a frequency-sweeping siren, and a fuel-pump security interlock.

The project focuses on modular RTL design, finite-state machine implementation, sequential logic, timer design, input conditioning, and system-level integration.

## Features

- Automatic security arming based on ignition and door activity.
- Separate programmable entry delays for the driver and passenger doors.
- Configurable alarm duration after all doors are closed.
- Programmable timing parameters with runtime reprogramming.
- Input debouncing for mechanical switches.
- Seven-state anti-theft finite-state machine.
- Frequency-sweeping siren generator covering 440 Hz to 880 Hz.
- Status indicator with a two-second blinking period when armed.
- Fuel-pump controller with a brake-switch and hidden-switch security interlock.
- Modular architecture with independently implemented functional blocks.

## System Architecture

The system is divided into the following functional modules:

| Module | Function |
|---|---|
| `debouncer_single_input` | Filters mechanical switch transitions. |
| `debouncer` | Instantiates six independent input debouncers. |
| `divider_for_timer` | Generates a one-second timer enable pulse. |
| `timer` | Implements a programmable countdown timer. |
| `timer_parameters` | Stores and selects configurable timing values. |
| `anti_theft_fsm` | Controls the overall security system. |
| `fuel_pump_control` | Implements the fuel-pump security interlock. |
| `waveform_generator` | Generates the frequency-sweeping siren waveform. |
| `anti_theft_system` | Integrates all functional modules. |

## Anti-Theft Finite-State Machine

The main controller uses seven states to implement the security system.

| State | Name | Description |
|---|---|---|
| `000` | Armed | Monitors ignition and door activity. |
| `001` | Triggered | Starts the appropriate entry countdown. |
| `010` | Sound Alarm | Activates the siren after the entry timer expires. |
| `011` | Alarm-on Delay | Keeps the alarm active for a configured duration after all doors close. |
| `100` | Disarmed | Security system is inactive while waiting for ignition to turn OFF. |
| `101` | Exit Detection | Waits for the doors to close after the driver exits. |
| `110` | Arming Delay | Starts the automatic arming countdown. |

### Operating Sequence

**1. Automatic Arming**

- The system starts in the Armed state.
- When ignition is turned OFF and a door is opened, the controller enters Exit Detection.
- After the doors close, the arming timer starts.
- When the arming timer expires, the system enters the Armed state.

**2. Entry Detection**

- Opening a door while armed starts an entry countdown.
- The driver and passenger doors use separate configurable delays.
- If ignition is turned ON before the countdown expires, the system disarms.
- Otherwise, the controller transitions to Sound Alarm.

**3. Alarm Operation**

- The siren and status indicator are activated when the entry countdown expires.
- When all doors close, the alarm-on countdown begins.
- If a door reopens during this countdown, the controller returns to Sound Alarm.
- When the alarm-on countdown expires, the system returns to Armed.
- Turning ignition ON disarms the system.

**4. Disarming and Rearming**

- Turning ignition ON while armed or during an alarm sequence disarms the system.
- The controller waits for ignition to turn OFF and a door to open.
- Once the doors close, the automatic arming delay begins.

## Timer Architecture

The countdown timer is implemented using two modules.

### Clock Divider

`divider_for_timer` generates a one-clock-cycle enable pulse at a one-second interval.

- Input clock frequency: 25 MHz.
- Divider terminal count: 24,999,999.
- Counter resets when the timer starts or system reset is asserted.
- The first enable pulse occurs one second after the timer starts.

### Countdown Timer

The timer supports configurable countdown values from 0 to 15 seconds using a four-bit input.

- Loads a new countdown value when `start_timer` is asserted.
- Decrements once per one-second enable pulse.
- Generates an `expired` signal when the countdown completes.
- Restarts its clock divider whenever a new countdown is initiated.
- A zero-second countdown expires on the next clock cycle after the timer starts.

### Programmable Timer Parameters

The `timer_parameters` module stores four independent timing values.

| Parameter | Default Value |
|---|---:|
| Arming delay | 6 seconds |
| Driver entry delay | 8 seconds |
| Passenger entry delay | 15 seconds |
| Alarm-on duration | 10 seconds |

The values can be reprogrammed through the external parameter-selection and time-value inputs.

The FSM selects the appropriate stored parameter through its `interval` output.

## Input Debouncing

Mechanical switches can produce multiple transitions during a single physical press or release.

To prevent these transitions from affecting the controller, the design uses a reusable single-input debouncer.

### Implementation

- A previous-input register tracks the sampled input.
- A counter measures how long the input remains stable.
- The output updates only after the configured stability interval.
- Six independent debouncer instances process the brake switch, hidden switch, ignition switch, driver door, passenger door, and reprogram input.

The hardware debounce threshold is configured for approximately 10 ms at a 25 MHz clock frequency.

## Fuel-Pump Security Interlock

The fuel-pump controller is implemented as an independent finite-state machine.

The pump cannot be enabled simply by turning on the ignition.

The controller requires:

1. Ignition to be ON.
2. Brake switch and hidden security switch to be activated simultaneously.

Once enabled, the fuel pump remains active until ignition is turned OFF.

This provides a basic security interlock against unauthorized vehicle operation.

## Frequency-Sweeping Siren Generator

The siren generator produces a repeating stepped frequency sweep rather than alternating between only two fixed tones.

The implemented frequency sequence is:

**440 Hz → 550 Hz → 660 Hz → 880 Hz → Repeat**

### Implementation

- A counter generates the square-wave output.
- Frequency thresholds determine the output toggle interval.
- A secondary counter tracks the number of output transitions at each frequency.
- An index advances through the configured frequency levels.
- The sweep repeats continuously while the siren is enabled.

The implementation uses a 25 MHz reference clock.

## Status Indicator

The status indicator provides a visual representation of the security system's operating mode.

| Operating Mode | Indicator |
|---|---|
| Armed | Blinks with a two-second period |
| Triggered | Continuously ON |
| Sound Alarm | Continuously ON |
| Alarm-on Delay | Continuously ON |
| Disarmed | OFF |
| Exit Detection | OFF |
| Arming Delay | OFF |

The blinking behaviour is implemented using a counter driven by the system clock.

## Verification and Simulation

The design was simulated using **Questa FPGA Starter Edition**.

Verification was performed using SystemVerilog testbenches at both module and system levels.

### Module-Level Verification

Individual modules were simulated to verify their functionality, including:

- Countdown timer operation and restart behaviour.
- Timer parameter storage and selection.
- Input debouncing.
- Fuel-pump state transitions.
- Siren frequency generation.
- FSM state transitions.

### System-Level Smoke Testing

A top-level testbench was developed to exercise the integrated anti-theft system.

The smoke test covered the complete main FSM state sequence:

`000 → 001 → 010 → 011 → 000`

It also exercised the disarming, exit detection, and automatic rearming sequence:

`100 → 101 → 110 → 000`

The simulation verified that the controller could progress through all seven states and return to the Armed state.

Additional waveform inspection was used to examine internal state transitions, timer signals, debounced inputs, and output behaviour.

For faster simulation, reduced counter thresholds were used where appropriate. The original hardware timing values were retained for the intended design configuration.

## Tools and Technologies

- **HDL:** SystemVerilog
- **Simulation:** Questa FPGA Starter Edition
- **Design Methodology:** Modular RTL design
- **Verification:** SystemVerilog testbenches and waveform analysis
- **Reference Material:** MIT 6.111 – Introduction to Digital Systems

## Key Design Concepts

This project provided practical experience with:

- Finite-state machine architecture and state-transition logic.
- Sequential and combinational RTL design.
- Clock dividers and clock-enable generation.
- Parameterized counters and countdown timers.
- Input debouncing and signal conditioning.
- Multi-module integration and signal interfacing.
- Programmable control parameters.
- Timing-dependent system behaviour.
- Simulation-based functional verification.

## Repository Structure

```text
anti-theft-system/
│
├── rtl/
│   ├── anti_theft_system.sv
│   ├── anti_theft_fsm.sv
│   ├── fuel_pump_control.sv
│   ├── timer.sv
│   ├── divider_for_timer.sv
│   ├── timer_parameters.sv
│   ├── debouncer.sv
│   ├── debouncer_single_input.sv
│   └── waveform_generator.sv
│
├── tb/
│   ├── anti_theft_system_tb.sv
│   └── [individual module testbenches]
│
└── README.md
```

---

**Project:** Automotive Anti-Theft System  
**Course:** MIT 6.111 – Introduction to Digital Systems  
**Language:** SystemVerilog  
**Simulation Environment:** Questa FPGA Starter Edition
