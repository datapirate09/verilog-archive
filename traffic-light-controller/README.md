# Traffic Signal Controller – SystemVerilog

A modular, FSM-based traffic signal controller implemented in SystemVerilog. The design supports programmable timing intervals, pedestrian request handling, input debouncing, and automated traffic-light sequencing.

This project is part of my RTL design practice and is currently implemented and verified through simulation using Questa.

## Features

- **FSM-based traffic control:** Controls the sequencing of main-road and side-road traffic signals.
- **Programmable timing:** Allows traffic signal durations to be configured through a timer parameter selector.
- **Pedestrian request handling:** Captures and stores pedestrian requests until the controller reaches the appropriate service point.
- **Input debouncing:** Filters mechanical button transitions to prevent unwanted input fluctuations.
- **Modular design:** Separates traffic control, timing, debouncing, and request management into independent modules.
- **System-level verification:** Includes a testbench for the integrated traffic signal system.

## Architecture

The system consists of the following modules:

| Module | Description |
|---|---|
| `traffic_signal_fsm` | Main FSM controlling traffic signal sequencing and pedestrian phases. |
| `timer` | Programmable countdown timer driven by periodic second pulses. |
| `timer_parameter_selector` | Stores and selects configurable timing intervals. |
| `time_seconds_generator` | Generates periodic timing pulses from the system clock. |
| `debouncer` | Filters mechanical input transitions. |
| `all_inputs_debouncer` | Instantiates debouncers for the system inputs. |
| `walk_register` | Stores pending pedestrian requests until they are serviced. |
| `traffic_signal_system` | Top-level module connecting all system components. |

## Traffic Signal Operation

The controller follows this sequence:

1. Main-road green.
2. Main-road yellow.
3. Pedestrian phase, if a request is pending.
4. Side-road traffic phase.
5. Return to the main-road green phase.

The main-road green phase is divided into two timed intervals. Pedestrian requests are checked after the main-road yellow phase. Requests are stored using a dedicated register so that a button press does not need to remain active until the pedestrian phase begins.

## Programmable Timing

The timer parameter selector maintains three configurable timing values.

The FSM selects the appropriate interval, and the timer loads the corresponding programmed value when `start_timer` is asserted.

A separate seconds pulse generator provides the timing reference for the countdown timer.

For simulation, the seconds generator uses a reduced counter value to accelerate verification. The hardware-oriented configuration uses a counter value corresponding to a one-second interval at a 27 MHz clock frequency.

## Verification

The integrated design is tested using a SystemVerilog testbench in Questa.

Simulation covers:

- Programmable interval configuration.
- Main-road green and yellow transitions.
- Side-road traffic sequencing.
- Pedestrian button input and debouncing.
- Pending pedestrian request registration.
- Pedestrian phase activation and return to normal traffic operation.

The complete system has been simulated, and the pedestrian phase has been observed in the integrated waveform.

## Tools

- SystemVerilog
- Questa FPGA Starter Edition
- RTL simulation and waveform analysis

## Future Improvements

- Emergency vehicle detection and priority handling.

---

**Project Status:** Basic traffic signal controller implemented and simulated. Emergency vehicle priority is planned as a future extension.