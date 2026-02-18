// src/features/auth/signin/presentation/widgets/SignInHelper.dart
import 'package:auto_route/auto_route.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:dotted_line/dotted_line.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:uyr_doctor/src/core/helper/extension.dart';
import 'package:uyr_doctor/src/core/helper/helper.dart';
import 'package:uyr_doctor/src/core/route/router.gr.dart';
import 'package:uyr_doctor/src/core/style/app_colors.dart';
import 'package:uyr_doctor/src/core/translations/l10n.dart';
import 'package:uyr_doctor/src/core/utils/constant/app_constants.dart';
import 'package:uyr_doctor/src/features/auth/signin/presentation/notifier/signin_form_notifier.dart';

class SignInHelper {
  Widget buildHeader(BuildContext context) {
    return Column(
      children: [
        Center(
          child: Text(
            S.of(context).SignIn,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: Theme.of(context).colorScheme.onPrimary,
                  fontWeight: FontWeight.bold,
                ),
          ),
        ),
        12.toVSB,
        Center(
          child: Text(
            S.of(context).sign_in_subtitle,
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

  // Build the form widget
  Widget buildForm(SignInFormNotifier formNotifier, BuildContext context) {
    return Form(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Email Label
          Text(
            S.of(context).email_lbl,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
          const SizedBox(height: 6),
          // Email Input
          TextFormField(
            controller: formNotifier.emailController,
            textInputAction: TextInputAction.next,
            maxLength: 30,
            decoration: InputDecoration(
              hintText: S.of(context).email_lbl, // Placeholder
              errorText: formNotifier.emailError,
              counterText: '',
            ),
            onChanged: (_) => formNotifier.validateEmail(),
            keyboardType: TextInputType.emailAddress,
          ),
          12.toVSB,

          // Password Label
          Text(
            S.of(context).password_lbl,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
          6.toVSB,
          // Password Input
          TextFormField(
            controller: formNotifier.passwordController,
            obscureText: formNotifier.obscurePassword,
            maxLength: 25,
            textInputAction: TextInputAction.done,
            decoration: InputDecoration(
              hintText: S.of(context).password_lbl, // Placeholder
              errorText: formNotifier.passwordError,
              counterText: '',
              suffixIcon: IconButton(
                icon: Icon(
                  color: AppColors.inputTextColor,
                  formNotifier.obscurePassword
                      ? Icons.visibility_off
                      : Icons.visibility,
                ),
                onPressed: formNotifier.togglePasswordVisibility,
              ),
            ),
            keyboardType: TextInputType.text,
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Remember Me checkbox
              Row(
                children: [
                  Checkbox(
                    value: formNotifier.rememberPassword,
                    onChanged: formNotifier.toggleRememberPassword,
                  ),
                  Text(
                    'Remember Me',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
              // Forgot Password button
              TextButton(
                onPressed: () => context.router.push(ForgotPasswordRoute()),
                child: Text(
                  S.of(context).forgot_password,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Theme.of(context).colorScheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                ),
              ),
            ],
          ),

          24.toVSB,

          // Sign In Button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: formNotifier.isLoading
                  ? null
                  : () async {
                      // Call signInUser() from notifier
                      final success = await formNotifier.signInUser();

                      // Navigation or error handling in UI
                if (success && context.mounted) {
                  context.router.replaceAll([DashboardRoute()]);
                } else {
                  final errorMsg = formNotifier.emailError ??
                      formNotifier.passwordError ??
                      "Sign in failed";
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(errorMsg)),
                  );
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
                  : Text(S.of(context).SignIn),
            ),
          )
        ],
      ),
    );
  }

  // The `onSocialIconLongPress` callback is now required here
  Widget buildFooter(BuildContext context,
      void Function(BuildContext, String) onSocialIconLongPress) {
    return Column(
      children: [
        // Divider with centered text
        Row(
          children: [
            const Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 4),
                child: DottedLine(
                  dashLength: 3,
                  dashGapLength: 2,
                  lineThickness: 1,
                  dashColor: AppColors.inputBorderColor,
                ),
              ),
            ),
            Text(
              S.of(context).continue_with,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 4),
                child: DottedLine(
                  dashLength: 3,
                  dashGapLength: 2,
                  lineThickness: 1,
                  dashColor: AppColors.inputBorderColor,
                ),
              ),
            )
          ],
        ),
        16.toVSB,

        // Social icons
      /*  Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildSocialIcon(
                context, Helper.getSvgPath(google_icon), onSocialIconLongPress),
            const SizedBox(width: 20),
            _buildSocialIcon(
                context, Helper.getSvgPath(apple_icon), onSocialIconLongPress),
            const SizedBox(width: 20),
            _buildSocialIcon(context, Helper.getSvgPath(facebook_icon),
                onSocialIconLongPress),
          ],
        ),*/
        16.toVSB,
        bannerItems.isNotEmpty
            ? CarouselSlider(
                options: CarouselOptions(
                  autoPlay: true,
                  enlargeCenterPage: true,
                  viewportFraction: 1.0,
                ),
                items: bannerItems
                    .map((itemData) => buildBannerItems(context, itemData))
                    .toList(),
              )
            : Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 80),
                  child: Text(
                    S.of(context).no_activities,
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ),
        24.toVSB,

        // Sign Up text
        GestureDetector(
          onTap: () {
            context.router.push(SignUpRoute());
          },
          child: RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: S.of(context).dont_have_account,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                ),
                TextSpan(
                  text: S.of(context).SignUp,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Theme.of(context).colorScheme.primary,
                        fontWeight: FontWeight.w400,
                      ),
                ),
                TextSpan(
                  text: S.of(context).here,
                  style: TextStyle(
                      color:
                          Theme.of(context).colorScheme.onSurface), // optional
                ),
              ],
            ),
          ),
        ),
        24.toVSB,
      ],
    );
  }

  // Modified to accept a long press callback
  Widget _buildSocialIcon(BuildContext context, String assetPath,
      void Function(BuildContext, String) onLongPressCallback) {
    return GestureDetector(
      onLongPress: () => onLongPressCallback(context, assetPath),
      // Pass assetPath to callback
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: SvgPicture.asset(
          assetPath,
          height: 36,
          width: 36,
        ),
      ),
    );
  }

  Widget buildBannerItems(BuildContext context, String itemData) {
    return Container(
      width: MediaQuery.of(context).size.width,
      margin: const EdgeInsets.symmetric(vertical: 10.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16), // circular border
        border: Border.all(
          color: Colors.grey.shade300,
          width: 1.0,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: Image.asset(
        itemData,
        fit: BoxFit.cover,
      ),
    );
  }
}