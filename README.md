# UART Module Design and Verification Using VHDL

## Overview

This project implements a **UART (Universal Asynchronous Receiver Transmitter)** module using VHDL. UART is a fundamental communication protocol used in embedded systems for serial data transmission.

The design includes both **transmitter (TX)** and **receiver (RX)** modules along with a **baud rate generator**, and is verified using simulation in Vivado.

---

## Objective

To design and verify a UART communication system capable of accurately transmitting and receiving serial data using VHDL.

---

## Key Features

* UART Transmitter (TX)
* UART Receiver (RX)
* Baud Rate Generator
* Loopback Verification (TX → RX)
* Behavioral Simulation in Vivado
* Accurate serial communication

---

## UART Frame Format

UART transmits data in the following format:

| Start Bit | Data Bits | Stop Bit  |
| --------- | --------- | --------- |
| 1 bit (0) | 8 bits    | 1 bit (1) |

Example transmission:

```text
0 10101010 1
```

---

## Design Architecture

The system is divided into the following modules:

* **baud_gen.vhd** → Generates clock for baud rate
* **uart_tx.vhd** → Serially transmits data
* **uart_rx.vhd** → Receives serial data and reconstructs it
* **uart_top.vhd** → Connects TX and RX (loopback)
* **tb_uart.vhd** → Testbench for verification

---

## Working Principle

1. Input data is given to the transmitter.
2. TX converts parallel data into serial format.
3. Data is transmitted bit-by-bit.
4. RX receives serial data.
5. RX reconstructs original parallel data.
6. Output is compared with input.

---

## Tools Used

* VHDL (Hardware Description Language)
* AMD Vivado Design Suite
* Behavioral Simulation

---

## Simulation Result

![Simulation Output](simulation_waveform.png)

The waveform shows that the transmitted data (`data_in`) matches the received data (`data_out`), confirming correct UART operation.

---

## Example Test Case

| Input (Hex) | Output (Hex) |
| ----------- | ------------ |
| AA          | AA           |
| CC          | CC           |

---

## Applications

UART is widely used in:

* Embedded Systems
* Microcontroller Communication
* Serial Communication Interfaces
* IoT Devices
* FPGA-based systems

---

## Conclusion

This project successfully demonstrates the design and verification of a UART module using VHDL. The simulation confirms reliable serial data transmission and reception.

---
