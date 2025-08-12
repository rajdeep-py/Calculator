# Scientific & Standard Calculator

A modern, feature-rich Flutter calculator app that supports both standard and scientific calculations. Built with GetX for state management and routing, featuring a sleek dark/light theme with smooth animations.

## 🌟 Features

### Calculator Modes
- **Standard Calculator**: Basic arithmetic operations (+, -, ×, ÷, %, +/-)
- **Scientific Calculator**: Advanced mathematical functions (sin, cos, tan, log, ln, √, ^, π, e, factorial, etc.)
- **Mode Toggle**: Seamless switching between Standard and Scientific modes

### User Interface
- **Theme Support**: Dark mode (primary) and Light mode
- **Responsive Design**: Works perfectly in both portrait and landscape orientations
- **Modern UI**: Minimalistic design with smooth animations
- **Adaptive Layout**: Scientific functions are optimally arranged in landscape mode

### Technical Features
- **GetX State Management**: Reactive state management for smooth performance
- **GetX Routing**: Clean navigation system
- **Modular Architecture**: Separate widgets for display, keypad, and controls
- **Local Computation**: All calculations performed locally in Dart
- **Null Safety**: Built with Flutter's null safety features

## 📱 Screenshots

### Standard Mode
- Clean interface with essential arithmetic operations
- Large, easy-to-read display
- Color-coded buttons for different function types

### Scientific Mode
- Extended functionality with trigonometric functions
- Logarithmic and exponential operations
- Mathematical constants (π, e)
- Advanced operations (factorial, power, square root)

## 🏗️ Project Structure

```
lib/
├── main.dart                      # App entry point
├── controller/
│   └── calculator_controller.dart # GetX controller for state management
├── routes/
│   └── app_routes.dart           # GetX routes configuration
├── screens/
│   ├── splash_screen.dart        # Animated splash screen
│   └── calculator_screen.dart    # Main calculator interface
├── theme/
│   └── app_theme.dart           # Dark and light themes
└── widgets/
    ├── calculator_button.dart    # Reusable button component
    ├── calculator_display.dart   # Display widget
    ├── calculator_keypad.dart    # Keypad layout manager
    └── mode_toggle.dart         # Mode switching widget
```

## 🚀 Getting Started

### Prerequisites

Before you begin, ensure you have the following installed:

1. **Flutter SDK** (Latest stable version)
2. **Dart SDK** (Included with Flutter)
3. **Android Studio** or **VS Code** with Flutter extensions
4. **Git** for version control

### Flutter Installation Guide

#### Windows
1. Download Flutter SDK from [flutter.dev](https://flutter.dev/docs/get-started/install/windows)
2. Extract the zip file to a desired location (e.g., `C:\flutter`)
3. Add Flutter to your PATH:
   - Search for "Environment Variables" in Windows
   - Add `C:\flutter\bin` to your PATH
4. Run `flutter doctor` to verify installation

#### macOS
```bash
# Using Homebrew
brew install flutter

# Or download from flutter.dev and add to PATH
export PATH="$PATH:/path/to/flutter/bin"
```

#### Linux
```bash
# Download Flutter SDK
wget https://storage.googleapis.com/flutter_infra_release/releases/stable/linux/flutter_linux_3.x.x-stable.tar.xz

# Extract and add to PATH
tar xf flutter_linux_3.x.x-stable.tar.xz
export PATH="$PATH:/path/to/flutter/bin"
```

### Verify Flutter Installation
```bash
flutter doctor
```

This command checks your environment and displays a report of the status of your Flutter installation.

## 📥 Clone and Setup

### 1. Clone the Repository
```bash
git clone https://github.com/rajdeep-py/Calculator.git
cd Calculator
```

### 2. Install Dependencies
```bash
flutter pub get
```

### 3. Run the App
```bash
# Run on connected device or emulator
flutter run

# Run on specific device
flutter devices  # List available devices
flutter run -d <device_id>

# Run in release mode
flutter run --release
```

### 4. Build for Production

#### Android APK
```bash
flutter build apk --release
```

#### Android App Bundle
```bash
flutter build appbundle --release
```

#### iOS (macOS only)
```bash
flutter build ios --release
```

## 🛠️ Development Setup

### VS Code Extensions (Recommended)
- Flutter
- Dart
- Flutter Tree
- Pubspec Assist

### Android Studio Plugins
- Flutter Plugin
- Dart Plugin

## 📦 Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8
  get: ^4.6.6  # State management and routing

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^5.0.0
```

## 🎯 Usage

### Basic Operations
1. Launch the app to see the splash screen
2. The app opens in Standard mode by default
3. Tap numbers and operators to perform calculations
4. Use the toggle at the top to switch to Scientific mode

### Scientific Functions
- **Trigonometric**: sin, cos, tan (in degrees)
- **Logarithmic**: log (base 10), ln (natural log)
- **Power**: x², x^y, √x
- **Constants**: π (pi), e (Euler's number)
- **Others**: factorial (!), reciprocal (1/x)

### Theme Toggle
- Tap the theme icon in the app bar to switch between dark and light modes
- Settings persist across app sessions

## 🧮 Calculator Functions

### Standard Mode
| Button | Function |
|--------|----------|
| 0-9 | Number input |
| + | Addition |
| - | Subtraction |
| × | Multiplication |
| ÷ | Division |
| % | Modulo |
| +/- | Toggle sign |
| . | Decimal point |
| = | Calculate result |
| C | Clear all |

### Scientific Mode
| Button | Function |
|--------|----------|
| sin | Sine |
| cos | Cosine |
| tan | Tangent |
| log | Logarithm (base 10) |
| ln | Natural logarithm |
| √ | Square root |
| x² | Square |
| x^y | Power |
| π | Pi constant |
| e | Euler's number |
| x! | Factorial |
| 1/x | Reciprocal |

## 🏗️ Architecture

The app follows a clean architecture pattern:

- **GetX Controller**: Manages app state and business logic
- **Widgets**: Reusable UI components
- **Themes**: Centralized styling
- **Routes**: Navigation management

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 👨‍💻 Author

**Rajdeep** - [@rajdeep-py](https://github.com/rajdeep-py)

## 🐛 Bug Reports

If you encounter any bugs or issues, please report them on the [Issues](https://github.com/rajdeep-py/Calculator/issues) page.

## ⭐ Show your support

Give a ⭐️ if this project helped you!
