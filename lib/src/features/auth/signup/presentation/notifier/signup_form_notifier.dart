import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:phone_form_field/phone_form_field.dart';
import 'package:uyr_doctor/src/core/helper/AppValidations.dart';
import 'package:uyr_doctor/src/core/route/router.gr.dart';
import 'package:uyr_doctor/src/features/auth/signup/domain/models/sign_up_request_model.dart';
import 'package:uyr_doctor/src/features/auth/signup/domain/reposirories/abstract_signup_repository.dart';

enum UserType { user, medicalProfessional }

class SignUpFormNotifier extends ChangeNotifier {
  final AbstractSignUpRepository signupRepository;

  SignUpFormNotifier(this.signupRepository);

  // Controllers for form fields
  final TextEditingController firstnameController = TextEditingController();
  final TextEditingController lastnameController = TextEditingController();

  final TextEditingController emailController = TextEditingController();
   PhoneController phoneController = PhoneController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
  TextEditingController();
  final TextEditingController doctorReferenceCode = TextEditingController();
  String countryCode = '+1';
  String countryIsoCode = 'US';
  String? medicalRole;

  bool _obscurePassword = true;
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
  String? firstNameError;
  String? lastNameError;
  String? phoneError;
  String? emailError;
  String? passwordError;
  String? confirmPasswordError;
  String? refCodeError;

  bool get obscurePassword => _obscurePassword;

  bool get obscureConfirmPassword => _obscureConfirmPassword;

  bool get rememberPassword => _rememberPassword;

  UserType _userType = UserType.user;

  UserType get userType => _userType;

  bool get isMedicalProfessional => _userType == UserType.medicalProfessional;

  bool rememberMe = false;

  void toggleRememberMe(bool? value) {
    rememberMe = value ?? false;
    notifyListeners();
  }

  void setUserType(UserType type) {
    _userType = type;
    notifyListeners();
  }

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

  bool validateFirstName() {
    final value = firstnameController.text.trim();
    firstNameError = value.isEmpty ? AppValidations.firstNameRequired : null;
    notifyListeners();
    return firstNameError == null;
  }

  bool validateLastName() {
    final value = lastnameController.text.trim();
    lastNameError = value.isEmpty ? AppValidations.lastNameRequired : null;
    notifyListeners();
    return lastNameError == null;
  }

  bool validatePhone() {
    final value = phoneController;
    phoneError = !value.value.isValid() ? AppValidations.phoneRequired : null;
    notifyListeners();
    return phoneError == null;
  }

  bool validRefCode() {
    final value = doctorReferenceCode.text.trim();
    refCodeError = value.isEmpty ? AppValidations.refCodeRequired : null;
    notifyListeners();
    return refCodeError == null;
  }

  void setMedicalRole(String? value) {
    medicalRole = value;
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

  bool validateConfirmPassword() {
    final value = confirmPasswordController.text;
    confirmPasswordError = (value.isEmpty || value != passwordController.text)
        ? AppValidations.passwordMismatch
        : null;
    notifyListeners();
    return confirmPasswordError == null;
  }

  bool validateAll() {
    if (!validateFirstName()) return false;
    if (!validateLastName()) return false;
    if (!validateEmail()) return false;
    if (!validatePhone()) return false;
    if (!validatePassword()) return false;
    if (!validateConfirmPassword()) return false;
    if (isMedicalProfessional && !validRefCode()) return false;
    return true;
  }

  void clearAllFields() {
    firstnameController.clear();
    lastnameController.clear();
    phoneController.value = PhoneNumber(isoCode: IsoCode.US , nsn: "");
    emailController.clear();
    passwordController.clear();
    confirmPasswordController.clear();
    doctorReferenceCode.clear();
    notifyListeners();
    // Add other controllers as needed
  }

  void clearAllErrorMessage() {
    firstNameError = "";
    lastNameError = "";
    phoneError = "";
    emailError = "";
    passwordError = "";
    confirmPasswordError = "";
    refCodeError = "";
    notifyListeners();
  }

  Future<void> signUpUser(BuildContext context) async {
    clearAllErrorMessage();

    if (!validateAll()) return;

    final request = SignUpRequestModel(
      firstName: firstnameController.text.trim(),
      lastName: lastnameController.text.trim(),
      userName: emailController.text.trim(),
      email: emailController.text.trim(),
      password: passwordController.text,
      passwordConfirmation: confirmPasswordController.text,
        phoneNumber: phoneController.value.international,
      countryCode: "+${phoneController.value.countryCode}",
      countryIsoCode: phoneController.value.isoCode.name,
      referenceCode:
      isMedicalProfessional ? doctorReferenceCode.text.trim() : '',
      type: 'user',
    );

    _setLoading(true);

    final result = await signupRepository.signUp(request);

    result.fold(
          (failure) {
        if (failure.errorMessage is Map) {
          final errorMap = failure.errorMessage as Map;
          phoneError = errorMap["phone_number"]?.toString();
          emailError = errorMap["email"]?.toString();
          lastNameError = errorMap["last_name"]?.toString();
          firstNameError = errorMap["first_name"]?.toString();
        } else if (failure.errorMessage is String) {
          final msg = failure.errorMessage.toString().toLowerCase();
          if (msg.contains("phone"))
            phoneError = failure.errorMessage;
          else if (msg.contains("email")) emailError = failure.errorMessage;
          else if(msg.contains("last name"))
            lastNameError=failure.errorMessage;
          else if(msg.contains("first name"))
            firstNameError=failure.errorMessage;
        }
        notifyListeners();
      },
          (response) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(response.message ?? "")),
        );
        clearAllFields();
        context.router.replaceAll([SignInRoute()]);
      },
    );

    _setLoading(false);
  }
}
