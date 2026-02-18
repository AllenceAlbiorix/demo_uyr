import 'package:auto_route/annotations.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:uyr_doctor/main.dart'; // For sl (GetIt)
import 'package:uyr_doctor/src/core/config/environment_config.dart';
import 'package:uyr_doctor/src/core/helper/extension.dart';
import 'package:uyr_doctor/src/core/network/dio_network.dart';
import 'package:uyr_doctor/src/features/auth/signin/domain/repositories/abstract_signin_repository.dart';
import 'package:uyr_doctor/src/features/auth/signin/presentation/notifier/signin_form_notifier.dart';
import 'package:uyr_doctor/src/features/auth/signin/presentation/widgets/SignInHelper.dart';
import 'package:uyr_doctor/src/shared/object_box_service.dart';
// ✅ import

@RoutePage()
class SignInScreen extends StatelessWidget {
  SignInScreen({super.key});

  final SignInHelper signin = SignInHelper();

  /// ✅ Runs once per screen load, after the first frame
  void _printTokenAndEnvInfoOnce() {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      try {
        final objectBox = sl<ObjectBoxService>();
        final token = objectBox.getToken();
        final envUrl = objectBox.getEnvUrl();
        final dioBaseUrl = sl<DioNetwork>().options.baseUrl;

        debugPrint("🟢 -------- Environment Info --------");
        debugPrint("🔐 Saved Token: $token");
        debugPrint("🌍 Env URL from ObjectBox: $envUrl");
        debugPrint("🌐 Dio Base URL: $dioBaseUrl");
        debugPrint("🚀 Current Environment: ${EnvironmentConfig.baseUrl}");
        debugPrint("-----------------------------------");
      } catch (e, st) {
        debugPrint("⚠️ Error printing env info: $e");
        debugPrint(st.toString());
      }
    });
  }

  void _showEnvironmentSelectionDialog(BuildContext context) {
    if (!kDebugMode) return; // 🚫 Hide in release builds

    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: const Text("Select Environment"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              TextButton(
                child: const Text("Development"),
                onPressed: () async {
                  await _switchEnvironment(
                    context,
                    dialogContext,
                    AppEnvironment.development,
                    "Switched to Development environment",
                  );
                },
              ),
              TextButton(
                child: const Text("Production"),
                onPressed: () async {
                  await _switchEnvironment(
                    context,
                    dialogContext,
                    AppEnvironment.production,
                    "Switched to Production environment",
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _switchEnvironment(
    BuildContext context,
    BuildContext dialogContext,
    AppEnvironment env,
    String message,
  ) async {
    EnvironmentConfig.setEnvironment(env);
    if (sl.isRegistered<DioNetwork>()) {
      final dio = sl<DioNetwork>();
      dio.options.baseUrl = EnvironmentConfig.baseUrl;
      debugPrint("🌐 Dio base URL updated to: ${dio.options.baseUrl}");
    }

    // ✅ Persist env URL for debugging
    final objectBox = sl<ObjectBoxService>();
    objectBox.saveEnvUrl(EnvironmentConfig.baseUrl);

    Navigator.of(dialogContext).pop();
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));

    // ✅ Print info after switching
    _printTokenAndEnvInfoOnce();
  }

  @override
  Widget build(BuildContext context) {
    // ✅ Call print once when the screen builds
    _printTokenAndEnvInfoOnce();

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: ChangeNotifierProvider<SignInFormNotifier>(
        create: (_) => SignInFormNotifier(sl<AbstractSigninRepository>()),
        child: Scaffold(
          body: Padding(
            padding: const EdgeInsets.only(left: 16, right: 16, top: 84),
            child: SingleChildScrollView(
              child: Consumer<SignInFormNotifier>(
                builder: (context, formNotifier, child) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      signin.buildHeader(context),
                      32.toVSB,
                      signin.buildForm(formNotifier, context),
                      12.toVSB,
                      signin.buildFooter(context, (ctx, assetPath) {
                        if (kDebugMode) {
                          /*   _showEnvironmentSelectionDialog(ctx);*/
                        }
                      }),
                      /*          ValueListenableBuilder<AppEnvironment>(
                        valueListenable:
                            EnvironmentConfig.currentEnvironmentNotifier,
                        builder: (context, env, _) {
                          return Center(
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text(
                                "🌍 Environment: ${env.name}\n🔗 Base URL: ${EnvironmentConfig.baseUrl}",
                                style: Theme.of(context).textTheme.bodySmall,
                                textAlign: TextAlign.center,
                              ),
                            ),
                          );
                        },
                      ),*/
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
