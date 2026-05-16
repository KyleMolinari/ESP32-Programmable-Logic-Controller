# ESP32 Programmable Logic Controller

A custom designed programmable logic controller (PLC) built around the ESP32, featuring 3-24V compatable I/O, HMI display and controls, and Modbus TCP communication for integration with Ignition SCADA software 

It supports programming in Ladder Diagram (LD), Structured Text (ST), Function Block Diagram (FBD), Sequential Function Chart (SFC), and Instruction List (IL) through OpenPLC

This project was developed to demonstrate end-to-end embedded and industrial control system development, including PCB design, assembly, and testing, analog signal conditioning, embedded programming, industrial networking, HMI development, and SCADA integration

![ESP32 PLC - Labelled](images/labelled.jpg)

---

## Features

### Industrial I/O

- **4 Opto-Isolated Digital Inputs**
  - Supports 3.3V–24V input logic
  - Compatible with industrial sensors and switches
  - Reverse polarity protection

- **2 Configurable Analog Inputs**
  - Supports:
    - 0–3.3V
    - 0–5V
    - 0–10V
    - 4–20mA

- **4 Digital Outputs**
  
- **2 Analog Outputs**
  - 0-3.3V analog output
 
- **I<sup>2</sup>C and SPI Headers**
  - Allows for easy sensor integration

---

## HMI

The system includes a 240x320 TFT display with rotary encoder menu navigation

### Features

- Digital I/O monitoring
- Real-time analog signal graphs
- Configurable alarms and warnings
- System & Network information
- Data logging
  
---

## SCADA Integration

The PLC interfaces with Ignition SCADA using Modbus TCP over Wi-Fi

### Supported Functionality

- Real-time monitoring
- Remote digital output control
- Analog input visualization
- Register and coil communication
- Continuous polling over Modbus TCP

---

## Technologies Used

### Hardware

- ESP32 Pico Kit V4.1
- THT Soldering
- Multimeter PCB Testing/Verification

### Software

- C/C++
- Ladder Diagram (LD) 
- Modbus TCP
- RMMS - Modbus Testing
- OpenPLC
- Ignition SCADA
- EasyEDA

---

## Images

### PCB
![Unassembled PCB](images/1000011788.jpg)

### Assembled Board
![Assembled PCB](images/1000011275.jpg)

## Demo Video
[![ESP32 PLC Demo Video](images/thumbnail.png)](https://youtu.be/9aVZepxMlHI)


