import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:uyr_doctor/src/core/helper/extension.dart';
import 'package:uyr_doctor/src/core/network/web_service.dart';
import 'package:uyr_doctor/src/core/style/app_colors.dart';
import 'package:uyr_doctor/src/features/auth/reset_password/data/data_sources/remote/reset_password_impl_api.dart';
import 'package:uyr_doctor/src/features/auth/reset_password/data/repositories/reset_password_repo_impl.dart';
import 'package:uyr_doctor/src/features/auth/reset_password/domain/repositories/abstract_reset_password_repository.dart';
import 'package:uyr_doctor/src/features/auth/reset_password/presentation/notifier/reset_password_form_notifier.dart';
import 'package:uyr_doctor/src/features/auth/reset_password/presentation/widgets/ResetPasswordHelper.dart';

@RoutePage()
class ResetPasswordScreen extends StatelessWidget {
  final String? resetPasswordkey;
  ResetPasswordScreen({super.key, this.resetPasswordkey});

  final ResetPasswordHelper resetPassword = ResetPasswordHelper();

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: MultiProvider(
        providers: [
          Provider<ResetPasswordImplApi>(
            create: (context) => ResetPasswordImplApi(context.read<ApiService>()),
          ),
          Provider<AbstractResetPasswordRepository>(
            create: (context) => ResetPasswordRepoImpl(context.read<ResetPasswordImplApi>()),
          ),
          ChangeNotifierProvider<ResetPasswordFormNotifier>(
              create: (context) => ResetPasswordFormNotifier(
                    context.read<AbstractResetPasswordRepository>(),
                  )),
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
            body: Padding(
              padding: const EdgeInsets.only(left: 16, right: 16, top: 84),
              child: SingleChildScrollView(
                child: Consumer<ResetPasswordFormNotifier>(
                  builder: (context, formNotifier, child) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        resetPassword.buildHeader(context),
                        32.toVSB,
                        resetPassword.buildForm(formNotifier, context,resetPasswordkey),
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
