import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; // <-- import provider
import 'package:uyr_doctor/main.dart';
import 'package:uyr_doctor/src/core/helper/extension.dart';
import 'package:uyr_doctor/src/core/style/app_colors.dart';
import 'package:uyr_doctor/src/core/translations/l10n.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/domain/repositories/abstract_profile_repository.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/presentation/notifier/careers_screen_notifier.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/presentation/widgets/careers_screen_helper.dart';

@RoutePage()
class CareersScreen extends StatelessWidget {
  CareersScreen({super.key});

  final CareersScreenHelper careersScreen = CareersScreenHelper();

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => CareersScreenNotifier(sl<AbstractProfileRepository>()),
      child: Consumer<CareersScreenNotifier>(
        builder: (context, notifier, _) {
          return Scaffold(
            appBar: AppBar(
              leadingWidth: 30,
              automaticallyImplyLeading: true,
              title: Text(S.of(context).careers),
            ),
            body: Stack(
              children: [
                // MAIN CONTENT
                SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        careersScreen.buildCarrersInfoForm(
                            context, notifier.form,notifier),
                        Text(
                          "Upload Document",
                          style:
                              Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: AppColors.inputTextColor,
                                    fontSize: 12,
                                  ),
                        ),
                        8.toVSB,
                        Row(
                          children: [
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 4.0),
                              child: ElevatedButton(
                                onPressed: notifier.pickFile,
                                style: ElevatedButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 8),
                                  minimumSize: const Size(0, 40),
                                  tapTargetSize:
                                      MaterialTapTargetSize.shrinkWrap,
                                ),
                                child: Text(
                                  "Choose File",
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(color: AppColors.white),
                                ),
                              ),
                            ),
                            10.toHSB,
                            Expanded(
                              child: Text(
                                notifier.fileName,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                        20.toVSB,
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () {
                              notifier.submitCareerForm(context,notifier);
                            },
                            child: Text(S.of(context).submit),
                          ),
                        ),
                        20.toVSB,
                      ],
                    ),
                  ),
                ),

                // LOADER OVERLAY
                if (notifier.isSubmitting)
                  Positioned.fill(
                    child: Container(
                      color: Colors.white.withOpacity(0.9),
                      child: const Center(
                        child: CircularProgressIndicator(),
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}
