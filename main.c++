#include <HardwareSerial.h>

// Pins
#define PRESSURE_PIN 34  // Analog pin for pressure sensor
#define GSM_RX 16
#define GSM_TX 17

HardwareSerial gsmSerial(2);

// Calibration - change after your dipstick test
float OFFSET = 0.5;      // pressure at empty tank
float SCALE = 4000.0;    // litres per pressure unit
String TANK_ID = "TANK_01";
String FIREBASE_URL = "https://your-project.firebaseio.com/tanks.json";

void setup() {
  Serial.begin(115200);
  gsmSerial.begin(9600, SERIAL_8N1, GSM_RX, GSM_TX);
  delay(2000);
  Serial.println("FuelBoss IoT Started");
}

float readPressure() {
  int raw = analogRead(PRESSURE_PIN);
  float voltage = (raw / 4095.0) * 3.3;
  // Convert voltage to pressure (0.5V - 4.5V sensor)
  float pressure = (voltage - 0.5) * 1.25;
  return pressure;
}

float pressureToLitres(float pressure) {
  float litres = (pressure - OFFSET) * SCALE;
  if (litres < 0) litres = 0;
  if (litres > 20000) litres = 20000;
  return litres;
}

void sendToFirebase(float litres) {
  // Send via GSM GPRS - simplified
  Serial.print("Sending litres: ");
  Serial.println(litres);
  // In production: AT commands to SIM800L to POST to Firebase
  // gsmSerial.println("AT+HTTPINIT");
  // ... POST {"
