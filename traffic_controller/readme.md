# Traffic Light Controller (Verilog)

A parameterized, Finite State Machine (FSM)-based **Traffic Light Controller** implemented in Verilog HDL. Designed for a two-way intersection (Road A and Road B) with configurable phase durations and an all-red safety buffer state to prevent cross-traffic collisions.

---

## Overview

This module manages traffic flow between two intersecting roads (**Road A** and **Road B**) using a synchronous Moore FSM. Timing intervals for Green, Yellow, and All-Red clearance phases are exposed as module `parameter` constants for easy customization during instantiation, while internal state encodings are locked using `localparam`.

### Key Features
- **Configurable Timing (`parameter`):** Easily adjust `GREEN_TIME`, `YELLOW_TIME`, and `RED_TIME` (all-red safety clearance) per deployment without modifying internal RTL logic.
- **Safe State Encodings (`localparam`):** Internal FSM states are encapsulated to prevent accidental external overrides.
- **All-Red Clearance Buffer:** Dedicated `ALL_RED` transition phases between Road A and Road B green cycles to ensure intersection clearance.
- **Synchronous Design:** Active-low asynchronous or synchronous reset support (configurable to standard `clk` / `rst_n` design practices) with deterministic state transitions.

---

## Architecture & FSM Design

### State Encoding (`localparam`)
| State Name | Encoding | Description |
| :--- | :---: | :--- |
| `A_GREEN` | `3'd0` | Road A has Green; Road B has Red. |
| `A_YELLOW` | `3'd1` | Road A transitions to Yellow; Road B remains Red. |
| `ALL_RED_AB` | `3'd2` | Safety buffer: Both Road A and Road B have Red before Road B turns Green. |
| `B_GREEN` | `3'd3` | Road B has Green; Road A has Red. |
| `B_YELLOW` | `3'd4` | Road B transitions to Yellow; Road A remains Red. |
| `ALL_RED_BA` | `3'd5` | Safety buffer: Both Road A and Road B have Red before Road A turns Green. |

### State Transition Flow
```text
[A_GREEN] ──(GREEN_TIME)──▶ [A_YELLOW] ──(YELLOW_TIME)──▶ [ALL_RED_AB]
    ▲                                                          │
(RED_TIME)                                                 (RED_TIME)
    │                                                          ▼
[ALL_RED_BA] ◀──(YELLOW_TIME)── [B_YELLOW] ◀──(GREEN_TIME)── [B_GREEN]
```

---

## Parameters

| Parameter | Default Value | Unit | Description |
| :--- | :---: | :---: | :--- |
| `GREEN_TIME` | `10` | Clock cycles / ticks | Duration a road stays Green. |
| `YELLOW_TIME` | `3` | Clock cycles / ticks | Duration a road stays Yellow before transitioning to Red. |
| `RED_TIME` | `2` | Clock cycles / ticks | All-Red safety clearance interval between opposing green phases. |

---

## Port Interface

| Signal | Direction | Width | Description |
| :--- | :---: | :---: | :--- |
| `clk` | Input | 1-bit | System clock (or 1 Hz divided tick clock). |
| `rst` | Input | 1-bit | Active-low reset (`rst_n`) to initialize FSM to `A_GREEN`. |
| `light_a` | Output | 3-bit | Road A signal encoding (`{Red, Yellow, Green}`). |
| `light_b` | Output | 3-bit | Road B signal encoding (`{Red, Yellow, Green}`). |

*(Note: Signal names and bit widths can be adapted to match your top-level wrapper or FPGA pin constraints.)*

---

## Instantiation Example

Override default timing parameters when instantiating `traffic_controller` in your top-level module or testbench:

```verilog
traffic_controller #(
    .GREEN_TIME  (20),
    .YELLOW_TIME (5),
    .RED_TIME    (2)
) dut (
    .clk     (clk),
    .rst     (rst),
    .light_a (light_a),
    .light_b (light_b)
);
```

---

## Simulation & Verification

### Running with Icarus Verilog (`iverilog`)
```bash
iverilog -o traffic_sim traffic_controller.v traffic_controller_tb.v
vvp traffic_sim
```

### Verification Checklist
- [ ] **Reset Behavior:** Asserting `rst` immediately forces `A_GREEN` (`light_a = Green`, `light_b = Red`) and resets the internal timer.
- [ ] **Phase Durations:** Confirm each state holds for the exact number of cycles specified by `GREEN_TIME`, `YELLOW_TIME`, and `RED_TIME`.
- [ ] **Mutual Exclusion:** Verify `light_a` and `light_b` are never Green or Yellow simultaneously.
- [ ] **Parameter Override:** Test custom parameter values during instantiation to verify scalability.

---


