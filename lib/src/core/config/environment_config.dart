// src/core/config/environment_config.dart
import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

/// Define all supported environments
enum AppEnvironment { development, production }

class EnvironmentConfig {
  /// Holds the current environment and allows widgets to listen for changes
  static final ValueNotifier<AppEnvironment> _currentEnvironmentNotifier =
      ValueNotifier<AppEnvironment>(_getInitialEnvironment());

  /// Public accessors
  static ValueListenable<AppEnvironment> get currentEnvironmentNotifier =>
      _currentEnvironmentNotifier;

  static AppEnvironment get currentEnvironment =>
      _currentEnvironmentNotifier.value;

  /// ✅ Get base URL based on current environment
  static String get baseUrl {
    switch (_currentEnvironmentNotifier.value) {
      case AppEnvironment.development:
        return dotenv.env['DEV_BASE_URL'] ?? "https://dev.uyrdoctors.com/";
      case AppEnvironment.production:
        return dotenv.env['PROD_BASE_URL'] ?? "https://uyrdoctors.com/";
    }
  }

  /// ✅ Initialize environment configuration (call this in main.dart)
  static Future<void> init() async {
    await dotenv.load(fileName: ".env");

    debugPrint("✅ EnvironmentConfig initialized");
    debugPrint("🌐 Current environment: ${currentEnvironment.name}");
    debugPrint("🌍 Base URL: $baseUrl");
  }

  static void setEnvironment(AppEnvironment env) {
    if (env == _currentEnvironmentNotifier.value) return;

    _currentEnvironmentNotifier.value = env;

    debugPrint("🔁 Switched to environment: ${env.name}");
    debugPrint("🌍 Updated Base URL: $baseUrl");
  }

  /// 🔧 Determine the initial environment using Dart define or build mode
  static AppEnvironment _getInitialEnvironment() {
    // Read ENV from command line define
    const env = String.fromEnvironment('ENV', defaultValue: 'prod');

    if (env == 'prod') {
      return AppEnvironment.production;
    } else {
      return kDebugMode
          ? AppEnvironment.development
          : AppEnvironment.production;
    }
  }
}
