import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:uyr_doctor/main.dart';
import 'package:uyr_doctor/src/core/helper/AppValidations.dart';
import 'package:uyr_doctor/src/core/route/router.gr.dart';
import 'package:uyr_doctor/src/core/style/app_colors.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/domain/models/request_models/change_password_request_model.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/domain/repositories/abstract_profile_repository.dart';
import 'package:uyr_doctor/src/shared/object_box_service.dart';

class ChangePasswordNotifier extends ChangeNotifier {
  final AbstractProfileRepository repository;

  ChangePasswordNotifier(this.repository);

  final TextEditingController oldPasswordController = TextEditingController();
  final TextEditingController newPasswordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  bool _obscureOldPassword = true;
  bool _newobscurePassword = true;
  bool _obscureConfirmPassword = true;

  String? passwordError;
  String? confirmPasswordError;
  String? oldPasswordError;
  String? generalErrorMessage;
  bool isSubmitting = false;

  // Getters
  bool get newobscurePassword => _newobscurePassword;
  bool get oldobscurePassword => _obscureOldPassword;
  bool get obscureConfirmPassword => _obscureConfirmPassword;

  // Toggle
  void togglePasswordVisibility() {
    _newobscurePassword = !_newobscurePassword;
    notifyListeners();
  }

  void toggleConfirmPasswordVisibility() {
    _obscureConfirmPassword = !_obscureConfirmPassword;
    notifyListeners();
  }

  void toggleOldPasswordVisibility() {
    _obscureOldPassword = !_obscureOldPassword;
    notifyListeners();
  }

  // Validation
  bool validateOldPassword() {
    final value = oldPasswordController.text;
    if (value.isEmpty) {
      oldPasswordError = AppValidations.passwordEmpty;
    } else {
      oldPasswordError = null;
    }
    notifyListeners();
    return oldPasswordError == null;
  }

  bool validatePassword() {
    final value = newPasswordController.text;
    if (value.isEmpty || !AppValidations.passwordRegex.hasMatch(value)) {
      passwordError = AppValidations.passwordInvalid;
    } else {
      passwordError = null;
    }
    notifyListeners();
    return passwordError == null;
  }

  bool validateConfirmPassword() {
    final value = confirmPasswordController.text;
    confirmPasswordError =
        (value.isEmpty || value != newPasswordController.text)
            ? AppValidations.passwordMismatch
            : null;
    notifyListeners();
    return confirmPasswordError == null;
  }

  bool validateAll() {
    return validateOldPassword() &&
        validatePassword() &&
        validateConfirmPassword();
  }

  void clearAllFields() {
    oldPasswordController.clear();
    newPasswordController.clear();
    confirmPasswordController.clear();
    notifyListeners();
  }

  void clearAllErrorMessage() {
    oldPasswordError = null;
    passwordError = null;
    confirmPasswordError = null;
    generalErrorMessage = null;
    notifyListeners();
  }

  // 🔐 API Call
  Future<void> submitChangePassword(BuildContext context) async {
    if (!validateAll()) return;

    final userId = int.tryParse(sl<ObjectBoxService>().getUser()?.userId ?? '') ?? 0;

    isSubmitting = true;
    notifyListeners();

    // 🌀 Show full-screen loader
    showDialog(
      context: context,
      barrierDismissible: false,
      barrierColor: Colors.black.withOpacity(0.3),
      builder: (_) {
        return const Center(
          child: CircularProgressIndicator(color: AppColors.primaryLightColor),
        );
      },
    );

    final request = ChangePasswordRequestModel(
      oldPassword: oldPasswordController.text.trim(),
      password: newPasswordController.text.trim(),
      passwordConfirmation: confirmPasswordController.text.trim(),
    );

    final result = await repository.changePassword(request, userId);

    Navigator.pop(context);

    isSubmitting = false;
    notifyListeners();

    result.fold(
      (failure) {
        generalErrorMessage = failure.errorMessage;
        notifyListeners();
      },
            (response) {
      if (response.status?.contains("error") ?? false) {
        context.router.replace(ChangePassswordRoute());
      } else {
        /*       final errors = response.errors?.errors;

                if (errors != null) {
                  final errorMessages = [
                    ...(errors.oldPassword ?? []),
                    ...(errors.password ?? []),
                    ...(errors.passwordConfirmation ?? []),
                  ];

                  if (errorMessages.isNotEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(errorMessages.join("\n"))),
                    );
                    return;
                  }
                }*/
        Navigator.pop(context);
      }
      /* generalErrorMessage = null;*/
      clearAllFields();
              notifyListeners();

              ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text(response.message ?? "Password changed successfully")),
      );
    });
  }
}
