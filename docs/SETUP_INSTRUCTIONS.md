# Smart Dustbin Arduino Setup Instructions

## ✅ Completed Steps:
1. **Code Updated**: VL53L0X ToF sensor with servo control
2. **Dependencies Installed**: Servo library (v1.3.0) + VL53L0X library (v1.3.1)
3. **Project Built**: Successfully compiled
4. **Arduino Detected**: Found on **COM6**

## 📋 Hardware Connections:
- **VL53L0X ToF Distance Sensor (I2C):**
  - VCC → Arduino 5V
  - GND → Arduino GND
  - SDA → Arduino A4
  - SCL → Arduino A5

- **SG90 Servo Motor:**
  - VCC → Arduino 5V
  - GND → Arduino GND
  - Signal → Arduino Pin 9

- **Heartbeat LED (Built-in):**
  - LED (Pin 13) - Slow blink = running OK, Fast blink = error

## 🚀 Upload Instructions:

### Step 1: Reset Your Arduino
Before uploading, manually reset the Arduino by:
1. Pressing the RESET button on the Arduino board
2. Immediately run the upload command

### Step 2: Upload Firmware
Run this command in PowerShell:
```powershell
& "C:\Users\Devansh Joshi\.platformio\penv\Scripts\python.exe" -m platformio run -t upload -e uno
```

### Step 3: Monitor Serial Output
After upload completes, open the Serial Monitor:
```powershell
& "C:\Users\Devansh Joshi\.platformio\penv\Scripts\python.exe" -m platformio device monitor -p COM6 --baud 115200
```

## 📊 Expected Serial Output:
You should see something like:
```
=== VL53L0X + SERVO DEBUG START ===
[SERVO] Attached on D9
[SERVO] Forcing startup position to 90°
[I2C] Started at 400kHz
[SENSOR] Initializing VL53L0X...
[SENSOR] Init OK on attempt 1
[OK] VL53L0X detected and initialized
[READY] Wave your hand to open the servo.

----- New Reading -----
[DIST] Distance: 250 mm
[OK] Distance is valid.
[HAND] Hand detected!
[SERVO] Opening to 30°
```

## 🔧 Troubleshooting:

### "Access is denied" on COM6
- Close any other serial monitor (Arduino IDE, etc.)
- Restart VS Code
- Try the upload again

### "programmer is not responding"
- Verify USB cable is properly connected
- Check Device Manager to confirm Arduino appears as COM6
- Install/update USB drivers from: https://www.arduino.cc/en/Guide

### No serial output
- Verify baud rate is 9600 in your serial monitor
- Check the TRIG and ECHO pin connections
- Test the sensor independently first

## 🧪 Testing Without Arduino:
If you need to test without the physical Arduino first, you can:
1. Simulate sensor values by modifying the `measure()` function
2. Add a mock distance value for testing the servo logic

## 📝 Code Locations:
- **Main Code**: `src/sketch_nov10a.ino`
- **Configuration**: `platformio.ini`
- **Project File**: `platformio.ini`

---
**Setup Date**: November 15, 2025
**Board**: Arduino Uno (ATmega328P)
**Baud Rate**: 9600
