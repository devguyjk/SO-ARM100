# SO-ARM100 — Julius Kelly Custom Fork
**Avant-Garde Global LLC | Long Beach, CA**

## About this fork
Custom modifications to the SO-101 robotic arm for haptic feedback research 
and YouTube documentation. Built on a MakerBot METHOD X with ASA filament.

## What's added in Julius_Custom/

### Plates/
Custom print plate arrangements optimized for the METHOD X build volume.
Each plate combines multiple parts that share the same material and print 
settings. Both STEP (Fusion 360 source) and STL (CloudPrint ready) versions 
are maintained.

Print settings for all plates:
- Material: ASA
- Layer height: 0.2mm
- Infill: 40% gyroid
- Walls: 4 perimeters
- Chamber: 90-100°C
- Bed: 100-110°C
- Nozzle: 245-250°C
- Supports: Breakaway, linear, 0.2mm air gap

### Haptic_Gripper/
Custom end effector designed for FSR 402 force sensitive resistors.
Replaces the standard Moving_Jaw_SO101 and Trigger_SO101 with a two-part 
design (ASA base + TPU 95A contact surface) that encapsulates sensor wiring 
in an open-top channel with a clip-on cover.

Sensor spec: Interlink FSR 402, 0.1N-10N range, wired to Arduino Nano via 
10kΩ voltage divider, publishing to ROS2 topic over serial.

### Docs/
Build logs, print notes, and assembly documentation specific to this fork.

### Scripts/
Utility scripts for upstream sync and STL export automation.

## Syncing with upstream
Run the sync script to pull TheRobotStudio updates:
  bash Julius_Custom/Scripts/sync_upstream.sh

## Branch structure
- main        → clean mirror of upstream only
- dev         → active working branch
- haptic-gripper  → FSR sensor housing design
- method-x-plates → custom print plate files
- asa-mods        → geometry tweaks for ASA material properties
