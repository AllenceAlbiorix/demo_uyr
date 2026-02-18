import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:uyr_doctor/src/core/helper/AppValidations.dart';
import 'package:uyr_doctor/src/core/route/router.gr.dart';
import 'package:uyr_doctor/src/features/auth/forgot_password/domain/models/send_otp_response.dart'; // <-- import your model
import 'package:uyr_doctor/src/features/auth/forgot_password/domain/repositories/abstract_send_otp_repository.dart';

class ForgotPasswordNotifier extends ChangeNotifier {
  final AbstractSendOtpRepository sendOtpRepository;

  ForgotPasswordNotifier(this.sendOtpRepository);

  final TextEditingController forgotPasswordController =
      TextEditingController();

  String? forgotPasswordError;
  bool _isLoading = false;
  String? _email;

  bool get isLoading => _isLoading;

  String? get email => _email;

  SendOtpResponse? _otpResponse;

  SendOtpResponse? get otpResponse => _otpResponse;

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void validateForgotPassword() {
    final value = forgotPasswordController.text.trim();
    if (value.isEmpty) {
      forgotPasswordError = AppValidations.emailRequired;
    } else if (!AppValidations.emailRegex.hasMatch(value)) {
      forgotPasswordError = AppValidations.emailRequired; // fixed here
    } else {
      forgotPasswordError = null;
      _email = value;
    }
    notifyListeners();
  }

  bool validateAll() {
    validateForgotPassword();
    return forgotPasswordError == null;
  }

  void clearAllFields() {
    forgotPasswordController.clear();
  }

  void clearAllErrorMessage() {
    forgotPasswordError = "";
    notifyListeners();
  }

  Future<void> forgotPassword(BuildContext context) async {
    clearAllErrorMessage();
    if (!validateAll()) return;

    _setLoading(true);

    bool isSuccess = false;

    final result = await sendOtpRepository.sendOtp(_email ?? "");

    result.fold((failure) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(failure.errorMessage)),
      );
    }, (response) {
      _otpResponse = response;
      notifyListeners();

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(response.message ?? "")),
      );

      if (response.status?.contains("error") ?? false) {
        context.router.replace(ForgotPasswordRoute());
      } else {
        context.router.push(
            OtpVerificationRoute(resetPasswordkey: response.resetPasswordKey,email:_email,isFromForgotPassword: true));
      }
    });

    _setLoading(false);
  }
}
