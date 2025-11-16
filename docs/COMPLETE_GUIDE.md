# Smart Dustbin - Complete Setup Summary

## ✅ What I've Done For You:

### 1. **Code Enhancement**
- ✓ Implemented VL53L0X ToF sensor with I2C communication
- ✓ Added comprehensive debug output with [TAG] prefixes
- ✓ Integrated servo motor control on Pin 9
- ✓ Added heartbeat LED status indicator
- ✓ Implemented hand detection at 300mm distance
- ✓ Added sensor initialization with 5x retry logic

### 2. **Project Build & Configuration**
- ✓ Installed required Servo library (v1.3.0)
- ✓ Installed VL53L0X library (v1.3.1) from Pololu
- ✓ Configured PlatformIO with I2C pins and settings
- ✓ Set up COM6 as upload and monitor port
- ✓ Set baud rate to 115200 for serial communication
- ✓ Configured I2C clock to 400 kHz (Fast mode)

### 3. **Easy-to-Use Tools Created**

#### **Option A: Use the Setup Script** (Recommended)
1. Open Command Prompt or PowerShell
2. Navigate to your project folder
3. Double-click `smart-dustbin-setup.bat`
4. Choose option from the menu (1-7)

#### **Option B: Manual Commands**
```powershell
# Build only
& "C:\Users\Devansh Joshi\.platformio\penv\Scripts\python.exe" -m platformio run -e uno

# Upload firmware
& "C:\Users\Devansh Joshi\.platformio\penv\Scripts\python.exe" -m platformio run -t upload -e uno

# Open Serial Monitor
& "C:\Users\Devansh Joshi\.platformio\penv\Scripts\python.exe" -m platformio device monitor -p COM6 --baud 9600
```

## 🎯 Quick Start Guide:

### Step 1: Connect Hardware
```
VL53L0X ToF Distance Sensor:
├── VCC → Arduino 5V
├── GND → Arduino GND
├── SDA → Arduino A4
└── SCL → Arduino A5

SG90 Servo Motor:
├── VCC → Arduino 5V
├── GND → Arduino GND
└── Signal → Arduino Pin 9

Heartbeat LED:
├── Built-in Pin 13 (auto-configured)
└── Slow blink = OK, Fast blink = Error
```

### Step 2: Upload Code
```
1. Open Command Prompt in project folder
2. Run: smart-dustbin-setup.bat
3. Select "5" (Upload and Monitor)
4. Wait for upload to complete
```

### Step 3: View Sensor Data
Serial Monitor will open automatically showing:
```
=== VL53L0X + SERVO DEBUG START ===
[SERVO] Attached on D9
[I2C] Started at 400kHz
[SENSOR] Initializing VL53L0X...
[OK] VL53L0X detected and initialized
[READY] Wave your hand to open the servo.

----- New Reading -----
[DIST] Distance: 350 mm
[OK] Distance is valid.
[HAND] No hand nearby.
[SERVO] Already closed.
```

## 📊 How Your Code Works:

### **Sensor Reading Cycle**
1. Reads VL53L0X distance via I2C
2. Validates measurement (0 or >4000mm = invalid)
3. Checks for sensor timeout
4. Outputs distance in millimeters
5. Sends all debug info to Serial Monitor

### **Decision Logic**
```
IF distance < 300 mm THEN
    ├── Toggle heartbeat LED
    ├── Check if servo position != OPEN_ANGLE (30°)
    ├── If different: Move servo to open position
    └── Loop at 200ms interval
ELSE
    ├── Toggle heartbeat LED
    ├── Check if servo position != CLOSED_ANGLE (90°)
    ├── If different: Move servo to closed position
    └── Loop at 200ms interval
```

### **Serial Output Format**
```
[DIST] Distance: 250 mm
[OK] Distance is valid.
[HAND] Hand detected!
[SERVO] Opening to 30°
```

## 🔍 Understanding Your Sensor:

### VL53L0X ToF (Time-of-Flight) Sensor
- **Measurement Method**: Infrared laser (940nm)
- **Range**: 30mm to 1200mm (30cm to 120cm)
- **Accuracy**: ±5% or ±50mm (whichever is larger)
- **Resolution**: 1mm
- **Response Time**: 20ms (with 20ms timing budget)
- **Communication**: I2C (400 kHz Fast mode)
- **Working Principle**:
  1. Emits infrared laser light pulse
  2. Light reflects off target object
  3. Sensor detects reflected light
  4. Measures time from emission to detection
  5. Distance = (time × speed of light) / 2

