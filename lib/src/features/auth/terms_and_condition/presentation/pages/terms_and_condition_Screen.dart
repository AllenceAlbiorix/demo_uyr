import 'package:auto_route/auto_route.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:provider/provider.dart';
import 'package:uyr_doctor/src/core/route/router.gr.dart';
import 'package:uyr_doctor/src/core/style/app_colors.dart';
import 'package:uyr_doctor/src/features/auth/terms_and_condition/presentation/notifier/terms_and_condition_notifier.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/domain/models/response_models/about_us_response.dart';

// Note: SplashNotifier is no longer needed here if data is passed directly
// import 'package:uyr_doctor/src/features/splash/notifier/splash_notifier.dart';

@RoutePage()
class TermsConditionsScreen extends StatefulWidget {
  final TermsConditionData termsConditionData;

  const TermsConditionsScreen({super.key, required this.termsConditionData});

  @override
  State<TermsConditionsScreen> createState() => _TermsConditionsScreenState();
}

class _TermsConditionsScreenState extends State<TermsConditionsScreen> {
  final ScrollController _scrollController = ScrollController();
  bool _hasScrolledToBottom = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels ==
        _scrollController.position.maxScrollExtent) {
      setState(() {
        _hasScrolledToBottom = true;
      });
    }
  }

  void _onAgreePressed(BuildContext context) {
    context.router.push(SignInRoute());
  }

  @override
  Widget build(BuildContext context) {
    final termsNotifier = context.watch<TermsAndConditionNotifier>();
    // Removed splashnotifier as data is now passed directly
    // final splashnotifier = context.watch<SplashNotifier>();

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            /// Logo
            Padding(
              padding: const EdgeInsets.only(top: 60.0),
              child: Image.asset(
                "assets/images/uyr_logo.png",
                height: 200,
                fit: BoxFit.contain,
              ),
            ),

            /// Terms & Conditions content
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: widget.termsConditionData.description != null
                    ? SingleChildScrollView(
                        controller: _scrollController,
                        child: Html(
                          data: widget.termsConditionData.description,
                          style: {
                            "body": Style(
                              fontSize: FontSize(16.0),
                              color: Colors.black87,
                            ),
                          },
                        ),
                      )
                    : const Center(
                        child: Text('Terms and Conditions not available.'),
                      ),
              ),
            ),

            /// Checkbox + Button Section
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Checkbox(
                        value: termsNotifier.isChecked,
                        onChanged: _hasScrolledToBottom
                            ? (value) =>
                                termsNotifier.toggleCheckbox(value ?? false)
                            : null, // Checkbox only enabled if scrolled to bottom
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: RichText(
                          text: TextSpan(
                            text: 'I accept the ',
                            style: Theme.of(context)
                                .textTheme
                                .bodyLarge
                                ?.copyWith(color: Colors.black87),
                            children: [
                              TextSpan(
                                text: 'Terms and Conditions',
                                style: TextStyle(
                                  color: AppColors.primaryLightColor,
                                  // Always primary color as it's directly shown
                                  decoration: TextDecoration.underline,
                                  fontWeight: FontWeight.w600,
                                ),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () {
                                    // No action needed on tap, as content is already displayed
                                  },
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  /// Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: termsNotifier.isChecked && _hasScrolledToBottom
                          ? () => _onAgreePressed(context)
                          : null,
                      child: const Text("Agree & Continue"),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}