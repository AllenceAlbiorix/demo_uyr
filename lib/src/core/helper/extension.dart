
import 'package:flutter/material.dart';
import 'package:uyr_doctor/src/core/translations/l10n.dart';

extension BuildContextExtension on BuildContext {
  Size get mSize => MediaQuery.of(this).size;
}

/// get the current localization instance
extension LocalizationExtension on S {
  static S getLocalizedText() {
    return S.current;
  }
}

extension NumberExtension on num {
  /// Horizontal Spaced SizedBox
  Widget get toHSB {
    return SizedBox(width: toDouble());
  }

  /// Vertical Spaced SizedBox
  Widget get toVSB {
    return SizedBox(height: toDouble());
  }

  /// All EdgeInsets
  EdgeInsets get toAllPadding {
    return EdgeInsets.all(toDouble());
  }

  /// Horizontal EdgeInsets
  EdgeInsets get toHorizontal {
    return EdgeInsets.symmetric(horizontal: toDouble());
  }

  /// Vertical EdgeInsets
  EdgeInsets get toVertical {
    return EdgeInsets.symmetric(vertical: toDouble());
  }

  /// All Circular BorderRadius
  BorderRadius get toAllBorderRadius {
    return BorderRadius.all(Radius.circular(toDouble()));
  }
}