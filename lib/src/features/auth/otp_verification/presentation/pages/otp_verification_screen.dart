import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uyr_doctor/src/core/helper/extension.dart';
import 'package:uyr_doctor/src/core/network/web_service.dart';
import 'package:uyr_doctor/src/core/style/app_colors.dart';
import 'package:uyr_doctor/src/core/translations/l10n.dart';
import 'package:uyr_doctor/src/features/auth/forgot_password/data/data_sources/remote/send_otp_impl_api.dart';
import 'package:uyr_doctor/src/features/auth/forgot_password/data/repositories/send_otp_repo_impl.dart';
import 'package:uyr_doctor/src/features/auth/otp_verification/data/data_sources/remote/verify_otp_impl_api.dart';
import 'package:uyr_doctor/src/features/auth/otp_verification/data/repositories/verify_otp_repo_impl.dart';
import 'package:uyr_doctor/src/features/auth/otp_verification/domain/repositories/abstract_verify_otp_repository.dart';
import 'package:uyr_doctor/src/features/auth/otp_verification/presentation/notifier/otp_verification_notifier.dart';
import 'package:uyr_doctor/src/features/auth/otp_verification/presentation/widgets/otp_input.dart';
import 'package:uyr_doctor/src/features/auth/otp_verification/presentation/widgets/otp_verification_helper.dart';

import '../../../forgot_password/domain/repositories/abstract_send_otp_repository.dart';
import '../../../forgot_password/presentation/notifier/forgot_password_notifier.dart';

@RoutePage()
class OtpVerificationScreen extends StatelessWidget {
  final String? resetPasswordkey;
  final String ? email;
  final bool isFromForgotPassword;

  OtpVerificationScreen({super.key, this.resetPasswordkey,this.email, this.isFromForgotPassword = false,});

  final OtpVerificationHelper verificationHelper = OtpVerificationHelper();

  @override
  Widget build(BuildContext context) {
    final double screenHeight = context.mSize.height;
    final double screenWidth = context.mSize.width;

    return ChangeNotifierProvider(
      // ✅ pass the repo with API implementation
      create: (_) => OtpVerification(
        Provider.of<AbstractVerifyOtpRepository>(context, listen: false),
      ),
      child: MultiProvider(
        providers: [
          Provider<VerifyOtpImplApi>(
            create: (context) => VerifyOtpImplApi(context.read<ApiService>()),
          ),
          Provider<AbstractVerifyOtpRepository>(
            create: (context) =>
                VerifyOtpRepoImpl(context.read<VerifyOtpImplApi>()),
          ),
          Provider<SendOtpImplApi>(
            create: (context) => SendOtpImplApi(context.read<ApiService>()),
          ),
          Provider<AbstractSendOtpRepository>(
            create: (context) => SendOtpRepoImpl(context.read<SendOtpImplApi>()),
          ),
          ChangeNotifierProvider<ForgotPasswordNotifier>(
              create: (context) => ForgotPasswordNotifier(
                    context
                        .read<AbstractSendOtpRepository>(), // <-- inject repo
                  )),
          ChangeNotifierProvider<OtpVerification>(
              create: (context) => OtpVerification(
                    context.read<AbstractVerifyOtpRepository>(),
                  )..init(email,isFromForgotPassword)),
        ],
        child: SafeArea(
          child: Scaffold(
            appBar: AppBar(
              leading: IconButton(
                icon: const Icon(Icons.arrow_back, color: AppColors.black),
                onPressed: () => context.router.pop(),
              ),
              elevation: 0,
              backgroundColor: Colors.transparent,
            ),
            body: SingleChildScrollView(
              child: Container(
                alignment: Alignment.center,
                padding: const EdgeInsets.all(20),
                margin: const EdgeInsets.only(top: 20),
                decoration: const BoxDecoration(
                  color: Colors.white,
                ),
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.04),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(height: screenHeight * 0.1),
                      verificationHelper.buildHeader(context),
                      SizedBox(height: screenHeight * 0.03),
                      const OtpInput(),
                      SizedBox(height: screenHeight * 0.03),
                      verificationHelper.buildFooter(context),
                      SizedBox(height: screenHeight * 0.1),

                      /// ✅ Updated button
                      SizedBox(
                        width: double.infinity,
                        child: Consumer<OtpVerification>(
                          builder: (context, otpNotifier, _) {
                            return ElevatedButton(
                              onPressed: otpNotifier.isVerifyEnabled &&
                                      !otpNotifier.isLoading
                                  ? () async {
                                      await otpNotifier.verifyOtp(
                                        context,
                                        resetPasswordkey ?? "",
                                      );
                                    }
                                  : null,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: otpNotifier.isVerifyEnabled &&
                                        !otpNotifier.isLoading
                                    ? Theme.of(context).colorScheme.primary
                                    : Colors.grey,
                              ),
                              child: otpNotifier.isLoading
                                  ? const SizedBox(
                                      width: 20,
                                      height: 20,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        color: Colors.white,
                                      ),
                                    )
                                  : Text(S.of(context).verify),
                            );
                          },
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
