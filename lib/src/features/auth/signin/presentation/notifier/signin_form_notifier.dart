import 'package:flutter/material.dart';
import 'package:uyr_doctor/main.dart';
import 'package:uyr_doctor/src/core/config/environment_config.dart';
import 'package:uyr_doctor/src/core/helper/AppValidations.dart';
import 'package:uyr_doctor/src/features/auth/signin/domain/models/signIn_request_model.dart';
import 'package:uyr_doctor/src/features/auth/signin/domain/repositories/abstract_signin_repository.dart';
import 'package:uyr_doctor/src/shared/object_box_service.dart';

class SignInFormNotifier extends ChangeNotifier {
  final AbstractSigninRepository signinRepository;

  SignInFormNotifier(this.signinRepository) {
    _loadStoredCredentials();
  }

  // Controllers for form fields
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  void _loadStoredCredentials() {
    final storedCreds = sl<ObjectBoxService>().getStoredCredentials();
    if (storedCreds != null) {
      debugPrint('📱 Loading stored credentials for: ${storedCreds.email}');
      emailController.text = storedCreds.email;
      passwordController.text =
          storedCreds.password; // Already decrypted by ObjectBoxService
      _rememberPassword = true;
      notifyListeners();
      debugPrint('✅ Credentials loaded successfully');
    } else {
      debugPrint('❌ No stored credentials found');
    }
  }

  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  bool _rememberPassword = true; // Default to true

  // Loader state
  bool _isLoading = false;

  bool get isLoading => _isLoading;

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  // Error messages
  String? emailError;
  String? passwordError;

  bool get obscurePassword => _obscurePassword;

  bool get obscureConfirmPassword => _obscureConfirmPassword;

  bool get rememberPassword => _rememberPassword;

  void togglePasswordVisibility() {
    _obscurePassword = !_obscurePassword;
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

  bool validateEmail() {
    final value = emailController.text.trim();
    if (value.isEmpty) {
      emailError = AppValidations.emailRequired;
    } else if (!AppValidations.emailRegex.hasMatch(value)) {
      emailError = AppValidations.emailRequired;
    } else {
      emailError = null;
    }
    notifyListeners();
    return emailError == null;
  }

  bool validatePassword() {
    final value = passwordController.text;
    if (value.isEmpty) {
      passwordError = AppValidations.passwordInvalid;
    } else if (!AppValidations.passwordRegex.hasMatch(value)) {
      passwordError = AppValidations.passwordInvalid;
    } else {
      passwordError = null;
    }
    notifyListeners();
    return passwordError == null;
  }

  bool validateAll() {
    if (!validateEmail()) return false;
    if (!validatePassword()) return false;
    return true;
  }

  void clearAllErrorMessage() {
    emailError = null;
    passwordError = null;
    notifyListeners();
  }

  Future<bool> signInUser() async {
    clearAllErrorMessage();

    if (!validateAll()) return false;

    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    final request = SignInRequest(
      email: email,
      password: password,
    );

    _setLoading(true);

    bool isSuccess = false;

    final result = await signinRepository.signIn(request);

    result.fold(
      (failure) {
        if (failure.errorMessage is Map) {
          final errorMap = failure.errorMessage as Map;
          emailError = errorMap["email"]?.toString();
          passwordError = errorMap["password"]?.toString();
        } else if (failure.errorMessage is String) {
          passwordError = failure.errorMessage.toString();
        }
        notifyListeners();
      },
      (response) {
        final token = response.user?.token;
        if (token != null && token.isNotEmpty) {
          sl<ObjectBoxService>().saveToken(token);
        }
        try {
          final currentBaseUrl = EnvironmentConfig.baseUrl;
          sl<ObjectBoxService>().saveEnvUrl(currentBaseUrl);
          debugPrint("✅ Saved current base URL to ObjectBox: $currentBaseUrl");

          // Save or clear credentials based on remember me checkbox
          if (_rememberPassword) {
            sl<ObjectBoxService>().saveCredentials(
              emailController.text.trim(),
              passwordController.text.trim(),
            );
          } else {
            sl<ObjectBoxService>().clearStoredCredentials();
          }
        } catch (e) {
          debugPrint("⚠️ Failed to save data to ObjectBox: $e");
        }
        isSuccess = true;
      },
    );

    _setLoading(false);
    return isSuccess;
  }
}
