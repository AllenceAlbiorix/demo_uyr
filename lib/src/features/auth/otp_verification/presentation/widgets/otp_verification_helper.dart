import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uyr_doctor/src/core/helper/extension.dart';
import 'package:uyr_doctor/src/features/auth/otp_verification/presentation/notifier/otp_verification_notifier.dart';

class OtpVerificationHelper {
  final text = LocalizationExtension.getLocalizedText();

  Widget buildHeader(BuildContext context) {
    return Column(
      children: [
        Center(
          child: Text(
            text.verify_otp,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: Theme.of(context).colorScheme.onPrimary,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        12.toVSB,
        Center(
          child: Text(
            text.otp_subtitle,
            style: Theme.of(context)
                .textTheme
                .titleSmall
                ?.copyWith(fontWeight: FontWeight.normal),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }

  Widget buildFooter(BuildContext context) {
    return Consumer<OtpVerification>(
      builder: (context, otpNotifier, _) {
        return SizedBox(
          width: double.infinity,
          child: Center(
            child: RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: "Didn't receive the email? ",
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                  TextSpan(
                    text: otpNotifier.isResendEnabled
                        ? "Resend"
                        : "Resend (${otpNotifier.formattedTime})",
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: otpNotifier.isResendEnabled
                          ? Theme.of(context).colorScheme.primary
                          : Colors.red,
                      fontWeight: FontWeight.normal,
                    ),
                    recognizer: TapGestureRecognizer()
                      ..onTap = otpNotifier.isResendEnabled
                          ? () => otpNotifier.resendOtp(context)
                          : null,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
