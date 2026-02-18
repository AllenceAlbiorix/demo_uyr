import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uyr_doctor/src/core/route/router.gr.dart';
import 'package:uyr_doctor/src/features/auth/forgot_password/presentation/notifier/forgot_password_notifier.dart';
import 'package:uyr_doctor/src/features/auth/otp_verification/domain/models/verify_otp_response_model.dart';
import 'package:uyr_doctor/src/features/auth/otp_verification/domain/repositories/abstract_verify_otp_repository.dart';
class OtpVerification extends ChangeNotifier {
  final AbstractVerifyOtpRepository verifyOtpRepository;

  String _otp = "";
  Timer? _timer;
  int _secondsRemaining = 600; // 10 minutes
  bool _isResendEnabled = false;
  bool _isLoading = false;
  String? _email;
  String? _resendResetPasswordKey;

  String get email => _email ?? "";
  String get resendResetPasswordKey => _resendResetPasswordKey ?? "";

  bool _isFromForgotPassword = false;
  VerifyOtpResponseModel? _otpResponse;

  // Getters
  int get secondsRemaining => _secondsRemaining;
  bool get isResendEnabled => _isResendEnabled;
  bool get isLoading => _isLoading;
  String get otp => _otp;
  bool get isFromForgotPassword => _isFromForgotPassword;

  /// Enable button only when OTP has required length (e.g. 4 digits)
  bool get isVerifyEnabled => _otp.length == 4;

  /// Format timer as MM:SS
  String get formattedTime {
    final minutes = (_secondsRemaining ~/ 60).toString().padLeft(2, '0');
    final seconds = (_secondsRemaining % 60).toString().padLeft(2, '0');
    return "$minutes:$seconds";
  }

  OtpVerification(this.verifyOtpRepository) {
    startTimer();
  }

  void init(String? email, bool isFromForgotPassword) {
    _email = email;
    _isFromForgotPassword = isFromForgotPassword;
    startTimer();
  }

  /// Restart countdown timer (10 minutes)
  void startTimer() {
    _secondsRemaining = 600; // 10 minutes
    _isResendEnabled = false;
    notifyListeners();

    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsRemaining > 0) {
        _secondsRemaining--;
      } else {
        _isResendEnabled = true;
        timer.cancel();
      }
      notifyListeners();
    });
  }

  Future<void> resendOtp(BuildContext context) async {
    _isFromForgotPassword = false;
    final forgotPasswordNotifier = context.read<ForgotPasswordNotifier>();

    if (_email == null || _email!.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Email is required to resend OTP")),
      );
      return;
    }

    final result = await forgotPasswordNotifier.sendOtpRepository.sendOtp(_email!);
    result.fold((failure) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(failure.errorMessage)),
      );
    }, (response) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(response.message ?? "OTP resent successfully")),
      );
      _resendResetPasswordKey = response.resetPasswordKey;
      startTimer();
    });
  }

  /// Update OTP entered by user
  void updateOtp(String value) {
    _otp = value;
    notifyListeners(); // update UI (button enabled state)
  }

  /// Show loading state
  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  /// Call Verify OTP API
  Future<void> verifyOtp(BuildContext context, String resetPasswordKey) async {
    if (_otp.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter OTP")),
      );
      return;
    }

    _setLoading(true);

    final result = await verifyOtpRepository.verifyOtp(
      isFromForgotPassword ? resetPasswordKey : _resendResetPasswordKey ?? "",
      _otp,
    );

    result.fold((failure) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(failure.errorMessage)),
      );
    }, (response) {
      _otpResponse = response;
      notifyListeners();

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(response.message ?? "OTP Verified")),
      );

      if (response.status?.contains("error") ?? false) {
        context.router.replace(OtpVerificationRoute());
      } else {
        context.router.push(
          ResetPasswordRoute(
            resetPasswordkey: isFromForgotPassword
                ? resetPasswordKey
                : _resendResetPasswordKey ?? "",
          ),
        );
      }
    });

    _setLoading(false);
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
