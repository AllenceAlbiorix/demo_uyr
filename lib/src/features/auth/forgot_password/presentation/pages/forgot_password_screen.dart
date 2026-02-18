import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:uyr_doctor/src/core/helper/extension.dart';
import 'package:uyr_doctor/src/core/network/web_service.dart';
import 'package:uyr_doctor/src/core/style/app_colors.dart';
import 'package:uyr_doctor/src/features/auth/forgot_password/data/data_sources/remote/send_otp_impl_api.dart';
import 'package:uyr_doctor/src/features/auth/forgot_password/data/repositories/send_otp_repo_impl.dart';
import 'package:uyr_doctor/src/features/auth/forgot_password/domain/repositories/abstract_send_otp_repository.dart';
import 'package:uyr_doctor/src/features/auth/forgot_password/presentation/notifier/forgot_password_notifier.dart';
import 'package:uyr_doctor/src/features/auth/forgot_password/presentation/widgets/forgot_password_helper.dart';

@RoutePage()
class ForgotPasswordScreen extends StatelessWidget {
   ForgotPasswordScreen({super.key});


  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: ChangeNotifierProvider(
        create: (_) => ForgotPasswordNotifier(
          Provider.of<AbstractSendOtpRepository>(context, listen: false),
        ),
        child: MultiProvider(
          providers: [
            Provider<SendOtpImplApi>(
              create: (context) => SendOtpImplApi(context.read<ApiService>()),
            ),
            Provider<AbstractSendOtpRepository>(
              create: (context) => SendOtpRepoImpl(context.read<SendOtpImplApi>()),
            ),
            ChangeNotifierProvider<ForgotPasswordNotifier>(
                create: (context) => ForgotPasswordNotifier(
                  context.read<AbstractSendOtpRepository>(),
                )),
          ],
          child: SafeArea(
            child: Scaffold(
              appBar: AppBar(
                leading: IconButton(
                  icon: const Icon(Icons.arrow_back,color: AppColors.black),
                  onPressed: () => context.router.pop(),
                ),
                elevation: 0,
                backgroundColor: Colors.transparent, // or Theme.of(context).scaffoldBackgroundColor
              ),
              body: Padding(
                padding: const EdgeInsets.all(16.0),
                child: SingleChildScrollView(
                  child: Consumer<ForgotPasswordNotifier>(
                    builder: (context, formNotifier, child) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                      /*    Center(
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
                          84.toVSB,
                          ForgotPasswordHelper.buildHeader(context),
                          12.toVSB,
                          ForgotPasswordHelper.buildForm(formNotifier, context),
                        ],
                      );
                    },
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
