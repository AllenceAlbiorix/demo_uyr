import 'package:flutter/material.dart';
import 'package:uyr_doctor/src/core/helper/extension.dart';
import 'package:uyr_doctor/src/core/style/app_colors.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/presentation/notifier/change_password_notifier.dart';

class ChangePasswordHelper {
  static Widget buildForm(ChangePasswordNotifier formNotifier, dynamic text,
      GlobalKey<FormState> formKey, BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            text.old_password,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
          6.toVSB,
          TextFormField(
            controller: formNotifier.oldPasswordController,
            obscureText: formNotifier.oldobscurePassword,
            maxLength: 25,
            textInputAction: TextInputAction.next,
            decoration: InputDecoration(
              hintText: text.old_password,
              errorText: formNotifier.oldPasswordError,
              counterText: '',
              suffixIcon: IconButton(
                icon: Icon(
                  color: AppColors.inputTextColor,
                  formNotifier.oldobscurePassword
                      ? Icons.visibility_off
                      : Icons.visibility,
                ),
                onPressed: formNotifier.toggleOldPasswordVisibility,
              ),
            ),
            onChanged: (_) => formNotifier.validateOldPassword(),
            keyboardType: TextInputType.text,
          ),
          12.toVSB,
          Text(
            text.new_password,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
          6.toVSB,
          TextFormField(
            controller: formNotifier.newPasswordController,
            obscureText: formNotifier.newobscurePassword,
            maxLength: 25,
            textInputAction: TextInputAction.next,
            decoration: InputDecoration(
              hintText: text.new_password,
              errorText: formNotifier.passwordError,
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
            controller: formNotifier.confirmPasswordController,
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
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                if (formNotifier.validateAll()) {
                  formNotifier.submitChangePassword(context);
                }

                /* if (formNotifier.validateAll()) {
                  */ /*  context.router.push(OtpVerificationRoute());*/ /*
                }*/
              },
              child: Text(text.submit),
            ),
          ),
        ],
      ),
    );
  }
}
