import 'package:flutter/material.dart';

class CheckOutNotifier extends ChangeNotifier {
  bool _agreed = false;
  bool _isCheckoutLoading = false;


  bool get isCheckoutLoading => _isCheckoutLoading;

  set isCheckoutLoading(bool value) {
    _isCheckoutLoading = value;
    notifyListeners();
  }

  bool get agreed => _agreed;

  void toggleAgreement(bool value) {
    _agreed = value;
    notifyListeners();
  }

  void resetAgreement() {
    _agreed = false;
    notifyListeners();
  }
}
