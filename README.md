# Calculator App

A simple calculator app built with Flutter.

## Features

- Basic arithmetic operations: addition (`+`), subtraction (`-`), multiplication (`*`), and division (`/`)
- Decimal number input (`.`)
- Clear button (`clear`) to reset the current input and pending operation
- Persists the last calculated result across app restarts using `shared_preferences`
- Responsive button sizing based on screen width
- Dark background UI with circular number and operator buttons

## Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (Dart SDK `^3.14.3`)

### Run Locally

```bash
flutter pub get
flutter run
```

## Project Structure

- `lib/main.dart` — App entry point, calculator UI layout, arithmetic state logic, and local result persistence (`MainApp` / `_MainAppState`)
- `pubspec.yaml` — Project metadata and dependencies (`flutter`, `material_ui`, `shared_preferences`)
