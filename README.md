# AI Business Analyst (BA Bot) 🤖

[![Flutter Version](https://img.shields.io/badge/Flutter-3.1.2+-blue.svg)](https://flutter.dev/)
[![Dart Version](https://img.shields.io/badge/Dart-3.1.2+-blue.svg)](https://dart.dev/)
[![License](https://img.shields.io/badge/license-MIT-green.svg)](LICENSE)

AI Business Analyst is an intelligent Flutter-based application designed to streamline business analysis workflows. This powerful tool assists business analysts with project scope management, documentation, and structured work breakdown, leveraging modern Flutter architecture patterns and state management.

## 📋 Table of Contents

- [Features](#features)
- [Architecture](#architecture)
- [Project Structure](#project-structure)
- [Tech Stack](#tech-stack)
- [Getting Started](#getting-started)
- [Installation](#installation)
- [Running the Application](#running-the-application)
- [State Management](#state-management)
- [Theming](#theming)
- [Contributing](#contributing)
- [License](#license)

## ✨ Features

- **📝 Scope of Work Management**: Create and manage comprehensive project scopes with detailed descriptions
- **🗂️ Section Management**: Add, edit, and remove work sections dynamically
- **🎨 Modern UI/UX**: Clean, intuitive interface with custom Material Design theming
- **🌓 Theme Support**: Beautiful light and dark theme implementations
- **📱 Responsive Design**: Optimized for multiple screen sizes and platforms
- **🔄 Real-time Updates**: Instant state updates using BLoC pattern
- **🎯 Drag & Drop**: Interactive drag-and-drop functionality for enhanced user experience
- **⚡ Performance Optimized**: Efficient state management and rendering

## 🏗️ Architecture

This project follows **Clean Architecture** principles combined with **Feature-First** organization and implements the **BLoC (Business Logic Component)** pattern for state management.

### Architecture Layers

```
┌─────────────────────────────────────┐
│         Presentation Layer          │
│    (UI Components & Pages)          │
│  - Widgets                          │
│  - Pages                            │
│  - Components                       │
└──────────────┬──────────────────────┘
               │
┌──────────────▼──────────────────────┐
│       Business Logic Layer          │
│         (BLoC/Cubit)                │
│  - State Management                 │
│  - Business Logic                   │
│  - Event Handling                   │
└──────────────┬──────────────────────┘
               │
┌──────────────▼──────────────────────┐
│          Data Layer                 │
│    (Models & Utilities)             │
│  - State Models                     │
│  - Entities                         │
│  - Utilities                        │
└─────────────────────────────────────┘
```

### Key Architectural Patterns

1. **BLoC Pattern**: Separates business logic from UI, making code testable and maintainable
2. **Feature-Based Structure**: Each feature is self-contained with its own cubit, state, and views
3. **Immutable State**: Uses `Equatable` for efficient state comparison and immutability
4. **Single Responsibility**: Each class has a single, well-defined purpose
5. **Dependency Injection**: BLoC providers manage dependencies cleanly

## 📁 Project Structure

```
lib/
├── app/
│   ├── app.dart                 # Main app widget
│   └── theme.dart               # App-wide theme configuration
├── ui/
│   ├── components/              # Reusable UI components
│   │   └── app_textfield_widget.dart
│   ├── scope_of_work_page/      # Scope of Work feature
│   │   ├── cubit/
│   │   │   ├── scope_of_work_cubit.dart    # Business logic
│   │   │   └── scope_of_work_state.dart    # State definitions
│   │   └── view/
│   │       ├── scope_of_work_page.dart     # Main page
│   │       └── section_widget.dart         # Section UI component
│   └── scope_page/              # Drag & drop functionality
│       ├── draggable.dart
│       ├── gallery_drag.dart
│       ├── gallery_item.dart
│       └── grid_gallery.dart
├── utils/
│   └── string_utils.dart        # String utility functions
└── main.dart                    # Application entry point
```

### Directory Breakdown

- **`app/`**: Core application setup, theming, and configuration
- **`ui/`**: All user interface code organized by features
- **`ui/components/`**: Reusable widgets used across multiple features
- **`ui/scope_of_work_page/`**: Complete feature module with cubit and views
- **`utils/`**: Helper functions and utilities

## 🛠️ Tech Stack

### Core Framework
- **Flutter SDK**: `>=3.1.2 <4.0.0`
- **Dart**: `>=3.1.2 <4.0.0`

### State Management
- **flutter_bloc**: `^8.1.3` - Predictable state management library
- **equatable**: `^2.0.5` - Value equality for better state comparison

### UI & Design
- **google_fonts**: `^5.1.0` - Beautiful custom fonts (Open Sans)
- **cupertino_icons**: `^1.0.2` - iOS-style icons

### Development Tools
- **flutter_lints**: `^2.0.0` - Recommended linting rules for Flutter
- **flutter_test**: SDK - Testing framework

## 🚀 Getting Started

### Prerequisites

Before you begin, ensure you have the following installed:

- **Flutter SDK** (3.1.2 or higher)
  ```bash
  flutter --version
  ```
- **Dart SDK** (3.1.2 or higher)
- **Git**
- **IDE**: VS Code, Android Studio, or IntelliJ IDEA
- **Platform-specific requirements**:
  - **macOS**: Xcode for iOS development
  - **Windows**: Visual Studio for Windows development
  - **Linux**: Development tools for Linux
  - **Web**: Chrome for web development

### Check Flutter Installation

```bash
flutter doctor -v
```

This command checks your environment and displays a report of the status of your Flutter installation.

## 📥 Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/kevonbruce/ai-business-analyst.git
   cd ai-business-analyst
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Verify installation**
   ```bash
   flutter pub deps
   ```

## ▶️ Running the Application

### Web

```bash
flutter run -d chrome
```

### macOS

```bash
flutter run -d macos
```

### Windows

```bash
flutter run -d windows
```

### Linux

```bash
flutter run -d linux
```

### iOS (requires macOS)

```bash
flutter run -d ios
```

### Android

```bash
flutter run -d android
```

### Development Mode with Hot Reload

The application supports Flutter's hot reload feature. After running the app, make changes to the code and press:
- **`r`** - Hot reload
- **`R`** - Hot restart
- **`q`** - Quit

## 🧪 Testing

### Run all tests

```bash
flutter test
```

### Run tests with coverage

```bash
flutter test --coverage
```

### Run widget tests

```bash
flutter test test/widget_test.dart
```

## 🎯 State Management

This application uses the **BLoC pattern** (Business Logic Component) implemented via `flutter_bloc` and `Cubit`.

### Cubit Flow

```
User Action → UI Event → Cubit Method → State Update → UI Rebuild
```

### Example: Scope of Work Cubit

```dart
class ScopeOfWorkCubit extends Cubit<ScopeOfWorkState> {
  ScopeOfWorkCubit() : super(const ScopeOfWorkState());

  void updateScopeName(String name) {
    emit(ScopeOfWorkState(
      name: name,
      description: state.description,
      sections: state.sections,
    ));
  }
  
  // More methods...
}
```

### State Model

```dart
class ScopeOfWorkState extends Equatable {
  const ScopeOfWorkState({
    this.name,
    this.description,
    this.sections = const [],
  });

  final String? name;
  final String? description;
  final List<ScopeOfWorkSection> sections;

  @override
  List<Object?> get props => [name, description, sections];
}
```

### Benefits of BLoC Pattern

- ✅ **Testability**: Business logic is separated and easy to test
- ✅ **Reusability**: Cubits can be reused across different UI components
- ✅ **Predictability**: State changes are explicit and trackable
- ✅ **Performance**: Only affected widgets rebuild on state changes

## 🎨 Theming

The application features a comprehensive theming system with both light and dark mode support.

### Theme Files

- **Location**: `lib/app/theme.dart`
- **Font**: Google Fonts - Open Sans
- **Colors**: Custom color schemes for light and dark modes

### Using Themes

```dart
Theme.of(context).colorScheme.primary
Theme.of(context).textTheme.displayLarge
```

### Custom Color Scheme

```dart
Light Mode:
- Primary: #A89FEB (Purple)
- Secondary: #7B77D1 (Blue Purple)
- Background: #DEDEE0 (Light Gray)

Dark Mode:
- Primary: #6200EA (Deep Purple)
- Secondary: #3D5AFE (Blue)
- Background: #000000 (Black)
```

## 🔧 Configuration

### App Configuration

Main configuration files:
- **`pubspec.yaml`**: Dependencies and assets
- **`analysis_options.yaml`**: Linting rules
- **Platform-specific configs**: `android/`, `ios/`, `web/`, etc.

### Environment Setup

Configure environment variables or API keys in:
```dart
// lib/config/environment.dart (create if needed)
```

## 📱 Platform Support

- ✅ **Web**: Full support
- ✅ **macOS**: Full support
- ✅ **Windows**: Full support
- ✅ **Linux**: Full support
- ✅ **iOS**: Full support
- ✅ **Android**: Full support

## 🤝 Contributing

Contributions are welcome! Please follow these steps:

1. **Fork the repository**
2. **Create a feature branch**
   ```bash
   git checkout -b feature/amazing-feature
   ```
3. **Commit your changes**
   ```bash
   git commit -m 'Add some amazing feature'
   ```
4. **Push to the branch**
   ```bash
   git push origin feature/amazing-feature
   ```
5. **Open a Pull Request**

### Coding Standards

- Follow [Effective Dart](https://dart.dev/guides/language/effective-dart) guidelines
- Use `flutter_lints` recommendations
- Write meaningful commit messages
- Add tests for new features
- Update documentation as needed

## 🐛 Troubleshooting

### Common Issues

**Issue**: Dependencies not resolving
```bash
flutter clean
flutter pub get
```

**Issue**: Build fails
```bash
flutter clean
flutter pub get
flutter pub upgrade
flutter run
```

**Issue**: iOS build issues
```bash
cd ios
pod install
cd ..
flutter run
```

## 📚 Additional Resources

- [Flutter Documentation](https://docs.flutter.dev/)
- [BLoC Library Documentation](https://bloclibrary.dev/)
- [Dart Language Tour](https://dart.dev/guides/language/language-tour)
- [Flutter Cookbook](https://docs.flutter.dev/cookbook)
- [Effective Dart](https://dart.dev/guides/language/effective-dart)

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 👥 Authors

- **Kevon Bruce** - [kevonbruce@yahoo.com](mailto:kevonbruce@yahoo.com)

## 🙏 Acknowledgments

- Flutter team for the amazing framework
- BLoC library contributors
- Open source community

---

**Built with ❤️ using Flutter**
