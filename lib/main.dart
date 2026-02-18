// main.dart
import 'dart:async';

import 'package:app_links/app_links.dart';
import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get_it/get_it.dart';
import 'package:provider/provider.dart';
import 'package:uyr_doctor/src/core/config/environment_config.dart'; // Keep this import
import 'package:uyr_doctor/src/core/helper/helper.dart';
import 'package:uyr_doctor/src/core/route/router.dart';
import 'package:uyr_doctor/src/core/style/app_theme.dart';
import 'package:uyr_doctor/src/core/utils/constant/app_constants.dart';
import 'package:uyr_doctor/src/core/utils/injections.dart';
import 'package:uyr_doctor/src/shared/object_box_service.dart';
import 'package:uyr_doctor/src/shared/presentation/notifier/get_location_notifier.dart';

import 'app_notifier.dart';
import 'src/core/translations/l10n.dart';
import 'src/shared/app_providers.dart';

final navigatorKey = GlobalKey<NavigatorState>();
GetIt sl = GetIt.instance;
final AppAutoRouter appRouteConfig = AppAutoRouter();
final ValueNotifier<String?> paymentSessionNotifier = ValueNotifier(null);

Future<void> main() async {
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

  await EnvironmentConfig.init();
  /*try {
    await dotenv.load(fileName: '.env');
  } catch (e) {
    print('⚠️ Could not load .env file: $e');
  }*/

  // Initialize ObjectBox
  final objectBoxService = await ObjectBoxService.create();
  sl.registerSingleton<ObjectBoxService>(objectBoxService);

  // Initialize dependency injections
  await initInjections();
  setupLocator();

  runApp(
    MultiProvider(
      providers: getAppProviders(),
      child: DevicePreview(
        builder: (context) => App(),
        enabled: false, // Set to true to enable DevicePreview in dev
      ),
    ),
  );

  await Helper.setPortraitLightMode();
}

void setupLocator() {
  sl.registerLazySingleton<GetLocationNotifier>(() => GetLocationNotifier());
}

class App extends StatefulWidget {
  App({Key? key}) : super(key: key);

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  StreamSubscription<Uri?>? _uriSub;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    initAppLinksListener();
  }

  @override
  void dispose() {
    _uriSub?.cancel();
    // TODO: implement dispose
    super.dispose();
  }

  void initAppLinksListener() {
    final appLinks = AppLinks();

    // Listen for incoming URI links (deep link or universal link)
    _uriSub = appLinks.uriLinkStream.listen((Uri? uri) {
      if (uri != null) {
        // Check for your custom scheme and host
        if (uri.scheme == 'flutterstripe' && uri.host == 'safepay') {
          final sessionId = uri.queryParameters['session_id'] ?? "";
          final isError = uri.queryParameters['error'] ?? "";

          // Notify listeners about new payment session ID
          paymentSessionNotifier.value = sessionId.isNotEmpty ? sessionId : isError;
        }
      }
    }, onError: (err) {
      // Handle errors gracefully here if needed
      debugPrint('Error parsing incoming link: $err');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AppNotifier>(
      builder: (context, value, child) {
        return ScreenUtilInit(
          minTextAdapt: true,
          splitScreenMode: true,
          builder: (context, child) {
            return MaterialApp.router(
              title: appName,
              scaffoldMessengerKey: GlobalKey<ScaffoldMessengerState>(),
              routerConfig: appRouteConfig.config(),
              theme: value.isDarkMode ? darkAppTheme : appTheme,
              // Use EnvironmentConfig.currentEnvironment directly
              debugShowCheckedModeBanner:
                  EnvironmentConfig.currentEnvironment == AppEnvironment.development,
              locale: value.locale,
              builder: (context, child) {
                final mediaQuery = MediaQuery.of(context);
                return MediaQuery(
                  data: mediaQuery.copyWith(
                    textScaler: const TextScaler.linear(1.0),
                  ),
                  child: SafeArea(
                    top: false,
                    bottom: true,
                    maintainBottomViewPadding: true,
                    child: Scaffold(
                      body: Column(
                        children: [
                          Expanded(child: child!),
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 500),
                            curve: Curves.easeInOut,
                            height: value.isConnected ? 0 : 50,
                            color: Theme.of(context).colorScheme.errorContainer,
                            child: value.isConnected
                                ? const SizedBox.shrink()
                                : Center(
                                    child: Text(
                                      S.of(context).no_internet_connection,
                                      style: TextStyle(
                                        color: Theme.of(context).colorScheme.primary,
                                        fontSize: 16,
                                      ),
                                    ),
                                  ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
              localizationsDelegates: const [
                S.delegate,
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
              ],
              supportedLocales: const [
                Locale("ar"),
                Locale("en"),
                Locale("sp"),
              ],
            );
          },
        );
      },
    );
  }
}
