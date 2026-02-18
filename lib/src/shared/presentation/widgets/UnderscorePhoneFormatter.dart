import 'package:flutter/services.dart';
import 'package:uyr_doctor/src/core/helper/helper.dart';

class UnderscorePhoneFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {

    final formatted = Helper.formatPhoneWithUnderscore(newValue.text);

    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
}