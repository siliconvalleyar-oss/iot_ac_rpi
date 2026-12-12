# iot_ac - Hardware Setup

## Required Components
- Raspberry Pi (40-pin GPIO)
- Anavi Infrared pHAT
- HTU21D temperature/humidity sensor
- USB WiFi adapter (for older Pis)
- Midea split AC unit with R51M remote

## Raspberry Pi Configuration

### I2C Enable
- Add to `/boot/config.txt`:
  - `dtparam=i2c_arm=on`
  - `dtoverlay=gpio-ir,gpio_pin=9`
  - `dtoverlay=gpio-ir-tx,gpio_pin=10`

### Kernel Modules
- Add to `/etc/modules`:
  - `i2c-dev`

### LIRC Setup
- Install custom LIRC .deb packages
- Copy `lirc_options.conf` to `/etc/lirc/`
- Copy `lircd.conf` to `/etc/lirc/`
- Ensure lircd service is running

### User Setup
- Create user `lirc` in `video` group
- Create user `iot_ac` in `i2c` group
- Configure tmpfiles.d for `/run/lirc`

## Wiring
- IR LEDs must have line of sight to AC unit
- Signals can bounce off walls