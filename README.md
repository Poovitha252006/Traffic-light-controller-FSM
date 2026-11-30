# Traffic Light Controller Using FSM

## Mini Project Overview

This mini project implements a **three-state traffic light controller using a Finite State Machine (FSM)** in Verilog HDL. The circuit uses two state bits (`Q1` and `Q0`), a clock input, and a reset input to control three traffic-light outputs: Red, Yellow, and Green.

The controller moves through the states in a repeating sequence:

**RED → YELLOW → GREEN → RED**

The Verilog design describes the state-register behavior and combinational logic for next-state and light-output decoding. The testbench applies clock and reset signals and creates a VCD waveform file for viewing the simulation.

## Project Files

```text
traffic-light-controller-fsm/
├── README.md
├── rtl/
│   └── traffic_light_fsm.v
├── testbench/
│   └── testbench.sv
└── images/
    ├── circuit-schematic.png
    └── simulation-waveform.png
```

## Inputs and Outputs

### Inputs

- **clk (Clock):** Drives the state flip-flops. The FSM updates on the rising edge of the clock.
- **reset:** Active-high asynchronous reset. When reset is asserted, the state bits are cleared to `Q1=0` and `Q0=0`, selecting the Red state.

### State Bits

- `Q1`: Most significant state bit
- `Q0`: Least significant state bit

### Outputs

- `red`: Red traffic-light indicator
- `yellow`: Yellow traffic-light indicator
- `green`: Green traffic-light indicator

## State Transition and Output Table

| State (`Q1 Q0`) | Next State | Red | Yellow | Green | Meaning |
|---|---|---:|---:|---:|---|
| `00` | `01` | 1 | 0 | 0 | Red light |
| `01` | `10` | 0 | 1 | 0 | Yellow light |
| `10` | `00` | 0 | 0 | 1 | Green light |
| `11` | `00` | 0 | 0 | 0 | Unused state; returns to `00` |

The intended repeating state sequence is `00 → 01 → 10 → 00`. The state `11` is not used in the normal sequence.

## Logic Equations

### Next-State Logic

The design uses the following equations:

- `D1 = (~Q1) & Q0`
- `D0 = (~Q1) & (~Q0)`

These signals determine the values loaded into the state flip-flops at the next rising clock edge.

### Output Logic

- `red = (~Q1) & (~Q0)`
- `yellow = (~Q1) & Q0`
- `green = Q1 & (~Q0)`

The outputs are decoded from the current state bits.

## Working Process

1. At startup, the testbench asserts `reset`.
2. The asynchronous reset sets both state bits to `00`.
3. In state `00`, the Red output is HIGH.
4. At a rising clock edge, the FSM transitions to state `01`; Yellow becomes HIGH.
5. At the next rising clock edge, the FSM transitions to state `10`; Green becomes HIGH.
6. At the next rising clock edge, the FSM returns to state `00`; Red becomes HIGH again.
7. The sequence repeats while the clock continues.

## Testbench and Waveform

The testbench:

- Generates a clock with a 10 ns period (`always #5`).
- Applies an active-high reset at the beginning of the simulation.
- Allows the FSM to advance through its states.
- Uses `$dumpfile("dump.vcd")` and `$dumpvars(0, testbench)` to record signal transitions.

The generated VCD file can be opened in EPWave or GTKWave. Add the following signals to inspect the operation:

`clk`, `reset`, `Q1`, `Q0`, `red`, `yellow`, and `green`.

The waveform screenshot included in `images/` shows the simulation signals from the successful EDA Playground run.

## Tools Used

- Verilog HDL
- EDA Playground
- Icarus Verilog simulator
- EPWave waveform viewer
- CircuitVerse for the schematic illustration

## Run the Simulation Locally

With Icarus Verilog installed, run these commands from the repository root:

```bash
iverilog -Wall -g2012 -o simulation.out rtl/traffic_light_fsm.v testbench/testbench.sv
vvp simulation.out
```

The simulation creates `dump.vcd` in the current working directory.

## Schematic and Simulation Images

- `images/circuit-schematic.png` — CircuitVerse circuit screenshot.
- `images/simulation-waveform.png` — EDA Playground / EPWave output waveform screenshot.

These images document the circuit layout and observed simulation. The Verilog source and testbench in this repository are the implementation files.

## Project Result

The simulation demonstrates the expected three-state traffic-light sequence, with the corresponding Red, Yellow, and Green outputs controlled by the FSM state bits.
