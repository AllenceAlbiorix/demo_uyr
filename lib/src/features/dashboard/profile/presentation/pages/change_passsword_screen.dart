import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uyr_doctor/src/core/helper/extension.dart';
import 'package:uyr_doctor/src/core/translations/l10n.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/presentation/notifier/change_password_notifier.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/presentation/widgets/change_password_screen_helper.dart';

@RoutePage()
class ChangePassswordScreen extends StatefulWidget {
  const ChangePassswordScreen({super.key});

  @override
  State<ChangePassswordScreen> createState() => _ChangePassswordScreenState();
}

class _ChangePassswordScreenState extends State<ChangePassswordScreen> {
  final ChangePasswordHelper changePasswor = ChangePasswordHelper();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      final notifier = context.read<ChangePasswordNotifier>();
      notifier.clearAllFields();
      notifier.clearAllErrorMessage();
    });
  }

  @override
  Widget build(BuildContext context) {
    final text = LocalizationExtension.getLocalizedText();
    return Scaffold(
      appBar: AppBar(
        leadingWidth: 30,
        title: Text(S.of(context).change_password),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Consumer<ChangePasswordNotifier>(
            builder: (context, notifier, child) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  12.toVSB,
                  ChangePasswordHelper.buildForm(
                      notifier, text, _formKey, context),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
