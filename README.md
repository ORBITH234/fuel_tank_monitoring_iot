# Fuel Tank Monitoring System (FuelBoss IoT)

IoT device that monitors fuel level inside an underground tank in real-time and sends data to a mobile app to prevent theft and manual dipstick errors.

## Hardware Used
- ESP32 (main microcontroller)
- SIM800L GSM Module (2G data where no WiFi)
- Pressure Sensor 0-5m, sealed, fuel-safe
- 12V Battery + Solar Panel (power backup)
- Waterproof Enclosure + Earth Wire (safety)

## How It Works
1. Pressure sensor inside tank measures fuel pressure
2. ESP32 reads sensor every 5 minutes
3. Pressure is converted to litres using calibration
4. Data sent via GSM to Firebase Realtime Database
5. Flutter app shows live litres, sales, and theft alerts

## Calibration
Tank capacity: 20,000 litres
Formula: Litres = (Pressure - Offset) * Scale Factor
Calibrated using dipstick reading + 500L test delivery.

## Result (14-day pilot)
Pump sales: 10,000L
Sensor drop: 10,200L
Difference: 200L flagged as loss / theft

## Firmware
See `esp32_firmware.ino`
## App
See `main.dart` - Flutter dashboard that shows live tank level from Firebase.
