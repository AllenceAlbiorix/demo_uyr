import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uyr_doctor/src/core/helper/extension.dart';
import 'package:uyr_doctor/src/core/style/app_colors.dart';
import 'package:uyr_doctor/src/features/dashboard/patient_list/presentation/notifier/doctor_list_detail_notifier.dart';
import 'package:uyr_doctor/src/features/dashboard/patient_list/presentation/widgets/doctor_appointment_detail_helper.dart';

@RoutePage()
class DoctorAppointmentDetailScreen extends StatelessWidget {
  final int appointmentId;
  final String bookingFor;

  DoctorAppointmentDetailScreen(
      {super.key, required this.appointmentId, required this.bookingFor});

  final DoctorAppointmentDetailHelper doctorAppointmentDetailHelper =
      DoctorAppointmentDetailHelper();

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => DoctorListDetailNotifier()
        ..fetchDoctorDetail(appointmentId, bookingFor),
      child: Consumer<DoctorListDetailNotifier>(
        builder: (context, notifier, _) {
          if (notifier.isLoading) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }

          if (notifier.errorMessage != null) {
            return Scaffold(
              body: Center(child: Text("Error: ${notifier.errorMessage}")),
            );
          }

          final doctorData = notifier.doctorDetailResponse;
          if (doctorData == null) {
            return Scaffold(
              body: Center(child: Text("No Data Found")),
            );
          }

          return Scaffold(
            appBar: AppBar(
              leadingWidth: 30,
              automaticallyImplyLeading: true,
              title: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  10.toHSB,
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(doctorData.doctorData?.firstName ?? "",
                          style: Theme.of(context)
                              .textTheme
                              .bodyLarge
                              ?.copyWith(color: AppColors.white)),
                      Text("${doctorData.doctorData?.age ?? ''} years",
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(color: AppColors.white))
                    ],
                  ),
                ],
              ),
            ),
            body: Padding(
              padding: const EdgeInsets.all(16.0),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    doctorAppointmentDetailHelper.buildAppointmentGenralInfo(
                        context, doctorData.doctorData),
                    10.toVSB,
                    doctorAppointmentDetailHelper.buildLocationCard(
                        context, doctorData.doctorData),
                    10.toVSB,
                    doctorAppointmentDetailHelper.buildAvailableTimeSlot(
                        context, doctorData.appointmentData),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
