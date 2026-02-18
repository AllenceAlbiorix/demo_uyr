import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uyr_doctor/src/core/helper/extension.dart';
import 'package:uyr_doctor/src/core/network/web_service.dart';
import 'package:uyr_doctor/src/core/route/router.gr.dart';
import 'package:uyr_doctor/src/core/translations/l10n.dart';
import 'package:uyr_doctor/src/features/dashboard/appointment_list/presentation/notifier/appointment_notifier.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/data/data_sources/remote/profile_impl_api.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/data/data_sources/repositories/profile_repo_impl.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/domain/repositories/abstract_profile_repository.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/presentation/notifier/about_us_notifier.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/presentation/notifier/logout_notifier.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/presentation/widgets/main_profile_page_helper.dart';
import 'package:uyr_doctor/src/shared/presentation/widgets/logout_dialog.dart';

@RoutePage()
class MainProfilePagScreen extends StatefulWidget {
  const MainProfilePagScreen({super.key});

  @override
  State<MainProfilePagScreen> createState() => _MainProfilePagScreenState();
}

class _MainProfilePagScreenState extends State<MainProfilePagScreen> {
  final MainProfilePageHelper mainProfileHelper = MainProfilePageHelper();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<AboutUsNotifier>(context, listen: false).aboutUs();
    });
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<ProfileImplApi>(
          create: (context) => ProfileImplApi(context.read<ApiService>()),
        ),
        Provider<AbstractProfileRepository>(
          create: (context) => ProfileRepoImpl(context.read<ProfileImplApi>()),
        ),
        // Added the AboutUsNotifier to the providers
        ChangeNotifierProvider(
          create: (context) => AboutUsNotifier(),
        ),
      ],
      child: Scaffold(
        appBar: AppBar(
          leadingWidth: 30,
          automaticallyImplyLeading: false,
          title: Text(S.of(context).profile_setting),
        ),
        body: Column(
          children: [
            mainProfileHelper.buildHeaderContent(context),
            10.toVSB,
            Expanded(
              child: ListView(
                children: [
                  mainProfileHelper.buildSettingsTile(
                      Icons.details, S.of(context).about_us, () {
                    context.router.push(AboutUsRoute());
                  }, context),
                  mainProfileHelper.buildSettingsTile(
                      Icons.add_card_sharp, S.of(context).careers, () {
                    context.router.push(CareersRoute());
                  }, context),
                  mainProfileHelper.buildSettingsTile(
                      Icons.article, S.of(context).articles, () {
                    context.router.push(ArticlesRoute());
                  }, context),
                  mainProfileHelper.buildSettingsTile(
                      Icons.location_pin, S.of(context).contact_us, () {
                    context.router.push(ContactUsRoute());
                  }, context),
                  mainProfileHelper.buildSettingsTile(
                      Icons.logout, S.of(context).log_out, () {
                    LogoutDialog.show(
                        context: context,
                        onConfirm: () {
                          context.read<AppointmentNotifier>().clearAllData();
                          context.read<LogoutNotifier>().logoutUser();
                          context.router.replaceAll([SignInRoute()]);
                        });
                  }, context),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}