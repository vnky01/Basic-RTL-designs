Non-Overlapping Sequence Detector (1011)
Overview
This project implements a serial sequence detector using Verilog HDL. It detects the bit pattern 1011 using a Finite State Machine (FSM).

The detector is non-overlapping: after detecting 1011, the FSM returns to the initial state and begins searching for a new sequence.
Sequence
Input sequence:  1 0 1 1
Output:          0 0 0 1
The output becomes high (1) for one clock cycle when the final bit of 1011 is received.
FSM States
State	Meaning
s0	No matching bits detected
s1	Detected 1
s2	Detected 10
s3	Detected 101


State Transitions
Current State	Input 0	Input 1
s0	s0	s1
s1	s2	s1
s2	s0	s3
s3	s2	s0, output = 1


Design Details
- Language: Verilog HDL
- FSM type: Mealy FSM
- Detection pattern: 1011
- Detection mode: Non-overlapping
- Reset: Asynchronous, active-low
- Output: One-cycle pulse on successful detection
Files
- detector.v — RTL implementation of the sequence detector
- tb_detector.v — Testbench for verifying the detector (if included)
Simulation
Compile and simulate the RTL and testbench using a Verilog simulator such as ModelSim.


Expected Behavior
For the input stream:
1 0 1 1 1 0 1 1
The detector finds 1011 twice, with each detection producing a one-cycle output pulse.
Applications
- Serial data pattern detection
- Digital communication circuits
- Control and monitoring logic
- FSM design practice
