# FPGA High-Frequency Trading Projects

## Overview

This repository documents a series of 11 guided FPGA projects designed to develop proficiency in low-latency hardware systems used in high-frequency trading (HFT).

Projects are implemented using the **Digilent Arty A7-35T FPGA development board** and **AMD Vivado Design Suite**.

The objective is to progressively develop and verify FPGA-based components relevant to high-performance financial trading infrastructure, with an emphasis on minimizing latency and understanding hardware-level data processing.

## Hardware & Development Tools

* **FPGA Board:** Digilent Arty A7-35T
* **FPGA Family:** AMD Artix-7
* **Development Environment:** AMD Vivado Design Suite
* **Verification:** Simulation and on-board hardware testing

## Project Progress

**Status:** In Progress

This repository will be updated as projects are implemented, simulated, and validated.

Each project will contain relevant source files, verification materials, and documentation describing the implementation and results.

## Projects

### 01 — Ethernet Bring-Up

**Status:** Completed

Initial development and verification of Ethernet communication functionality on the FPGA.

### 02 — MII Nibbles to Bytes

**Status:** Completed

Explored the conversion of 4-bit MII nibbles into 8-bit Ethernet bytes, byte-valid signaling, and on-board hardware debugging using the Integrated Logic Analyzer (ILA).

### 03 — Ethernet / IPv4 / UDP Parser

**Status:** Completed

Examined Ethernet, IPv4, and UDP packet structures, streaming packet filtering, and extraction of a 26-byte UDP payload on destination port 5001 using SystemVerilog. Used Python-generated test packets and the Integrated Logic Analyzer (ILA) to debug packet reception and payload-valid signaling on the FPGA.

Additional projects will be documented as development progresses.

