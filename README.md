# Automatic Railway Crossing System Using Verilog HDL

This project implements an automated railway crossing control system using Verilog HDL. The design integrates sensor-based detection, barrier actuation, and safety protocols to manage railway intersections efficiently.

## Overview

Ensuring safety at railway crossings is a primary concern in transportation logistics, requiring reliable and automated control mechanisms. This project presents a Verilog HDL-based railway crossing controller, designed using a finite state machine (FSM). It autonomously manages barrier operations based on train movement while incorporating pedestrian and obstacle detection to prevent accidents. The system is designed to prioritize safety by locking states during critical train passage and enabling emergency alerts when hazards are detected.

## System Components

* **Barrier Control:** Automated gate mechanism that closes upon train detection and opens only after the train has fully departed.
* **Train Detection Sensors:** Input signals (`train_in` and `train_out`) that trigger the state transitions for the barrier logic.
* **Safety & Hazard Sensors:** dedicated inputs for detecting pedestrians or obstacles on the tracks, which override normal operation to trigger emergency states.

## Functionality

The controller operates on a robust FSM logic sequence driven by real-time sensor inputs:
1.  **Automated Sequence:** The system transitions from IDLE to APPROACHING when a train is detected, activating warning signals before closing the barrier.
2.  **Emergency Override:** If a hazard is detected at any point, the system enters an EMERGENCY state, keeping the barrier closed and sounding an alarm until the track is cleared.
3.  **Safe Restoration:** The barrier opens only when the train has cleared the crossing and no hazards are present.

## State Diagram

Visual representation of the FSM controlling the railway crossing states.

![FSM State Diagram](FSM_Diagram.png)

## Simulation Result

Simulation output verifying signal sequencing, barrier timing, and emergency response.

![Simulation Output](Simulation_Waveform.png)

## Requirements

To simulate and test this Verilog HDL project, you will need:
* A Verilog simulator such as Xilinx Vivado, ModelSim, or Icarus Verilog.
* Optional: GTKWave for waveform visualization.
* Basic understanding of digital logic and finite state machines (FSM).

## Folder Structure

* `train.v` — Verilog source file
* `train_tb.v` — Testbench for simulation
* `FSM_Diagram.png` — FSM state diagram
* `Simulation_Waveform.png` — Simulation output screenshot
* `README.md` — Documentation file