import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uyr_doctor/main.dart';
import 'package:uyr_doctor/src/core/helper/extension.dart';
import 'package:uyr_doctor/src/core/translations/l10n.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/domain/repositories/abstract_profile_repository.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/presentation/notifier/profile_details_notifier.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/presentation/widgets/profile_details_helper.dart';

@RoutePage()
class ProfileDetailsScreen extends StatelessWidget {
  ProfileDetailsScreen({super.key});

  final ProfileDetailsHelper profileDetailsHelper = ProfileDetailsHelper();

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<ProfileDetailsNotifier>(
      create: (_) => ProfileDetailsNotifier(
        sl<AbstractProfileRepository>(), // Inject dependency
      ),
      builder: (context, child) {
        final notifier = context.watch<ProfileDetailsNotifier>();

        return Scaffold(
          appBar: AppBar(
            leadingWidth: 30,
            title: Text(S.of(context).profile_details),
          ),
          body: Stack(
            children: [
              SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Column(
                    children: [
                      profileDetailsHelper.buildInfoForm(context),
                      20.toVSB,
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            notifier.submitProfileForm(context);
                          },
                          child: Text(S.of(context).submit),
                        ),
                      ),
                      20.toVSB,
                    ],
                  ),
                ),
              ),

              // Loader overlay
              if (notifier.isSubmitting)
                Container(
                  color: Colors.white.withOpacity(0.9),
                  child: const Center(
                    child: CircularProgressIndicator(),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
