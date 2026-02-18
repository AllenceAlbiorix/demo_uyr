import 'package:flutter/material.dart';
import 'package:uyr_doctor/src/core/helper/extension.dart';
import 'package:uyr_doctor/src/core/style/app_colors.dart';
import 'package:uyr_doctor/src/core/translations/l10n.dart';
import 'package:uyr_doctor/src/features/auth/reset_password/presentation/notifier/reset_password_form_notifier.dart';

class ResetPasswordHelper {
  final text = LocalizationExtension.getLocalizedText();
  Widget buildHeader(BuildContext context) {
    return Column(
      children: [
        Center(
          child: Text(
            S.of(context).reset_password, // Changed from SignIn
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: Theme.of(context).colorScheme.onPrimary,
                  fontWeight: FontWeight.bold,
                ),
          ),
        ),
        12.toVSB,
        /*Center(
          child: Text(
            S.of(context).reset_password_subtitle, // TODO: Add this to S.of(context)
            style: Theme.of(context)
                .textTheme
                .titleSmall
                ?.copyWith(fontWeight: FontWeight.normal),
            textAlign: TextAlign.center,
          ),
        )*/
      ],
    );
  }

  // Build the form widget
  Widget buildForm(ResetPasswordFormNotifier formNotifier, BuildContext context, String? resetPasswordkey) {
    return Form(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Email Label
          Text(
            text.new_password,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          6.toVSB,
          TextFormField(
            controller: formNotifier.newpasswordController,
            obscureText: formNotifier.newobscurePassword,
            maxLength: 25,
            textInputAction: TextInputAction.next,
            decoration: InputDecoration(
              hintText: text.new_password,
              errorText: formNotifier.newPasswordError,
              counterText: '',
              suffixIcon: IconButton(
                icon: Icon(
                  color: AppColors.inputTextColor,
                  formNotifier.newobscurePassword
                      ? Icons.visibility_off
                      : Icons.visibility,
                ),
                onPressed: formNotifier.togglePasswordVisibility,
              ),
            ),
            onChanged: (_) => formNotifier.validatePassword(),
            keyboardType: TextInputType.text,
          ),
          12.toVSB,
          Text(
            text.confirm_password_lbl,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          6.toVSB,
          TextFormField(
            textInputAction: TextInputAction.done,
            maxLength: 25,
            controller: formNotifier.confirmpasswordController,
            obscureText: formNotifier.obscureConfirmPassword,
            decoration: InputDecoration(
              hintText: text.confirm_password_lbl,
              errorText: formNotifier.confirmPasswordError,
              counterText: '',
              suffixIcon: IconButton(
                icon: Icon(
                  color: AppColors.inputTextColor,
                  formNotifier.obscureConfirmPassword
                      ? Icons.visibility_off
                      : Icons.visibility,
                ),
                onPressed: formNotifier.toggleConfirmPasswordVisibility,
              ),
            ),
            onChanged: (_) => formNotifier.validateConfirmPassword(),
            keyboardType: TextInputType.text,
          ),

          24.toVSB,

          // Reset Password Button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: formNotifier.isLoading
                  ? null // disable while loading
                  : () {
                if (formNotifier.validateAll()) {
                  formNotifier.resetPasswordUser(context,resetPasswordkey??""); // Changed from signInUser
                }
              },
              child: formNotifier.isLoading
                  ? const SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white,
                ),
              )
                  : Text(S.of(context).reset_password), // Changed from SignIn
            ),
          ),

        ],
      ),
    );
  }

}
