import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:uyr_doctor/src/core/helper/AppValidations.dart';
import 'package:uyr_doctor/src/core/route/router.gr.dart';
import 'package:uyr_doctor/src/features/auth/reset_password/domain/repositories/abstract_reset_password_repository.dart';


class ResetPasswordFormNotifier extends ChangeNotifier {
  final AbstractResetPasswordRepository resetPasswordRepository;

  ResetPasswordFormNotifier(this.resetPasswordRepository);

  // Controllers for form fields
  final TextEditingController newpasswordController = TextEditingController();
  final TextEditingController confirmpasswordController =
      TextEditingController();

  bool _newobscurePassword = true;
  bool _obscureConfirmPassword = true;
  bool _rememberPassword = false;

  // Loader state
  bool _isLoading = false;

  bool get isLoading => _isLoading;

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  // Error messages
  String? newPasswordError;
  String? confirmPasswordError;

  bool get newobscurePassword => _newobscurePassword;

  bool get obscureConfirmPassword => _obscureConfirmPassword;

  bool get rememberPassword => _rememberPassword;

  void togglePasswordVisibility() {
    _newobscurePassword = !_newobscurePassword;
    notifyListeners();
  }

  void toggleConfirmPasswordVisibility() {
    _obscureConfirmPassword = !_obscureConfirmPassword;
    notifyListeners();
  }

  void toggleRememberPassword(bool? value) {
    _rememberPassword = value ?? false;
    notifyListeners();
  }

  bool validatePassword() {
    final value = newpasswordController.text;
    if (value.isEmpty || !AppValidations.passwordRegex.hasMatch(value)) {
      newPasswordError = AppValidations.passwordInvalid;
    } else {
      newPasswordError = null;
    }
    notifyListeners();
    return newPasswordError == null;
  }



  bool validateConfirmPassword() {
    final value = confirmpasswordController.text;
    confirmPasswordError =
        (value.isEmpty || value != newpasswordController.text)
            ? AppValidations.passwordMismatch
            : null;
    notifyListeners();
    return confirmPasswordError == null;
  }

  bool validateAll() {
    return validatePassword() && validateConfirmPassword();
  }

  void clearAllErrorMessage() {
    newPasswordError = null;
    confirmPasswordError = null;
    notifyListeners();
  }

  Future<void> resetPasswordUser(
      BuildContext context, String resetPasswordkey) async {
    clearAllErrorMessage();

    if (!validateAll()) return;

    _setLoading(true);

    final result = await resetPasswordRepository.resetPassword(
        newpasswordController.text.trim(),
        confirmpasswordController.text.trim(),
        resetPasswordkey);

    result.fold(
      (failure) {
        if (failure.errorMessage is Map) {
          final errorMap = failure.errorMessage as Map;
          newPasswordError = errorMap["email"]?.toString();
        } else if (failure.errorMessage is String) {
          final msg = failure.errorMessage.toString().toLowerCase();
          // If API sends a string error, decide where to show
          confirmPasswordError = msg;
        }
        notifyListeners();
      },
      (response) {
        if (response.status?.contains("error") ?? false) {
          context.router.replace(ResetPasswordRoute());
        } else {
          context.router.replaceAll([SignInRoute()]);
        }

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(response.message ?? "Password Reset")),
        );

      },
    );

    _setLoading(false);
  }
}
