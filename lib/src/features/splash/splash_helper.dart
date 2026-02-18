import 'package:animate_do/animate_do.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uyr_doctor/main.dart';
import 'package:uyr_doctor/src/core/route/router.gr.dart';
import 'package:uyr_doctor/src/core/utils/constant/app_constants.dart';
import 'package:uyr_doctor/src/features/splash/notifier/splash_notifier.dart';
import 'package:uyr_doctor/src/shared/object_box_service.dart';

import '../../core/helper/helper.dart';

class SplashHelper {
  final doAnimationNotifier = ValueNotifier<bool>(false);
  final moveToTop = ValueNotifier<bool>(false);

  Widget splashBgImageWidgets() {
    return Positioned.fill(
      child: FadeIn(
        child: Container(
          color: Colors.white.withOpacity(0.1),
        ),
        duration: const Duration(milliseconds: 1000),
        curve: Curves.fastOutSlowIn,
        animate: true,
        onFinish: (v) {
          doAnimationNotifier.value = true;
        },
      ),
    );
  }

  ///AppLogo Animation
  Widget buildScaleTransition({
    Function(AnimateDoDirection direction)? onFinishMethod,
  }) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<ValueNotifier<bool>>.value(
            value: doAnimationNotifier),
        ChangeNotifierProvider<ValueNotifier<bool>>.value(value: moveToTop),
      ],
      child: ValueListenableBuilder(
        valueListenable: doAnimationNotifier,
        builder: (context, _, child) => ValueListenableBuilder(
          valueListenable: moveToTop,
          builder: (context, _, child) => TweenAnimationBuilder(
            tween: Tween<Offset>(
              begin: const Offset(0, 0),
              end: Offset(0, moveToTop.value ? -0.5 : 0),
            ),
            duration: const Duration(milliseconds: 1000),
            curve: Curves.easeInOut,
            builder: (context, offset, child) {
              return TweenAnimationBuilder(
                tween:
                Tween<double>(begin: 1.0, end: moveToTop.value ? 0.0 : 1.0),
                duration: const Duration(milliseconds: 1000),
                curve: Curves.easeInOut,
                builder: (context, opacity, child) {
                  return Align(
                    alignment: Alignment(0, offset.dy),
                    child: Opacity(
                      opacity: opacity,
                      child: ZoomIn(
                        animate: doAnimationNotifier.value,
                        duration: const Duration(milliseconds: 1000),
                        onFinish: (_) {
                          Future.delayed(const Duration(milliseconds: 1000),
                                  () {
                                moveToTop.value = true;
                                Future.delayed(const Duration(milliseconds: 1000),
                                        () async {
                                      final token = sl<ObjectBoxService>().getToken();
                                      if (token != null && token.isNotEmpty) {
                                        context.router.replaceAll([DashboardRoute()]);
                                      } else {
                                final splashNotifier =
                                    context.read<SplashNotifier>();
                                await splashNotifier.aboutUs(context);
                              }
                                    });
                              });
                        },
                        child: Image.asset(
                          Helper.getImagePath(logo),
                          height: 150,
                          width: 150,
                        ),
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}