// Updated DashboardScreen with API calls for both patient (index 1) and appointment (index 2) tabs

import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:uyr_doctor/src/core/style/app_colors.dart';
import 'package:uyr_doctor/src/core/utils/constant/app_constants.dart';
import 'package:uyr_doctor/src/features/dashboard/appointment_list/presentation/notifier/appointment_notifier.dart';
import 'package:uyr_doctor/src/features/dashboard/appointment_list/presentation/pages/appointment_list_screen.dart';
import 'package:uyr_doctor/src/features/dashboard/patient_list/presentation/notifier/patient_list_notifier.dart';
import 'package:uyr_doctor/src/features/dashboard/patient_list/presentation/pages/patient_list_screen.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/presentation/pages/main_profile_page.dart';
import 'package:uyr_doctor/src/shared/presentation/notifier/get_user_detail_notifier.dart';

import '../../core/helper/helper.dart';
import 'home/home_screen.dart';
import 'home/notifier/bottom_navigation_notifier.dart';

@RoutePage()
class DashboardScreen extends StatefulWidget {
  final int initialIndex;

  const DashboardScreen({Key? key, this.initialIndex = 0}) : super(key: key);

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int? _lastSelectedIndex;

  @override
  void initState() {
    super.initState();
    _setStatusBarColor();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<GetUserDetailNotifier>(context, listen: false)
          .fetchUserDetail(context);
      Provider.of<BottomNavProvider>(context, listen: false)
          .updateIndex(widget.initialIndex);

    });
  }

  void _setStatusBarColor() {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: AppColors.primaryLightColor,
        statusBarIconBrightness: Brightness.light,
      ),
    );
  }

  void _handleTabSelection(int index) {
    final navProvider = Provider.of<BottomNavProvider>(context, listen: false);
    final appointmentNotifier =
        Provider.of<AppointmentNotifier>(context, listen: false);

    if (appointmentNotifier.isLoading) return;
    if (index != _lastSelectedIndex) {
      navProvider.updateIndex(index);

      if (index == 1) {
        Provider.of<PatientListNotifier>(context, listen: false)
            .fetchPatientDetail(isInitial: true);
      }

      _lastSelectedIndex = index;
    }
  }
  Widget _getScreenForIndex(int index) {
    switch (index) {
      case 0:
        return HomeScreen();
      case 1:
        return const PatientListScreen();
      case 2:
        return const AppointmentListScreen();
      case 3:
        return MainProfilePagScreen();

      default:
        return HomeScreen();
    }
  }

  @override
  Widget build(BuildContext context) {
    final navProvider = context.watch<BottomNavProvider>();
    final notifier = context.watch<GetUserDetailNotifier>();
    final patientNotifier = context.watch<PatientListNotifier>();

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: AppColors.primaryLightColor,
        statusBarIconBrightness: Brightness.light,
      ),
      child: Scaffold(
        body: Stack(
          children: [
            _getScreenForIndex(navProvider.currentIndex),
          /*  IndexedStack(
              index: navProvider.currentIndex,
              children: [
                HomeScreen(),
                const PatientListScreen(),
                const AppointmentListScreen(),
                MainProfilePagScreen(),
              ],
            )*/
            if (notifier.isLoading ||
                (navProvider.currentIndex == 1 && patientNotifier.isLoading)
           /*   Container(
                color: Colors.black.withOpacity(0.3),
                child: const Center(
                  child: CircularProgressIndicator(
                    color: AppColors.primaryLightColor,
                  ),
                ),
              ),*/
            )
            if (notifier.errorMessage != null && !notifier.isLoading)
              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      notifier.errorMessage!,
                      style: const TextStyle(color: Colors.red),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: () {
                          notifier.fetchUserDetail(context);
                        },
                      child: const Text("Retry"),
                    )
                  ],
                ),
              ),
          ],
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        bottomNavigationBar: CustomBottomNavBar(
          onTabSelected: _handleTabSelection,

        ),
      ),
    );
  }
}

class CustomBottomNavBar extends StatelessWidget {
  final Function(int) onTabSelected;

  const CustomBottomNavBar({
    super.key,
    required this.onTabSelected,
  });

  @override
  Widget build(BuildContext context) {
    final navProvider = Provider.of<BottomNavProvider>(context);
    final patientNotifier = Provider.of<PatientListNotifier>(context);
    return ClipRRect(
      borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(32),
        topRight: Radius.circular(32),
      ),
      child: BottomAppBar(
        notchMargin: 6,
        height: 110,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _BottomNavItem(
              icon: Icons.home_rounded,
              index: 0,
              currentIndex: navProvider.currentIndex,
              onTap: () => onTabSelected(0),
              tabName: "Home",
              imagePath: Helper.getImagePath(bottom_Home),
            ),
            _BottomNavItem(
              icon: Icons.calendar_month_outlined,
              index: 1,
              currentIndex: navProvider.currentIndex,
              onTap: () => {
                patientNotifier.searchController.clear(),
                onTabSelected(1),
              },
              tabName: "Patients",
              imagePath: Helper.getImagePath(bottom_patient),
            ),
            _BottomNavItem(
              icon: Icons.chat_bubble_outline,
              index: 2,
              currentIndex: navProvider.currentIndex,
              onTap: () =>  {
                /*ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Work in progress"),
                    duration: Duration(seconds: 2),
                  ),
                )*/
                onTabSelected(2)
            },/*onTabSelected(2),*/
              tabName: "Appointments",
              imagePath: Helper.getImagePath(medical_appointment),
            ),
            _BottomNavItem(
              icon: Icons.person_outline,
              index: 3,
              currentIndex: navProvider.currentIndex,
              onTap: () => onTabSelected(3),
              tabName: "Profile",
              imagePath: Helper.getImagePath(bottom_profile),
            ),
          ],
        ),
      ),
    );
  }
}

class _BottomNavItem extends StatelessWidget {
  final IconData icon;
  final int index;
  final String tabName;
  final int currentIndex;
  final VoidCallback onTap;
  final String? imagePath;

  const _BottomNavItem({
    required this.index,
    required this.currentIndex,
    required this.onTap,
    this.imagePath,
    required this.icon, required this.tabName,
  });

  bool get isActive => currentIndex == index;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            height: 45,
            width: 45,
            margin: const EdgeInsets.symmetric(vertical: 10),
            decoration: BoxDecoration(
              color:
              isActive ? const Color(0xFFCBD2FF) : const Color(0xFFE3E8F9),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: Image(
                image: AssetImage(imagePath ?? ""),
                color: const Color(0xFF2c44a4),
                height: 20,
                width: 20,
              ),
            ),
          ),
          Text(
            tabName,
            style: TextStyle(
              fontSize: 10,
              color: isActive ? const Color(0xFFCBD2FF) : Colors.grey,
              fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          /*Container(
            height: 8,
            width: 8,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: isActive ? const Color(0xFFCBD2FF) : Colors.transparent,
            ),
          )*/
        ],
      ),
    );
  }
}