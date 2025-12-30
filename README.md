# Automatic Railway Crossing System (Verilog) 🚦

A digital logic system designed to automate railway crossings, ensuring safety for trains, pedestrians, and vehicles using Finite State Machines (FSM).

**Subject:** Digital Design Using Verilog HDL (22ECE24)
**Status:** Completed
**Tools Used:** Xilinx Vivado

## 📜 Problem Statement
To design a robust control system that ensures safe operation based on train detection, pedestrian movement, and emergency scenarios. The system automatically controls barriers, warning signals, and alerts to prevent accidents.

## ⚙️ Logic Design (Finite State Machine)
The system is implemented as a Finite State Machine (FSM) with the following states:

* **IDLE:** No train is present; the barrier is open.
* **TRAIN_APPROACHING:** Sensor detects a train; warning signal activates.
* **BARRIER_CLOSING:** Barrier moves to the closed position.
* **TRAIN_PASSING:** Train is crossing; barrier remains locked.
* **BARRIER_OPENING:** Train has left; barrier lifts.
* **EMERGENCY:** Triggered if a pedestrian or obstacle is detected. The barrier remains closed, and an emergency alert sounds until hazards are cleared.

![FSM Diagram](FSM_Diagram.png)

## 📊 Simulation Results
The design was verified using Xilinx Vivado. The waveform below demonstrates the system handling normal train passage as well as emergency interruptions (pedestrians/obstacles).

![Waveform Output](Simulation_Waveform.png)

## 🛠 Hardware & Software Details
* **Language:** Verilog HDL
* **Logic:** Synchronous State Transitions, Combinational Output Logic
* **Inputs:** `clk`, `reset`, `train_in`, `train_out`, `pedestrian_detected`, `obstacle_detected`
* **Outputs:** `barrier`, `warning_signal`, `emergency_alert`

## 📂 File Structure
* `train.v` - Main Verilog source code.
* `train_tb.v` - Testbench for simulation.
* `FSM_Diagram.png` - Visual representation of the state machine logic.
* `Simulation_Waveform.png` - Output simulation results from Vivado.

## 👥 Team Members
* **Neekshith**
* Dhanya Rao
* Allen Martin Dsouza
* Kannika D Ambekallu