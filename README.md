# MOTION CRICKET 3D

A complete, playable 3D cricket simulator built in **Godot 4** for **Windows 10/11**, featuring a physical cricket bat motion controller powered by **ESP32-S3 + MPU6050** over Wi-Fi UDP (100–200 Hz) with full keyboard fallback.

## Key Features
- **3D Cricket Stadium**: Realistic pitch & crease markings, boundary rope, MultiMesh animated crowd, Day/Night modes with floodlights, pavilion, scoreboard, sight screens, and Low/Medium/High quality presets optimized for 16 GB RAM & integrated graphics.
- **3D Characters & Animations**: Batsman, Bowler, Wicketkeeper, 9 Fielders, and Umpire with procedural animations.
- **Ball & Batting Physics**: 11 delivery types (Fast, Medium, Yorker, Bouncer, Full Toss, Inswing, Outswing, Off Spin, Leg Spin, Googly, Doosra), 14 motion-classified batting shots, and timing quality engine (`PERFECT`, `GOOD`, `EARLY`, `LATE`, `DEFENSIVE`, `MISSED`).
- **ESP32-S3 + MPU6050 Controller**: Complete Arduino/ESP32-S3 firmware (`firmware/esp32_s3/esp32_s3_cricket_bat.ino`) with I2C sensor fusion, 150 Hz Wi-Fi UDP JSON telemetry, USB Serial fallback, and an 8-step in-game Motion Calibration screen with 3D bat preview and live motion graphs.
- **Game Modes & Match Engine**: Quick Match, T10, T20, ODI, Test Cricket, Free/Batting/Bowling Practice, Tournament, and Local Multiplayer.
- **Broadcast HUD, Replay & Audio**: Live scoreboard, ball speed in km/h, slow-motion trajectory replay, and procedural audio engine.

## Keyboard Controls (No Hardware Required)
- `ENTER`: Bowl next delivery
- `SPACE`: Swing bat (`SHIFT + SPACE` for lofted shot)
- `A` / `D`: Aim shot / bowling line Left & Right
- `LEFT` / `RIGHT` Arrows: Switch gameplay cameras
- `R`: Restart match
- `ESC`: Pause menu

## Documentation
- [Installation & Build Guide](documentation/installation.md)
- [Hardware Wiring Guide](documentation/wiring.md)
- [Motion Calibration Guide](documentation/calibration.md)
- [Troubleshooting Guide](documentation/troubleshooting.md)
