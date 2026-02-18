import 'package:flutter/material.dart';
import 'package:uyr_doctor/main.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/domain/models/response_models/LogoutResponse.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/domain/repositories/abstract_profile_repository.dart';
import 'package:uyr_doctor/src/core/network/error/failures.dart';
import 'package:dartz/dartz.dart';
import 'package:uyr_doctor/src/shared/object_box_service.dart';

class LogoutNotifier extends ChangeNotifier {
  final AbstractProfileRepository _repository = sl<AbstractProfileRepository>();

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  LogoutResponse? _logoutResponse;
  LogoutResponse? get logoutResponse => _logoutResponse;

  Future<void> logoutUser() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final Either<Failure, LogoutResponse> result =
    await _repository.logoutUser();

    result.fold(
          (failure) {
        _errorMessage = failure.errorMessage;
      },
          (response) {
        _logoutResponse = response;
        sl<ObjectBoxService>().clearAll();
      },
    );

    _isLoading = false;
    notifyListeners();
  }
}
