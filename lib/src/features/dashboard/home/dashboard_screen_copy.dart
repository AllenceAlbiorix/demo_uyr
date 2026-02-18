/*
import 'dart:developer';

import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:floating_bottom_bar/animated_bottom_navigation_bar.dart';
import 'package:uyr_doctor/src/core/helper/helper.dart';
import 'package:uyr_doctor/src/core/utils/constant/app_constants.dart';
import 'package:uyr_doctor/src/features/appointment_list/presentation/pages/appointment_list_screen.dart';
import 'package:uyr_doctor/src/features/patient_list/presentation/pages/patient_list_screen.dart';
import '../../features/dashboard/home/home_screen.dart';
import '../appointment/doctor/presentation/pages/doctor_appointment.dart';

@RoutePage()
class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int currentIndex = 0;

  final List<Widget> screens = [
    HomeScreen(),
    PatientListScreen(),
    AppointmentListScreen(),
    DoctorAppointment(fromDashboard: true),
    const Center(child: Text("Profile Screen")),
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        extendBody: true, // IMPORTANT: enables FAB curve effect
        body: screens[currentIndex],
        bottomNavigationBar: AnimatedBottomNavigationBar(
          barColor: const Color(0xFF2c44a4),
          controller: FloatingBottomBarController(initialIndex: currentIndex),
          bottomBar: [

            BottomBarItem(
              icon: _navIcon(bottom_Home, isActive: currentIndex == 0),
              iconSelected: _navIcon(bottom_Home, isSelected: true),
              dotColor: const Color(0xFFCBD2FF),
              onTap: (index) => _onItemTapped(index),
            ),
            BottomBarItem(
              icon: _navIcon(bottom_patient, isActive: currentIndex == 1),
              iconSelected: _navIcon(bottom_patient, isSelected: true),
              dotColor: const Color(0xFFCBD2FF),
              onTap: (index) => _onItemTapped(index),
            ),
            BottomBarItem(
              icon: _navIcon(medical_appointment, isActive: currentIndex == 2),
              iconSelected: _navIcon(medical_appointment, isSelected: true),
              dotColor: const Color(0xFFCBD2FF),
              onTap: (index) => _onItemTapped(index),
            ),
            BottomBarItem(
              icon: _navIcon(bottom_profile, isActive: currentIndex == 3),
              iconSelected: _navIcon(bottom_profile, isSelected: true),
              dotColor: const Color(0xFFCBD2FF),
              onTap: (index) => _onItemTapped(index),
            ),
          ],
          bottomBarCenterModel: BottomBarCenterModel(
            centerBackgroundColor:  Color(0xFFE3E8F9),
            centerIcon: const FloatingCenterButton(
              child: Icon(
                Icons.add,
                color:  Color(0xFF2c44a4),
              ),

            ),
            centerIconChild: [
              FloatingCenterButtonChild(
                child: const Icon(Icons.home, color: AppColors.white),
                onTap: () => log('Item1'),
              ),
              FloatingCenterButtonChild(
                child: const Icon(Icons.access_alarm, color: AppColors.white),
                onTap: () => log('Item2'),
              ),
              FloatingCenterButtonChild(
                child: const Icon(Icons.ac_unit_outlined, color: AppColors.white),
                onTap: () => log('Item3'),
              ),
            ],
          ),
        ),

      ),
    );
  }

  Widget _navIcon(String imagePath, {bool isActive = false, bool isSelected = false}) {
    return Container(
      height: 40,
      width: 40,
      decoration: BoxDecoration(
        color: isActive || isSelected ? const Color(0xFFCBD2FF) : const Color(0xFFE3E8F9),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Image.asset(
          Helper.getImagePath(imagePath),
          color: const Color(0xFF2c44a4),
          height: 20,  // image size smaller than container minus padding
          width: 20,
        ),
      ),
    );
  }

  void _onItemTapped(int index) {
    setState(() {
      currentIndex = index;
    });
    log('Selected Index: $index');
  }
}
*/

/* floatingActionButtonLocation: ExpandableFab.location,*/
/*     floatingActionButton: ExpandableFab(
          */ /* pos: ExpandableFabPos.center,*/ /*
          key: _key,
          type: ExpandableFabType.up,
          childrenAnimation: ExpandableFabAnimation.none,
          distance: 70,
          overlayStyle: ExpandableFabOverlayStyle(
            color: Colors.white.withOpacity(0.9),
          ),
          children: const [
            Row(
              children: [
                Text('Remind'),
                SizedBox(width: 20),
                FloatingActionButton.small(
                  heroTag: null,
                  onPressed: null,
                  child: Icon(Icons.notifications),
                ),
              ],
            ),
            Row(
              children: [
                Text('Email'),
                SizedBox(width: 20),
                FloatingActionButton.small(
                  heroTag: null,
                  onPressed: null,
                  child: Icon(Icons.email),
                ),
              ],
            ),
            Row(
              children: [
                Text('Star'),
                SizedBox(width: 20),
                FloatingActionButton.small(
                  heroTag: null,
                  onPressed: null,
                  child: Icon(Icons.star),
                ),
              ],
            ),
            FloatingActionButton.small(
              heroTag: null,
              onPressed: null,
              child: Icon(Icons.add),
            ),
          ],
        ),*/
