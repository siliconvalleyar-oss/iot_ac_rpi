# iot_ac - Midea AC IR Codes

## Code Format
`0x s F s 0 t m m` (32-bit hexadecimal)

### Digit Positions
```
Position:  1 2 3 4 5 6 7 8
Digits:      s F s 0 t m m
```

Where:
- Position 2: Always `F`
- Position 4: Always `0`
- Positions 1,3 (s): Fan speed
- Positions 5,7 (t): Temperature
- Positions 6,8 (m): Mode

### Fan Speed Mapping (s)
```
1E - Auto (auto, dry modes)
B4 - Auto
96 - Low
5A - Medium
3C - High
```

### Temperature Mapping (t)
```
0F - 17°C
1E - 18°C
3C - 19°C
2D - 20°C
69 - 21°C
78 - 22°C
5A - 23°C
4B - 24°C
C3 - 25°C
D2 - 26°C
96 - 27°C
87 - 28°C
A5 - 29°C
B4 - 30°C
```

### Mode Mapping (m)
```
87 - Auto
0F - Cool
4B - Dry/Fan (distinguished by fan speed)
C3 - Heat
```

### Complete Code Examples
```
17°C, cool, low      → 0x9F6000FF
23°C, heat, auto     → 0xBF405CA3
25°C, cool, medium   → 0x5FA000FF (example)
30°C, dry, high      → 0xB440C03F (example)
```

## Reference
Based on work by Gabriel Oliveira and NikolaV for Midea LIRC configurations.