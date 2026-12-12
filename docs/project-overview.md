# iot_ac - Project Overview

## Description
IoT application for controlling a Midea split AC unit through Home Assistant using a Raspberry Pi. The project implements MQTT-based climate control with infrared signal transmission.

## Architecture
- **Main Application**: `iot_ac/iot_ac.py` - Python script running on Raspberry Pi
- **MQTT Integration**: Connects to MQTT broker for Home Assistant communication
- **IR Control**: Sends commands to Midea AC via LIRC
- **Sensors**: HTU21D temperature and humidity sensor via I2C

## Key Components
- Raspberry Pi with 40-pin GPIO
- Anavi Infrared pHAT with HTU21D sensor
- Midea AC unit with R51M remote
- MQTT broker for Home Assistant integration

## Status
*Archived as of 2023 March 2nd - functionality replaced with Zigbee temperature sensor and TuYa IR Remote flashed with ESPHome.*