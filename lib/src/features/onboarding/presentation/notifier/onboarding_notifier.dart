import 'package:flutter/material.dart';

class OnboardingNotifier extends ChangeNotifier {
  int _currentPage = 0;
  final PageController pageController = PageController();

  int get currentPage => _currentPage;

  final List<Map<String, String>> onboardingData = [
    {
      'title': 'Expert Doctor',
      'highlight': 'Advice Online',
      'desc': 'Access professional medical guidance conveniently from the comfort of your home.'
    },
    {
      'title': 'Doctor Support, Always',
      'highlight': 'Ready',
      'desc': 'We are here to support your health needs anytime.'
    },
    {
      'title': '24/7 Medical',
      'highlight': 'Assistance',
      'desc': 'We are always available for you, wherever you are.'
    },
  ];

  void changePage(int index) {
    _currentPage = index;
    notifyListeners();
  }

  void nextPage() {
    if (_currentPage < onboardingData.length - 1) {
      pageController.nextPage(
          duration: Duration(milliseconds: 300), curve: Curves.easeInOut);
    } else {
      // Navigate to login or home
    }
  }
}