### Distance Calculation Formula
```
ToF = Time from pulse to return (nanoseconds)
Distance (mm) = (ToF × 299,792,458 m/s) / 2

Advantages over ultrasonic:
✓ Not affected by ambient sound
✓ Faster measurement (20ms vs 60ms)
✓ Better accuracy (±50mm vs ±30mm)
✓ Works in all lighting conditions
✓ Immune to acoustic interference
```

## 🧪 Testing Tips:

### Test 1: Serial Output
1. Open Serial Monitor
2. Move your hand 20cm from sensor
3. Watch the readings change in real-time
4. Try different distances (10cm, 30cm, 50cm, 100cm)

### Test 2: Servo Motor
1. Move your hand closer than 50cm
2. Watch servo motor rotate
3. Lid should open and automatically close after 3 seconds

### Test 3: Averaging Effect
1. Hold your hand at fixed distance
2. Observe 3 readings + average
3. Readings should be consistent
4. Average smooths out any noise

## ⚙️ Customization Options:

### Change Hand Detection Distance
In `main.ino`, line ~10:
```cpp
const int HAND_DETECT_MM = 300;  // Current: 300mm (30cm)
                                 // const int HAND_DETECT_MM = 200;  // More sensitive
                                 // const int HAND_DETECT_MM = 400;  // Less sensitive
```

### Change Servo Open/Close Angles
```cpp
const int CLOSED_ANGLE = 90;    // Neutral position (0-180°)
const int OPEN_ANGLE = 30;      // Open position (0-180°)
// Try: OPEN_ANGLE = 0, 45, 60, 90, 120, 180 for different travel
```

### Change Loop Frequency
```cpp
delay(200);  // Current: 200ms between readings (5x per second)
             // delay(100);  // Faster: 10 readings per second
             // delay(500);  // Slower: 2 readings per second
```

### Change Sensor Timeout
```cpp
sensor.setTimeout(500);  // Current: 500ms
                         // sensor.setTimeout(1000);  // More lenient (1 second)
                         // sensor.setTimeout(100);   // Stricter (100ms)
```

## 📋 Project Files:

```
251115-215905-uno/
├── src/
│   └── sketch_nov10a.ino          ← Main code
├── platformio.ini                  ← Configuration
├── SETUP_INSTRUCTIONS.md           ← Hardware setup guide
├── smart-dustbin-setup.ps1        ← PowerShell script
├── smart-dustbin-setup.bat        ← Easy launcher
└── THIS_FILE.md                   ← This summary
```

## 🆘 Troubleshooting:

### Problem: "programmer is not responding"
**Solution**: 
- Check USB cable connection
- Try different USB port
- Restart Arduino IDE if running
- Wait a few seconds and retry

### Problem: No Serial output
**Solution**:
- Verify TRIG and ECHO connections
- Check Serial Monitor baud rate = 9600
- Verify sensor gets 5V power
- Test sensor with multimeter

### Problem: Servo doesn't move
**Solution**:
- Check servo power supply (needs 5V)
- Verify Pin 7 connection
- Test servo with simple example code
- Check servo isn't mechanically stuck

### Problem: Can't upload code
**Solution**:
- Close other serial monitors
- Update Arduino drivers from arduino.cc
- Try different USB cable
- Select correct COM port in setup script

## 📞 Next Steps:

1. **Immediate**: Run `smart-dustbin-setup.bat` and upload code
2. **Test**: Move hand near sensor, watch Serial Monitor
3. **Troubleshoot**: Use the troubleshooting guide above
4. **Customize**: Adjust distances/delays to your preference
5. **Integrate**: Use with your smart home system

---

**Updated**: November 16, 2025
**Board**: Arduino Uno (ATmega328P)
**Compiler**: PlatformIO
**Sensor**: VL53L0X Time-of-Flight Distance Sensor (I2C)
**Actuator**: SG90 Servo Motor (Pin 9)
**Communication**: Serial @ 115200 baud, I2C @ 400kHz
**Status**: Ready to Upload ✓
