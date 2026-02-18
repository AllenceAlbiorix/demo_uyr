import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:uyr_doctor/main.dart';
import 'package:uyr_doctor/src/core/network/error/failures.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/domain/models/response_models/about_us_response.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/domain/repositories/abstract_profile_repository.dart';

class AboutUsNotifier extends ChangeNotifier{
  final AbstractProfileRepository _repository = sl<AbstractProfileRepository>();

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  AboutUsResponse? _aboutUsesponse;
  AboutUsResponse? get aboutUsResponse => _aboutUsesponse;

  Future<void> aboutUs() async {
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
            _aboutUsesponse = response;

      },
    );

    _isLoading = false;
    notifyListeners();
  }
}