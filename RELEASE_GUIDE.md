# MotionCricket3D – Windows Release & Controller Setup Guide

## 1. System Requirements
- **OS:** Windows 10 / Windows 11 (64-bit)
- **Engine:** Godot 4.8 (`Forward Plus`)
- **Controller:** Keyboard + Mouse OR **ESP32-S3 + MPU6050/MPU6500** physical bat controller (Wi-Fi UDP or USB Serial Bridge)

---

## 2. Running the Game on Windows
- **Direct Launch:** Double-click `Play_MotionCricket3D.bat` in the project root.
- **Godot Editor:** Double-click `Open_Godot_Editor.bat`.
- **Standalone Windows `.exe` Export:**
  1. Open Godot 4.8 -> `Editor` -> `Manage Export Templates...` -> **Download and Install** the `4.8.stable` templates.
  2. Run `Project` -> `Export...` -> select **Windows Desktop** (`export_presets.cfg`, preset `0`) -> click **Export Project** to `export/windows/MotionCricket3D.exe`.

---

## 3. ESP32-S3 Controller Setup

### Option A: Wi-Fi UDP Mode (Recommended)
1. Connect your PC and ESP32-S3 to the same Wi-Fi network (or ESP32-S3 AP `192.168.4.1`).
2. Open **Controller Setup** from the Main Menu.
3. Set **Controller Mode** to `ESP32 Mode — Wi-Fi (UDP 5007)` (or `Auto`).
4. Ensure the ESP32 firmware sends UDP JSON packets to your PC's IP on port `5007` (configurable in `Settings -> Network`).
5. Place the bat stationary and run **Calibration** (`8-step` or `Neutral Calibration`).

### Option B: USB Serial Bridge Mode
1. Connect the ESP32-S3 via USB and note the `COM` port.
2. Run the USB-to-UDP bridge (`tools/esp32_usb_bridge.py` or `software/python/motion_receiver_v3.py`).
3. Set **Controller Mode** to `ESP32 Mode — USB (Bridge)`.

---

## 4. Gameplay Controls Summary
- **Automatic Bowling:** Enabled by default (`AUTO:ON` in top bar). Delivers the first ball automatically and bowls subsequent balls after a 3-second countdown (`3, 2, 1`). Press `ENTER` or click `NEXT` to bowl manually at any time.
- **Keyboard Mode:**
  - `W/A/S/D` or Joystick: Aim 360° shot direction (`Q` = Grounded, `E` = Lofted)
  - `I/J/K/L` or Arrow keys: Crease footwork (`I`/`Up` = Front foot, `K`/`Down` = Back foot)
  - `SPACE`: Swing bat
  - `R`: Call run / queue next run | `X`: Turn back | `F`: Field Placement | `TAB`: Scorecard | `ESC`: Pause
- **ESP32 Mode:**
  - Physical bat swing triggers shot detection automatically (`Smart Run` enabled by default; manual `RUN` button hidden).

---

## 5. Graphics, Audio & Persistence
- Settings are saved to `user://settings.cfg` (`Graphics Quality`, `Resolution`, `Window/Fullscreen Mode`, `FPS Limit`, `Audio Volumes`, `Controller Mode`, `Running Mode`, `Auto Bowling`, `Ball Pitch Prediction`).
- Custom field formations are saved to `user://fielding.cfg`.
