import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:uyr_doctor/src/core/helper/helper.dart';
import 'package:uyr_doctor/src/shared/data/data_sources/app_shared_prefs.dart';
import 'package:uyr_doctor/src/shared/domain/entities/language_enum.dart';

import 'main.dart';

class AppNotifier extends ChangeNotifier {
  late bool darkTheme;
  Locale locale = const Locale("en");

  bool isDarkMode = false;

  bool isConnected = true; // Network status
  final Connectivity _connectivity = Connectivity();
  StreamSubscription<List<ConnectivityResult>>? connectivitySubscription;

  AppNotifier() {
    _initialise();
  }

  Future _initialise() async {
    await initialize();
    darkTheme = Helper.isDarkTheme();
    notifyListeners();
  }

  Future<void> initialize() async {
    final result = await _connectivity.checkConnectivity();
    updateConnectivityStatus(result);

    connectivitySubscription = _connectivity.onConnectivityChanged
        .listen((List<ConnectivityResult> result) {
      updateConnectivityStatus(result);
    });
  }

  void updateConnectivityStatus(List<ConnectivityResult> results) {
    bool newConnectionStatus = results.contains(ConnectivityResult.wifi) ||
        results.contains(ConnectivityResult.mobile) ||
        results.contains(ConnectivityResult.ethernet);
    if (newConnectionStatus != isConnected) {
      isConnected = newConnectionStatus;
      notifyListeners();
    }
  }

  void toggleTheme() {
    isDarkMode = !isDarkMode;
    sl<AppSharedPrefs>().setDarkTheme(isDarkMode);
    isDarkMode = Helper.isDarkTheme();
    debugPrint("Theme toggled: $isDarkMode"); // ✅ Check if this prints
    notifyListeners();
  }

  void updateThemeTitle(bool newDarkTheme) {
    darkTheme = newDarkTheme;
    if (Helper.isDarkTheme()) {
      SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.light);
    } else {
      SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.dark);
    }
    notifyListeners();
  }

  void setLocale(BuildContext context, LanguageEnum newLocale) {
    locale = Locale(newLocale.name);
    notifyListeners();
    sl<AppSharedPrefs>().setLang(newLocale);
  }
}
