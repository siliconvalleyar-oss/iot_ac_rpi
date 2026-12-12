# iot_ac Application Documentation

## Main Entry Point: `iot_ac/iot_ac.py`

### Global State
- `acState`: Dictionary holding AC state `{temp, mode, fan}`
- Maps: `acModeMap`, `acFanMap` for converting user commands to internal format

### MQTT Topics
- Subscribed:
  - `homeassistant/climate/iot_ac/livingroom/targetTempCmd` - target temperature
  - `homeassistant/climate/iot_ac/livingroom/thermostatModeCmd` - mode command
  - `homeassistant/climate/iot_ac/livingroom/fanModeCmd` - fan mode command
  - `homeassistant/status` - Home Assistant status

- Published:
  - `homeassistant/sensor/iot_ac/livingroom/state` - sensor state
  - `homeassistant/climate/iot_ac/livingroom/state` - climate state
  - `homeassistant/climate/iot_ac/livingroom/available` - availability

### Command Processing
1. Receives MQTT messages on climate topics
2. Updates `acState` dictionary
3. Generates IR command format: `{temp}_{mode}_{fan}`
4. Sends via `irsend SEND_ONCE mideaAC {command}`
5. Publishes state back to Home Assistant

### IR Code Format
- 32-bit hexadecimal codes: `0x s F s 0 t m m`
- Digits 1,3 (s): Fan speed
- Digits 5,7 (t): Temperature (17-30°C range)
- Digits 6,8 (m): Mode (auto, cool, dry, heat, fan_only)

### Sensor Data
- HTU21D sensor reads temperature and humidity
- Publishes every 15 seconds to MQTT