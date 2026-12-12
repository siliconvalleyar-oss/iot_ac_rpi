# iot_ac - LIRC Configuration

## `lirc/lircd.conf` - Midea AC Remote Codes

### Remote Configuration
- Name: `mideaAC`
- Bits: 32
- Flags: SPACE_ENC|CONST_LENGTH
- Frequency: 38000 Hz
- Gap: 92070 us

### Code Structure
Codes follow format: `0x s F s 0 t m m`
- Second digit always `F`, fourth digit always `0`

### Fan Speed Codes (digits 1,3 = s)
| Code | Hex | Speed |
|------|-----|-------|
| 17_AUTO_AUTO | 0x1FE008F7 | Auto |
| 18_AUTO_AUTO | 0x1FE018E7 | Auto |
| ... | ... | ... |
| 30_AUTO_AUTO | 0x1FE0B847 | Auto |
| 17_COOL_LOW | 0x9F6000FF | Low |
| ... | ... | ... |
| 30_COOL_HIGH | 0x3FC0B04F | High |

### Temperature Codes (digits 5,7 = t)
| Code | Hex | Temp |
|------|-----|------|
| 0F | 0x0F | 17°C |
| 1E | 0x1E | 18°C |
| ... | ... | ... |
| B4 | 0xB4 | 30°C |

### Mode Codes (digits 6,8 = m)
| Code | Hex | Mode |
|------|-----|------|
| 87 | 0x87 | Auto |
| 0F | 0x0F | Cool |
| 4B | 0x4B | Dry/Fan |
| C3 | 0xC3 | Heat |

### Example Commands
- `17°C, cool, low` → `0x9F6000FF`
- `23°C, heat, auto` → `0xBF405CA3`

## `lirc/lirc_options.conf`
- `[lircd]` daemon configuration
- `[lircmd]` uinput settings