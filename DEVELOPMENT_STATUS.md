# MotionCricket3D – Project Audit & Development Status

**Project Directory:** `C:\Users\Nithish kumar\.gemini\antigravity\scratch\MotionCricket3D`  
**Engine:** Godot 4.8 (`Forward Plus`, 1280×720 `canvas_items` stretch)  
**Baseline Test Suite (`res://tools/run_tests.gd`):** **0 FAILURES** (verified in single-process sequential run)

---

## 1. Architecture Overview

### Autoload Singletons (`project.godot`)
- `UITheme` (`scripts/ui_theme.gd`) — Glass-panel & neon-accent UI design tokens.
- `GameManager` (`scripts/game_manager.gd`) — Global match config, `gameplay_cfg`, `controls`, `bowling_cfg`, `motion`, `network`, career/tournament state, and `user://settings.cfg` persistence.
- `AudioManager` (`scripts/audio_manager.gd`) — Sound effects & crowd/ambience toggles.
- `ESP32Receiver` (`scripts/esp32_receiver.gd`) — Wi-Fi UDP (port `5007` / configurable) and USB bridge packet receiver, sequence & timeout validation.
- `CalibrationManager` (`scripts/calibration_manager.gd`) — Gyro bias & axis calibration.
- `MotionClassifier` (`scripts/motion_classifier.gd`) — Complementary filter orientation + peak-gyro 14-shot classifier + optional external ML bridge.
- `VirtualController` (`scripts/virtual_controller.gd`) — 100 Hz simulated ESP32+MPU6050 stream for diagnostics/testing.

### Gameplay Scene Graph (`scenes/gameplay/gameplay.gd`)
- `WorldRoot` (`Node3D`, `PROCESS_MODE_PAUSABLE`)
  - `Stadium` (`scenes/stadium/stadium.tscn`) — 66m boundary, 27.4m (30-yard) inner circle, 20.12m pitch.
  - `CricketBall` (`scenes/cricket_ball/cricket_ball.tscn`) — Swept physics, swing/seam/spin, stump/crease/boundary/settle signals.
  - `CricketCharacter` instances (`_batsman`, `_non_striker`, `_bowler`, `_umpire`) — Procedural articulated rig with 2-bone arm IK batting stance.
  - `BattingSystem`, `BowlingSystem`, `FieldingSystem`, `MatchManager`, `CameraController`, `ReplaySystem`, `TrajectoryArc`, `CommentarySystem`, `AIBatsman`, `PitchPredictor`, and `AutoBowlTimer`.
- `BroadcastHUD` (`scenes/scoreboard/hud_scoreboard.gd`, `CanvasLayer`, `PROCESS_MODE_ALWAYS`).

---

## 2. Existing Systems Audit

### Completed Features
- **Automatic Bowling Mode:** Auto-delivers first ball, 3-second countdown (`3, 2, 1`), `AUTO:ON/OFF` toggle, pause/resume/match-over timer cancellation, duplicate delivery guard.
- **Controller Modes:** `Keyboard Mode` (WASD + Space, manual `RUN [R]`, `X` turn-back) and `ESP32 Mode` (motion bat, hidden `RUN` button, `SMART RUN` default).
- **Running System:** Unlimited physically achievable runs (`MANUAL RUN`, `AUTO RUN`, `SMART RUN`), live running progress bar, mid-pitch turn-back, run-out detection.
- **Fielding & Interactive Field Editor:** 11-player team (1 Bowler + 1 WK + 9 movable fielders), Cricket 19-style circular editor, 22 standard positions, 6 presets, T20/ODI restrictions, 2D-to-3D sync, coordinated primary + backup chaser AI, boundary saves, and Smart Run integration.
- **Batting Stance & Shot Indicator:** 2-bone IK vertical bat behind rear shoulder with two-handed grip; outline-only blue `TorusMesh` pitch/shot predictor.
- **Match Engine:** T10, T20, ODI, Test (4 innings + follow-on), Super Over, Practice, Career, Tournament, Scorecard/Manhattan/Wagon Wheel.

### Partially Implemented / Areas for Improvement (Phase 1 Focus)
1. **ESP32 Swing Handoff (`gameplay.gd` + `batting_system.gd`):** `_on_esp_swing_started()` starts a swing with joystick fallback, and `_on_motion_swing_completed()` calls `start_swing(shot_data)` again, resetting `_swing_elapsed` instead of seamlessly updating the active swing's classified shot data (`update_active_shot`).
2. **Bat Face Angle & Swing Speed Coupling:** `MotionClassifier.classify_motion()` outputs `bat_face_angle` and `peak_speed_dps`, but `BattingSystem` does not apply `bat_face_angle` to shot direction or expose explicit front-foot vs. back-foot shot selection/feedback in Keyboard Mode.
3. **Footwork Integration:** `BattingSystem` infers `"FRONT"` vs `"BACK"` footwork only from `shot_type` or ball height, rather than reading the batter's actual crease position/footwork (`z < 8.85` = front-foot advance, `z > 9.15` = back-foot depth) and passing `footwork` to `CricketCharacter.play_anim()`.

### Duplicate / Conflicting Patterns Checked
- **Background Process Hygiene:** Running multiple concurrent Godot test processes caused UDP port `4210`/`5007` contention (`Stage 12: Reconnect` failure). Running tests sequentially in a single process resolves this completely.
- **No duplicate physics/match/timer systems:** Single `CricketBall`, single `MatchManager`, single `AutoBowlTimer`, and single `FieldingSystem`.

### Missing Features (Future Phases)
- Bowler stamina/variation UI & tactical bowling plans (Phase 2).
- DRS / Umpire Review & Snicko/Ball-tracking replay overlay (Phase 3).
- Full Career/Tournament progression polish & hardware live-session telemetry tuning (Phase 4).

---

## 3. Test Results
- **Command:** `Godot_v4.8-stable_win64.exe --headless --path ... --script res://tools/run_tests.gd`
- **Result:** `=== TEST SUMMARY: 0 FAILURES ===` (all scenes, physics, ESP32/MotionClassifier, Automatic Bowling, Running Modes, Batting Stance, Field Editor, and Fielding AI tests pass).
- **Known Environment Note:** Live physical ESP32-S3 swing verification requires an interactive session with the hardware controller connected.

---

## 4. Recommended Development Order
1. **Phase 1 – Professional Batting Engine:** Explicit front-foot/back-foot recognition, `bat_face_angle` & `peak_speed_dps` coupling, seamless `update_active_shot()` for ESP32, unified timing/contact quality (`EARLY`, `GOOD`, `PERFECT`, `LATE`, `EDGE`), and footwork-coupled follow-through animations.
2. **Phase 2 – Bowling Engine & AI Tactics:** Enhanced bowler variations, pitch wear, and AI tactical plans.
3. **Phase 3 – Match Depth & Replay/DRS:** Ball-tracking review, advanced commentary, and tournament/career polish.
4. **Phase 4 – Hardware & Performance Optimization:** Live ESP32-S3 latency/threshold tuning and frame-time profiling.
