import 'package:dartz/dartz.dart';
import 'package:flutter/cupertino.dart';
import 'package:uyr_doctor/main.dart';
import 'package:uyr_doctor/src/core/network/error/failures.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/domain/models/response_models/about_us_response.dart';

import '../../domain/repositories/abstract_profile_repository.dart';
class ArticlesNotifier extends ChangeNotifier {
  final AbstractProfileRepository _repository = sl<AbstractProfileRepository>();

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  AboutUsResponse? _artclesResponse;
  AboutUsResponse? get aboutUsResponse => _artclesResponse;

  /// Keep track of expanded states
  final List<bool> _expandedList = [];
  List<bool> get expandedList => _expandedList;

  void initialize(int length) {
    if (_expandedList.isEmpty) {
      _expandedList.addAll(List.filled(length, false));
    }
  }

  bool isExpanded(int index) => _expandedList[index];

  void toggleExpand(int index) {
    _expandedList[index] = !_expandedList[index];
    notifyListeners();
  }

  Future<void> fetchArticles() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final Either<Failure, AboutUsResponse> result =
    await _repository.aboutUs();

    result.fold(
          (failure) {
        _errorMessage = failure.errorMessage;
      },
          (response) {
        _artclesResponse = response;
        if (response.blog != null) {
          initialize(response.blog!.length);
        }
      },
    );

    _isLoading = false;
    notifyListeners();
  }
}
