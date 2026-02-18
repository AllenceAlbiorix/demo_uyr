import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:uyr_doctor/main.dart'; // 👈 for `sl`
import 'package:uyr_doctor/src/core/helper/extension.dart';
import 'package:uyr_doctor/src/features/auth/signup/domain/reposirories/abstract_signup_repository.dart';
import 'package:uyr_doctor/src/features/auth/signup/presentation/notifier/signup_form_notifier.dart';
import 'package:uyr_doctor/src/features/auth/signup/presentation/widgets/SignUpHelper.dart';

@RoutePage()
class SignUpScreen extends StatelessWidget {
  SignUpScreen({super.key});

  final SignUpHelper signup = SignUpHelper();

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: ChangeNotifierProvider<SignUpFormNotifier>(
        create: (_) => SignUpFormNotifier(sl<AbstractSignUpRepository>()),
        child: Scaffold(
          body: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Center(
              child: SingleChildScrollView(
                child: Consumer<SignUpFormNotifier>(
                  builder: (context, formNotifier, child) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        /*  Center(
                          child: Container(
                            child: Padding(
                              padding: EdgeInsets.only(left: 100,right: 100,top: 16,bottom: 16),
                              child: Image.asset(
                                Helper.getImagePath(logo),
                                fit: BoxFit.contain, // Optional: keeps aspect ratio
                              ),
                            ),
                          ),
                        ),*/
                        12.toVSB,
                        signup.buildHeader(context),
                        12.toVSB,
                        signup.buildForm(formNotifier, context),
                        12.toVSB,
                        signup.buildFooter(context),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
