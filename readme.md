# Doctor App - Project Documentation

This project is a Flutter application for a Doctor appointment system.

## 🛠 Project Structure

The project follows a feature-first architecture, organized within `lib/src`:

```
lib/src/
├── core/           # Core utilities, configuration, and shared logic
│   ├── config/     # Environment and app configuration
│   ├── route/      # Navigation and routing (AutoRoute)
│   ├── style/      # App theme, colors, and text styles
│   ├── translations/ # Localization files (l10n)
│   └── utils/      # Helper functions and constants
├── features/       # Feature-specific code (Screen, Bloc, Repository)
│   ├── auth/       # Authentication (Login, Register, etc.)
│   ├── dashboard/  # Main dashboard and navigation
│   ├── appointment/# Appointment scheduling and management
│   ├── profile/    # User profile management
│   └── ...         # Other feature modules
└── shared/         # Shared widgets, services, and models
    ├── domain/     # Shared entities and use cases
    ├── data/       # Shared data sources and repositories
    └── presentation/ # Common UI components
```

## 📦 Key Packages

*   **State Management**: `flutter_bloc`
*   **Routing**: `auto_route`
*   **Dependency Injection**: `get_it`, `injectable`
*   **Networking**: `dio`
*   **Local Database**: `objectbox`
*   **Localization**: `flutter_localizations`, `intl`, `intl_utils`
*   **Code Generation**: `build_runner`, `freezed`, `json_serializable`

## 🚀 Setup & Installation

### 1. Prerequisites
Ensure you have the following installed:
*   [Flutter SDK](https://flutter.dev/docs/get-started/install)
*   Dart SDK

### 2. Clone the Repository
```bash
git clone https://github.com/jalpeshrajani29/uyr-mobileapp
cd doctorapp
```

### 3. Install Dependencies
```bash
flutter pub get
```

### 4. Code Generation
This project uses code generation for routing, database, and localization. You **must** run these commands before running the app.

**Generate all files (AutoRoute, ObjectBox, Freezed):**
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

**Generate Translations:**
```bash
flutter pub run intl_utils:generate
```

## ▶️ Running the App

### Development Mode
```bash
flutter run --dart-define=isProd=false
```

### Production Mode
```bash
flutter run --dart-define=isProd=true
```

> **Note:** The default run mode (if no `dart-define` is provided) is **Production**.