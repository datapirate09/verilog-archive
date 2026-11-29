# Programmable Combination Lock – FSM

Implemented a programmable 5-bit electronic combination lock using SystemVerilog as part of MIT 6.111.

### Features
- Three-state FSM: IDLE, ACTIVE, and DONE.
- Programmable 5-bit combination.
- Index-based sequence tracking.
- Detects incorrect inputs and locks the attempt.
- Unlock output asserted after all five bits are entered correctly.
- Reset required before starting another attempt.

### Design
- Two-process FSM architecture.
- Combinational next-state logic.
- Sequential state and index updates.
- Moore-style output behaviour.

### Verification
- Developed a SystemVerilog testbench.
- Simulated using Questa FPGA Starter Edition.
- Verified successful unlock and incorrect combination scenarios.