import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uyr_doctor/src/core/translations/l10n.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/presentation/notifier/contact_us_notifier.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/presentation/widgets/contact_us_helper.dart';

import '../../../../../../main.dart';
import '../../domain/repositories/abstract_profile_repository.dart';

@RoutePage()
class ContactUsScreen extends StatelessWidget {
  ContactUsScreen({super.key});

  final ContactUsHelper contactUsHelper = ContactUsHelper();

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
        create: (_) => ContactUsNotifier(sl<AbstractProfileRepository>()),
        child: Consumer<ContactUsNotifier>(builder: (context, notifier, _) {
          return Scaffold(
            appBar: AppBar(
              title: Text(S.of(context).contact_us),
              automaticallyImplyLeading: true,
              leadingWidth: 30,
            ),
            body: Stack(
              children: [
                // Main form content
                SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        contactUsHelper.buildContactUsHeader(context),
                        contactUsHelper.buildContactUsForm(context),
                      ],
                    ),
                  ),
                ),

                // Fullscreen loading overlay
                if (notifier.isSubmitting)
                  Container(
                    color: Colors.white.withOpacity(0.8),
                    child: const Center(
                      child: CircularProgressIndicator(),
                    ),
                  ),
              ],
            ),
          );
        }));
  }
}
