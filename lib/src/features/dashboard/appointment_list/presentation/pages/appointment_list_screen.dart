import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uyr_doctor/src/core/helper/extension.dart';
import 'package:uyr_doctor/src/core/route/router.gr.dart';
import 'package:uyr_doctor/src/core/style/app_colors.dart';
import 'package:uyr_doctor/src/core/style/app_text_style.dart';
import 'package:uyr_doctor/src/core/translations/l10n.dart';
import 'package:uyr_doctor/src/core/utils/constant/app_constants.dart';
import 'package:uyr_doctor/src/features/dashboard/appointment_list/presentation/notifier/appointment_notifier.dart';
import 'package:uyr_doctor/src/features/dashboard/appointment_list/presentation/widgets/appointment_list_helper.dart';
import 'package:uyr_doctor/src/shared/presentation/widgets/common_segment_button.dart';

@RoutePage()
class AppointmentListScreen extends StatefulWidget {
  const AppointmentListScreen({super.key});

  @override
  State<AppointmentListScreen> createState() => _AppointmentListScreenState();
}

final tabs = AppointmentStatus.values.map(statusToString).toList();

class _AppointmentListScreenState extends State<AppointmentListScreen>  with AutomaticKeepAliveClientMixin  {
  final AppointmentListHelper appointmentListHelper = AppointmentListHelper();

  @override
  void initState() {
    super.initState();
    final notifier = context.read<AppointmentNotifier>();
    notifier.searchController.clear();
    notifier.fetchAppointmentsForStatus(notifier.selectedStatus);
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (notifier.filterType.isEmpty) {
        notifier.setFilterType(AppointmentNotifier.filterAll);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final appointmentNotifier = context.watch<AppointmentNotifier>();

    return Scaffold(
      body: Column(
        children: [
          // ✅ Custom Header
          Container(
            width: double.infinity,
            padding: EdgeInsets.only(
              top: MediaQuery.of(context).padding.top + 10,
              left: 16,
              right: 16,
              bottom: 10,
            ),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xff2c44a4),
                  Color(0xFF3B53AF),
                  Color(0xFF4A62BA),
                ],
                stops: [0.5, 0.8, 1.0],
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      S.of(context).appointment_list,
                      style: AppTextStyle.xxxLargeBlack.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),

                // Search Bar + Filter Icon Row
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: appointmentNotifier.searchController,
                        autofocus: false,
                        decoration: InputDecoration(
                          hintText: "Search appointment",
                          filled: true,
                          fillColor: Colors.white,
                          contentPadding:
                          const EdgeInsets.symmetric(horizontal: 16),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: BorderSide.none,
                          ),
                        ),
                        style: const TextStyle(
                          color: AppColors.primaryTextColour,
                          fontSize: 12,
                        ),
                        onChanged: (value) =>
                            appointmentNotifier.updateSearchText(value),
                      ),
                    ),
                    const SizedBox(width: 10),
                    GestureDetector(
                      onTapDown: (TapDownDetails details) {
                        final tapPosition = details.globalPosition;
                        showMenu<String>(
                          context: context,
                          position: RelativeRect.fromLTRB(
                            tapPosition.dx,
                            tapPosition.dy,
                            tapPosition.dx,
                            tapPosition.dy,
                          ),
                          items: [
                            // New: All Appointments option
                            PopupMenuItem<String>(
                              value: AppointmentNotifier.filterAll,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text("All"),
                                  if (appointmentNotifier.filterType == AppointmentNotifier.filterAll)
                                    const Icon(Icons.check_box, size: 20, color: AppColors.primaryLightColor),
                                ],
                              ),
                            ),
                            PopupMenuItem<String>(
                              value: AppointmentNotifier.filterNormal,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(S.of(context).normal),
                                  if (appointmentNotifier.filterType == AppointmentNotifier.filterNormal)
                                    const Icon(Icons.check_box, size: 20, color: AppColors.primaryLightColor),
                                ],
                              ),
                            ),
                            PopupMenuItem<String>(
                              value: AppointmentNotifier.filterEmergency,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(S.of(context).emergency),
                                  if (appointmentNotifier.filterType == AppointmentNotifier.filterEmergency)
                                    const Icon(Icons.check_box, size: 20, color: AppColors.primaryLightColor),
                                ],
                              ),
                            ),
                          ],
                        ).then((value) {
                          if (value != null) {
                            // Update the global filter type
                            context.read<AppointmentNotifier>().setFilterType(value);
                            // Refetch the appointments to apply the new filter to the current role/status
                            context.read<AppointmentNotifier>().fetchAppointmentsForStatus(appointmentNotifier.selectedStatus);
                          }
                        });
                      },
                      child: Container(
                        height: 48,
                        width: 48,
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(
                          Icons.tune_rounded,
                          color: AppColors.redColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  20.toVSB,
                  SizedBox(
                    width: context.mSize.width,
                    child: ElevatedButton(
                      onPressed: () {
                        final selectedRole =
                            context.read<AppointmentNotifier>().selectedRole;
                        context.router.push(
                          DoctorAppointment(
                            isFromNurse: selectedRole == S.of(context).nurse,
                            isFromAppointment: true,
                          ),
                        );
                      },
                      child: Text(S.of(context).book_an_appointment),
                    ),
                  ),
                  20.toVSB,
                  // Segment Button
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Selector<AppointmentNotifier, String>(
                        selector: (_, notifier) => notifier.selectedRole,
                        builder: (context, selectedRole, _) {
                          return const CommonSegmentButton<AppointmentNotifier>();
                        },
                      ),
                      20.toHSB,
                    ],
                  ),
                  10.toVSB,
                  Expanded(
                    child: appointmentListHelper.buildTabBarContent(tabsValue: tabs),
                  ),
                ],
              ),
            ),
          )

        ],
      ),
    );
  }

  @override
  bool get wantKeepAlive => true;
}