import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:uyr_doctor/src/core/helper/extension.dart';
import 'package:uyr_doctor/src/core/route/router.gr.dart';
import 'package:uyr_doctor/src/core/style/app_colors.dart';
import 'package:uyr_doctor/src/core/translations/l10n.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/presentation/widgets/main_profile_page_helper.dart';

@RoutePage()
class EditProfileScreen extends StatelessWidget {
  EditProfileScreen({super.key});

  final MainProfilePageHelper mainProfileHelper = MainProfilePageHelper();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leadingWidth: 30,
        title: Text(S.of(context).edit_Profile),
      ),
      body: Column(
        children: [
          mainProfileHelper.buildHeaderContent(context, showEditIcon: false),
          10.toVSB,
          Expanded(
            child: ListView(
              children: [
                mainProfileHelper.buildSettingsTile(
                    Icons.person_2_outlined, S.of(context).profile_detail, () {
                  context.router.push(ProfileDetailsRoute());
                }, context),
                /*mainProfileHelper.buildSettingsTile(
                    Icons.wallet, S.of(context).wallet, () {}, context),*/
                mainProfileHelper.buildSettingsTile(
                    Icons.password, S.of(context).change_password, () {
                  context.router.push(ChangePassswordRoute());
                }, context),

                /*      buildSwitchTile(Icons.remove_red_eye, "Dark Mode"),*/
              ],
            ),
          ),
        ],
      ),
    );
  }

/* buildSwitchTile(IconData icon, String title) {
    return ListTile(
      leading: CiWidgetrcleAvatar(
        backgroundColor: Colors.teal.shade50,
        child: Icon(icon, color: Colors.teal),
      ),
      title: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
      trailing: Switch(
        value: isDarkMode,
        onChanged: (val) {
          setState(() {
            isDarkMode = val;
          });
        },
      ),
    );
  }*/
}

Widget buildSettingsTile(
    IconData icon, String title, VoidCallback onTap, BuildContext context) {
  return ListTile(
      leading: CircleAvatar(
        backgroundColor: AppColors.iconColour,
        child: Icon(icon, color: AppColors.primaryLightColor),
      ),
      title: Text(title,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: AppColors.primaryTextColour, fontWeight: FontWeight.bold)),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap);
}
