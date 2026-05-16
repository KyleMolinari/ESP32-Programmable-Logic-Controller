# ESP32 Programmable Logic Controller

A custom designed programmable logic controller (PLC) built around the ESP32, featuring 3-24V compatible I/O, HMI display and controls, and Modbus TCP communication for integration with Ignition SCADA software 

This project demonstrates end-to-end embedded and industrial control system development, including PCB design, embedded programming, industrial networking, HMI development, and SCADA integration

It supports programming in Ladder Diagram (LD), Structured Text (ST), Function Block Diagram (FBD), Sequential Function Chart (SFC), and Instruction List (IL) through OpenPLC

### Demo Video
[![ESP32 PLC Demo Video](images/demo_video_thumbnail.png)](https://youtu.be/9aVZepxMlHI)

### ESP32 PLC - Labelled Hardware
![ESP32 PLC - Labelled](images/device_labelled.jpg)

---

## Features

### Industrial I/O

- **4 Opto-Isolated Digital Inputs**
  - Supports 3.3V–24V input logic
  - Compatible with industrial sensors and switches
  - Reverse polarity protection

- **2 Analog Inputs**
  - Supports:
    - 0–3.3V
    - 0–5V
    - 0–10V
    - 4–20mA current loop

- **4 Digital Outputs**
  
- **2 Analog Outputs**
  - 0-3.3V analog output (can use external module to convert to 4-20mA)
 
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

The PLC communicates with Ignition SCADA using Modbus TCP over Wi-Fi for real-time industrial monitoring and control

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

## Repository Structure

### `/firmware`

- **`/device-setup`**
  - JSON configuration files for OpenPLC
  - Pin mapping for ESP32 I/O assignment in OpenPLC

- **`/function-blocks`**
  - Custom C++ function blocks for use in OpenPLC ladder diagram
  - Implements extended functionality such as HMI control and sensor data collection

- **`/programs`**
  - OpenPLC ladder logic program files (`.ld`)
  - main.ld is the program file used in the demo video 

---

### `/hardware`

- Electrical schematics

- Bill of Materials
  
- **`/pcb`**
  -  Gerber files for PCB fabrication
  
---

### `/images`

- Visual aids/documentation
