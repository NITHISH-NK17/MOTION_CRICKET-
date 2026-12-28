# Motion Cricket 3D — Integrated Project

## What's included
- Original Godot 4.8 project: scenes, scripts, assets, docs, gameplay and UI.
- Original ESP32-S3 firmware retained under `firmware/esp32_s3_original/`.
- Current ESP32-WROOM-32 + MPU6500-compatible V3 firmware under `firmware/esp32_wroom_v3/`.
- Python UDP diagnostic receiver under `software/python/`.
- Hardware wiring/setup notes under `hardware/wiring/`.

## Hardware target for the current physical prototype
Use ESP32-WROOM-32 / ESP32 Dev Module + the user's MPU6500-compatible sensor:
- IMU VCC -> 3V3
- IMU GND -> GND
- SDA -> GPIO4
- SCL -> GPIO5
- I2C address -> 0x68
- UDP port -> 5007

The sensor returned WHO_AM_I=0x70 in the user's prior test. This is compatible with an MPU6500-style register map, but is not conclusive identification of the chip.

## Choose the correct firmware
- For the user's current ESP32-WROOM-32 board, flash `firmware/esp32_wroom_v3/MotionCricket_ESP32_V3.ino`.
- The older S3 firmware files are retained for reference only. Do not flash those to the WROOM board; their pin assumptions differ.

## Godot integration
The existing Godot project already has:
- `ESP32Receiver` autoload listening on UDP port 5007.
- `MotionClassifier` autoload consuming sensor packets.
- `CalibrationManager` autoload.
- Gameplay connected to `MotionClassifier.swing_completed`.

The V3 packet uses `seq` rather than `id`. The Godot UDP receiver has been updated to accept either key. It continues to accept the same ax/ay/az and gx/gy/gz fields.

## Python receiver warning
`software/python/motion_receiver_v3.py` is a standalone diagnostic receiver that binds UDP port 5007. Do not run it at the same time as Godot's UDP receiver on the same machine/port. Use it for sensor diagnostics when Godot is closed. For gameplay, close the Python receiver and launch the Godot game.

## Start-up procedure
1. Update Wi-Fi SSID/password and laptop IP in the V3 `.ino` file locally.
2. Upload to ESP32-WROOM-32 using Arduino IDE.
3. Put the bat still during startup gyro calibration.
4. For diagnostics: run Python receiver with Godot closed.
5. For gameplay: stop Python receiver, open Godot, and run the project.
6. Confirm ESP32 connection in the game's controller/network UI.

## ML status — important
No trained cricket-shot ML model or labelled training dataset was included in the uploaded project. The current `scripts/motion_classifier.gd` is a rule/threshold-based classifier. This archive includes the existing classifier and integration foundation; it does not claim ML training or verified shot accuracy. A genuine ML model requires labelled examples for each movement and separate-session validation.

## Validation status
The archive was inspected and merged at file level. It has not been run in Godot 4.8 or tested with the physical ESP32 in this environment. Please run the project and hardware tests on your laptop before relying on it.
