# PPE Detector UI

A real-time Personal Protective Equipment (PPE) detection mobile application designed for workplace safety monitoring. This Flutter application provides an intuitive interface for scanning and detecting PPE compliance, including face masks, helmets, and other protective gear.

## Features

- **Real-Time Camera Feed** - Live camera preview for continuous monitoring
- **PPE Detection Overlay** - Visual bounding boxes highlighting detected items
- **Mask Detection** - Specifically tracks face mask usage
- **Safety Status Indicators** - Clear visual feedback (green/red) for compliance status
- **Detection Simulation Mode** - Demo mode to test UI interactions
- **Responsive Overlay** - Dynamic positioning of detection boxes
- **Control Panel** - User controls for starting/stopping scans
- **Medical-Grade UI Theme** - Clean, professional teal color scheme suitable for healthcare and industrial settings

## Tech Stack

- **Framework**: Flutter
- **Language**: Dart
- **UI Pattern**: Stack-based layered architecture
- **Theme**: Material Design 3 with medical/safety color palette

## Project Structure

```
lib/
├── main.dart                # App entry point and main UI
├── try.dart                 # Alternative implementation with simulation
└── test/
    └── widget_test.dart     # Widget tests
```

## Key Components

### Main Interface (main.dart)
- `PpeApp` - Root application widget with Material 3 theming
- `PpeHomeScreen` - Main detection interface
- Layered Stack architecture:
  - **Layer 1**: Camera feed placeholder (black background with camera icon)
  - **Layer 2**: Detection overlay with bounding box
  - **Layer 3**: Bottom control panel with status and controls

### Detection Overlay
- Red border: No PPE / Non-compliant
- Green border: PPE detected / Compliant
- Label displays detection status ("MASK DETECTED", "NO MASK DETECTED")

### Control Panel
- Status display showing current scan state
- Start/Stop button for scan control
- Elevated card design with shadow for visibility

## How It Works

1. **Camera Layer** - Displays a placeholder for the live camera feed (to be integrated with camera package)
2. **Detection Layer** - Renders bounding boxes indicating where PPE should be detected
3. **Status Layer** - Shows real-time compliance status at the top of detection box
4. **Control Layer** - Bottom panel for user interaction

The UI is designed to be integrated with backend AI/ML models (such as TensorFlow Lite or custom ML solutions) for actual PPE detection.

## Installation & Running

### Prerequisites
- Flutter SDK installed (version 3.0 or higher)
- Dart SDK
- Android Studio / VS Code with Flutter extensions

### Steps

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd ppe_detector_ui
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

### Building for Release

**Android:**
```bash
flutter build apk --release
```

**iOS:**
```bash
flutter build ios --release
```

## Screenshots

| Main Scanner | Detection Alert | Control Panel |
|--------------|-----------------|---------------|
| ![Scanner](screenshots/scanner.png) | ![Alert](screenshots/alert.png) | ![Controls](screenshots/controls.png) |

*Add your own screenshots to the `screenshots/` folder and update the paths above.*

## Integration Guide

To connect this UI with actual PPE detection:

1. **Camera Integration** - Add camera package:
   ```yaml
   dependencies:
     camera: ^0.10.0
   ```

2. **ML Model** - Integrate TensorFlow Lite:
   ```yaml
   dependencies:
     tflite_flutter: ^0.9.0
   ```

3. **Real-time Detection** - Process camera frames through your ML model and update the overlay coordinates

4. **Backend API** - Optionally connect to a remote API for cloud-based detection

## Future Improvements

- [ ] Integrate actual camera feed using camera package
- [ ] Add TensorFlow Lite model for real-time mask/helmet detection
- [ ] Support multiple PPE types (masks, helmets, gloves, safety glasses)
- [ ] Add audio alerts for non-compliance
- [ ] Implement recording and logging of detection events
- [ ] Add thermal imaging support for temperature screening
- [ ] Create admin dashboard for monitoring multiple cameras
- [ ] Add attendance/compliance tracking and reporting
- [ ] Implement face recognition for employee identification
- [ ] Add night mode for low-light environments
- [ ] Support for edge device integration (Raspberry Pi, Jetson Nano)
- [ ] Multi-language support for global deployment

## Use Cases

- **Healthcare Facilities** - Monitor mask compliance in hospitals and clinics
- **Manufacturing Plants** - Ensure helmet and safety gear compliance
- **Construction Sites** - Safety gear verification
- **Food Processing** - Hygiene and PPE compliance
- **Office Buildings** - Post-pandemic safety monitoring

## License

This project is licensed under the MIT License.

---

Built with Flutter
