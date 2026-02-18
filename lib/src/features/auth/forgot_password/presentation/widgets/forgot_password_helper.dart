import 'package:flutter/material.dart';
import 'package:uyr_doctor/src/core/helper/extension.dart';
import 'package:uyr_doctor/src/core/translations/l10n.dart';
import 'package:uyr_doctor/src/features/auth/forgot_password/presentation/notifier/forgot_password_notifier.dart';

class ForgotPasswordHelper {
  // Build the header widget
  static Widget buildHeader(BuildContext context) {
    return Column(
      children: [
        Center(
          child: Text(
            S.of(context).forgot_pass,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: Theme.of(context).colorScheme.onPrimary,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        12.toVSB,
        Center(
          child: Text(
            S.of(context).forgot_pass_subtitle,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.normal),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }

  // Build the form widget
  static Widget buildForm(
      ForgotPasswordNotifier formNotifier, BuildContext context) {
    return Form(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          36.toVSB,
          Text(
            S.of(context).email_lbl,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          6.toVSB,
          TextFormField(
            controller: formNotifier.forgotPasswordController,
            textInputAction: TextInputAction.done,
            maxLength: 30,
            decoration: InputDecoration(
                hintText: S.of(context).email_lbl,
                errorText: formNotifier.forgotPasswordError,
                counterText: ''),
            onChanged: (_) => formNotifier.validateForgotPassword(),
            keyboardType: TextInputType.emailAddress,
          ),
          150.toVSB,
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: formNotifier.isLoading
                  ? null // disable while loading
                  : () {
                FocusScope.of(context).unfocus();
                if (formNotifier.validateAll()) {
                  formNotifier.forgotPassword(context);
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
                  : Text(S.of(context).reset_password),
            ),
          ),
         /* SizedBox(
            width: double.infinity,
            child: formNotifier.isLoading
                ? const Center(child: CircularProgressIndicator())
                : ElevatedButton(
                    onPressed: () {
                if (formNotifier.validateAll()) {
                        formNotifier.forgotPassword(context);
                      }
              },
              child: Text(S.of(context).reset_password),
            ),
          ),*/
        ],
      ),
    );
  }
}