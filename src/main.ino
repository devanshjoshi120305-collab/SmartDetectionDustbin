#include <Wire.h>
#include <VL53L0X.h>
#include <Servo.h>

VL53L0X sensor;
Servo myservo;

// ===== SERVO CONFIG =====
const int SERVO_PIN      = 9;
const int CLOSED_ANGLE   = 90;   // neutral / closed position
const int OPEN_ANGLE     = 30;   // open position
int servoPos = CLOSED_ANGLE;

// ===== SENSOR CONFIG =====
const int HAND_DETECT_MM = 300;  // hand distance < 300 mm = 30 cm

// ===== HEARTBEAT LED =====
const int HEARTBEAT_LED  = LED_BUILTIN;  // usually pin 13 on UNO
bool heartbeatState = false;

// ===== RECOVERY CONFIG =====
int badReadCount = 0;
const int MAX_BAD_READS = 20;   // after 20 bad readings in a row, try to re-init

bool initSensor() {
  Serial.println("[SENSOR] Initializing VL53L0X...");
  bool initOK = false;

  for (int attempt = 1; attempt <= 5; attempt++) {
    if (sensor.init()) {
      initOK = true;
      Serial.print("[SENSOR] Init OK on attempt ");
      Serial.println(attempt);
      break;
    } else {
      Serial.print("[SENSOR] Init failed, attempt ");
      Serial.println(attempt);
      delay(100);
    }
  }

  if (!initOK) {
    Serial.println("[SENSOR] VL53L0X not responding after 5 attempts.");
    return false;
  }

  sensor.setTimeout(500);
  Serial.println("[SENSOR] Timeout set to 500 ms");

  sensor.setMeasurementTimingBudget(20000); // 20 ms
  Serial.println("[SENSOR] Timing budget = 20 ms");

  return true;
}

void setup() {
  Serial.begin(115200);
  Serial.println("\n=== VL53L0X + SERVO DEBUG START ===");

  // ----- LED SETUP -----
  pinMode(HEARTBEAT_LED, OUTPUT);
  digitalWrite(HEARTBEAT_LED, LOW);

  // ----- SERVO SETUP -----
  myservo.attach(SERVO_PIN);
  Serial.println("[SERVO] Attached on D9");

  // Force servo to 90° at startup
  Serial.println("[SERVO] Forcing startup position to 90°");
  for (int i = 0; i < 3; i++) {
    servoPos = 90;
    myservo.write(servoPos);
    delay(200);
  }

  // Set to CLOSED_ANGLE
  servoPos = CLOSED_ANGLE;
  myservo.write(servoPos);
  Serial.print("[SERVO] Moved to CLOSED_ANGLE: ");
  Serial.print(CLOSED_ANGLE);
  Serial.println("°");

  // ----- I2C + SENSOR SETUP -----
  Wire.begin();             // SDA=A4, SCL=A5 on UNO
  Wire.setClock(400000);    // Fast I2C
  Serial.println("[I2C] Started at 400kHz");

  if (!initSensor()) {
    Serial.println("[WARN] Starting WITHOUT working sensor. Will keep retrying...");
  } else {
    Serial.println("[OK] VL53L0X detected and initialized");
  }

  Serial.println("\n[READY] Wave your hand to open the servo.");
  Serial.println("        Servo starts at 90° every time.");
  Serial.println("------------------------------------------------");
}

void loop() {
  Serial.println("\n----- New Reading -----");

  uint16_t distance = sensor.readRangeSingleMillimeters();

  Serial.print("[DIST] Distance: ");
  Serial.print(distance);
  Serial.println(" mm");

  if (sensor.timeoutOccurred()) {
    Serial.println("[WARN] Sensor timeout occurred!");
    badReadCount++;
  }

  bool validDistance = !(distance == 0 || distance > 4000);
  if (!validDistance) {
    Serial.println("[WARN] Invalid measurement or out of range.");
    badReadCount++;
  } else {
    Serial.println("[OK] Distance is valid.");
    badReadCount = 0;  // reset since we got a good reading
  }

  // ===== RECOVERY: too many bad readings =====
  if (badReadCount >= MAX_BAD_READS) {
    Serial.println("[RECOVERY] Too many bad readings. Reinitializing sensor...");
    if (!initSensor()) {
      Serial.println("[RECOVERY] Reinit failed. Will try again later.");
    } else {
      Serial.println("[RECOVERY] Sensor reinit successful.");
      badReadCount = 0;
    }
  }

  // ===== HAND CONTROL LOGIC (only if distance looks valid) =====
  if (validDistance && distance < HAND_DETECT_MM) {
    Serial.println("[HAND] Hand detected!");

    if (servoPos != OPEN_ANGLE) {
      Serial.print("[SERVO] Opening to ");
      Serial.print(OPEN_ANGLE);
      Serial.println("°");
      servoPos = OPEN_ANGLE;
      myservo.write(servoPos);
    } else {
      Serial.println("[SERVO] Already open.");
    }
  } else {
    Serial.println("[HAND] No hand nearby or invalid reading.");

    if (servoPos != CLOSED_ANGLE) {
      Serial.print("[SERVO] Closing to ");
      Serial.print(CLOSED_ANGLE);
      Serial.println("°");
      servoPos = CLOSED_ANGLE;
      myservo.write(servoPos);
    } else {
      Serial.println("[SERVO] Already closed.");
    }
  }

  // ===== HEARTBEAT LED (slow blink = running) =====
  heartbeatState = !heartbeatState;
  digitalWrite(HEARTBEAT_LED, heartbeatState);

  delay(200);
}
