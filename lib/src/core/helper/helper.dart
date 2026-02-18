import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:uyr_doctor/main.dart' show sl, appRouteConfig;
import 'package:uyr_doctor/src/shared/object_box_service.dart';

import '../../shared/data/data_sources/app_shared_prefs.dart';
import '../../shared/domain/entities/language_enum.dart';
import '../route/router.gr.dart';
import '../utils/constant/app_constants.dart';

class Helper {
  /// Get language
  static LanguageEnum getLang() {
    LanguageEnum? lang;
    lang = sl<AppSharedPrefs>().getLang();
    lang = lang ?? LanguageEnum.en;
    return lang;
  }

  /// Get svg picture path
  static String getSvgPath(String name) {
    return "$svgPath$name";
  }

  /// Get image picture path
  static String getImagePath(String name) {
    return "$imagePath$name";
  }

  /// Get vertical space
  static double getVerticalSpace() {
    return 10.h;
  }

  /// Get horizontal space
  static double getHorizontalSpace() {
    return 10.w;
  }

  static String getInitials(String name) {
    final parts = name.trim().split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    } else if (parts.isNotEmpty) {
      return parts[0][0].toUpperCase();
    }
    return '';
  }

  /// Get Dio Header
  static Map<String, dynamic> getHeaders() {
    return {}..removeWhere((key, value) => value == null);
  }

  static bool isDarkTheme() {
    return sl<AppSharedPrefs>().getIsDarkTheme();
  }

  static Future<void> setOrientationAndUIStyle({
    List<DeviceOrientation> orientations = const [DeviceOrientation.portraitUp],
    SystemUiOverlayStyle style = SystemUiOverlayStyle.light,
  }) async {
    await SystemChrome.setPreferredOrientations(orientations);
    SystemChrome.setSystemUIOverlayStyle(style);
  }

  /// Set portrait orientation with light system UI
  static Future<void> setPortraitLightMode() {
    return setOrientationAndUIStyle(
      orientations: [DeviceOrientation.portraitUp],
      style: SystemUiOverlayStyle.light,
    );
  }

  /// Set portrait orientation with dark system UI
  static Future<void> setPortraitDarkMode() {
    return setOrientationAndUIStyle(
      orientations: [DeviceOrientation.portraitUp],
      style: SystemUiOverlayStyle.dark,
    );
  }

  static Future<void> setLandscapeLightMode() {
    return setOrientationAndUIStyle(
      orientations: [
        DeviceOrientation.landscapeLeft,
        DeviceOrientation.landscapeRight
      ],
      style: SystemUiOverlayStyle.light,
    );
  }

  /// Set landscape orientation with dark system UI
  static Future<void> setLandscapeDarkMode() {
    return setOrientationAndUIStyle(
      orientations: [
        DeviceOrientation.landscapeLeft,
        DeviceOrientation.landscapeRight
      ],
      style: SystemUiOverlayStyle.dark,
    );
  }
  static String formatDate(String? dateStr) {
    if (dateStr == null || dateStr.isEmpty) return "";

    try {
      final dateTime = DateTime.parse(dateStr).toLocal();
      return DateFormat("MMM dd, yyyy").format(dateTime);
    } catch (e) {
      return dateStr; // fallback if parsing fails
    }
  }

  static String maskEmail(String email) {
    if (email.isEmpty || !email.contains('@')) return email;

    final parts = email.split('@');
    final name = parts[0];
    final domain = parts[1];

    if (name.length <= 2) {
      return name[0] + '****@' + domain;
    }

    return name.substring(0, 2) + '****@' + domain;
  }

  /// Mask phone -> +91-***-****
 static String maskPhone(String phone) {
    if (phone.isEmpty) return phone;

    final cleaned = phone.replaceAll(' ', '');

    if (!cleaned.startsWith('+')) {
      return _maskWithGroups(cleaned);
    }

    final splitIndex = cleaned.length - 10;
    final countryCode = cleaned.substring(0, splitIndex);
    final numberPart = cleaned.substring(splitIndex);

    final masked = _maskWithGroups(numberPart);

    return "$countryCode $masked";
  }

  static String _maskWithGroups(String numberPart) {
    final masked = '*' * numberPart.length;

    if (masked.length != 10) return masked;

    return "${masked.substring(0, 3)}_${masked.substring(3, 6)}_${masked.substring(6)}";
  }
  static String formatPhoneWithUnderscore(String phone) {
    if (phone.isEmpty) return phone;

    // Keep only digits
    final digits = phone.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.length < 10) return digits;
    final lastTen = digits.substring(digits.length - 10);

    final buffer = StringBuffer();
    for (int i = 0; i < lastTen.length; i++) {
      buffer.write(lastTen[i]); // write actual digit

      if (i == 2 || i == 5) {
        buffer.write('_');
      }
    }

    return buffer.toString();
  }

  static Future<void> clearUserData() async {
    try {
      // clear ObjectBox token + user
      await sl<ObjectBoxService>().clearAll();
      // final ctx = navigatorKey.currentContext;
      // if (ctx != null) {
      appRouteConfig.replaceAll([SignInRoute()]);
      // }
      print("✅ User data cleared successfully");
    } catch (e) {
      print("❌ Error clearing user data: $e");
    }
  }
}
