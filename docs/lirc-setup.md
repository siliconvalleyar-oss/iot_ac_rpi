# iot_ac - LIRC Configuration Setup

## Overview
This document describes the steps to configure LIRC (Linux Infrared Remote Control) for the Midea AC remote on a Raspberry Pi.

## Prerequisites
- Raspberry Pi with GPIO header
- Anavi Infrared pHAT or similar IR receiver
- Midea AC remote (RG70A/BGEF.1-2)
- `lircd.conf` file generated for the Midea AC remote

## Setup Steps

### 1. Copy the LIRC Configuration File
```bash
sudo cp ./lirc/lircd.conf /etc/lirc/lircd.conf.d/mideaAC.lircd.conf
```

**What this does:**
- Copies the `lircd.conf` file from the project directory to the LIRC configuration directory
- The file is renamed with `.lircd.conf` extension to follow LIRC naming conventions
- This makes the configuration available to the LIRC daemon

### 2. Restart the lircd Service
```bash
sudo systemctl restart lircd
```

**What this does:**
- Restarts the LIRC daemon to load the new configuration
- The daemon reads the new `mideaAC.lircd.conf` file
- Enables the `irsend` command to recognize the `mideaAC` remote

### 3. Verify the Remote Was Recognized
```bash
irsend LIST mideaAC ""
```

**What this does:**
- Lists all available codes for the `mideaAC` remote
- If successful, outputs all the IR codes defined in the configuration
- Example output format:
  ```
  17_AUTO_AUTO             0x1FE008F7
  17_COOL_AUTO             0xBF4000FF
  ...
  ```

### 4. Check LIRC Service Status
```bash
sudo systemctl status lircd
```

**What this does:**
- Shows the current status of the LIRC daemon
- Confirms it's running and loaded the configuration
- Output includes: `active (running)`, `pid`, `main PID`, etc.

### 5. Verify Configuration File Content
```bash
grep "name" ./lirc/lircd.conf
```

**What this does:**
- Searches the original `lircd.conf` file for the remote name definition
- Confirms the configuration file contains the correct remote name
- Example output:
  ```
  name  mideaAC
  ```

## Expected Results

### After Successful Setup
```bash
$ irsend LIST mideaAC ""

0x1FE008F7 17_AUTO_AUTO
0xBF4000FF 17_COOL_AUTO
0x9F6000FF 17_COOL_LOW
...
```

```bash
$ sudo systemctl status lircd
● lircd.service - LIRC Daemon
   Loaded: loaded (/lib/systemd/system/lircd.service; enabled; vendor preset: enabled)
   Active: active (running) since 2024-01-01 12:00:00 UTC; 5min ago
   Main PID: 1234 (lircd)
   ...
```

```bash
$ grep "name" ./lirc/lircd.conf
name  mideaAC
```

## Troubleshooting

### Common Issues

1. **"unknown remote: mideaAC" error**
   - Cause: LIRC daemon not running or config not loaded
   - Fix: Run `sudo systemctl restart lircd`

2. **No output from `irsend LIST`**
   - Cause: Configuration not in the correct directory
   - Fix: Ensure file is at `/etc/lirc/lircd.conf.d/mideaAC.lircd.conf`

3. **Remote not recognized**
   - Cause: Invalid `lircd.conf` format
   - Fix: Verify the config file follows LIRC format checklist

### Manual Configuration (if auto-setup fails)
```bash
# Edit the config file directly
sudo nano /etc/lirc/lircd.conf.d/mideaAC.lircd.conf

# Restart after editing
sudo systemctl restart lircd
```

## Files Involved
- `./lirc/lircd.conf` - Original configuration file (generated automatically)
- `/etc/lirc/lircd.conf.d/mideaAC.lircd.conf` - Copied/linked configuration
- `/etc/lirc/lirc_options.conf` - LIRC daemon options
- `/var/run/lirc/lircd` - LIRC daemon socket

## Notes
- These steps assume the `lircd.conf` file is valid and follows the LIRC checklist
- The configuration was automatically generated using `lirc-0.9.4c` on Feb 16, 2019
- For the Midea AC RG70A/BGEF.1-2 remote with 32-bit codes at 38000 Hz frequency