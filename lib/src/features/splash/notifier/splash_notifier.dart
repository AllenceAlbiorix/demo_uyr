import 'package:auto_route/auto_route.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:uyr_doctor/main.dart';
import 'package:uyr_doctor/src/core/network/error/failures.dart';
import 'package:uyr_doctor/src/core/route/router.gr.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/domain/models/response_models/about_us_response.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/domain/repositories/abstract_profile_repository.dart';

class SplashNotifier extends ChangeNotifier {
  final AbstractProfileRepository _repository = sl<AbstractProfileRepository>();

  bool _isLoading = false;

  bool get isLoading => _isLoading;

  String? _errorMessage;

  String? get errorMessage => _errorMessage;

  AboutUsResponse? _aboutUsesponse;

  AboutUsResponse? get aboutUsResponse => _aboutUsesponse;

  Future<void> aboutUs(BuildContext context) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final Either<Failure, AboutUsResponse> result = await _repository.aboutUs();

    result.fold(
      (failure) {
        _errorMessage = failure.errorMessage;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text("Failed to load terms: ${failure.errorMessage}")),
        );
        _isLoading = false;
        notifyListeners();
      },
      (response) {
        _aboutUsesponse = response;
        if (response.termsConditionData?.description != null) {
          context.router.replaceAll([
            TermsConditionsRoute(
                termsConditionData: response.termsConditionData!),
          ]);
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
                content: Text("Terms and Conditions are not available.")),
          );
          _isLoading = false; // Ensure loading state is reset
          notifyListeners();
        }
      },
    );
  }
}
