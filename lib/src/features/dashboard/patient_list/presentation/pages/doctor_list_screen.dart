import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uyr_doctor/src/core/helper/extension.dart';
import 'package:uyr_doctor/src/core/style/app_colors.dart';
import 'package:uyr_doctor/src/core/translations/l10n.dart';
import 'package:uyr_doctor/src/features/dashboard/patient_list/presentation/notifier/doctor_list_notifier.dart';
import 'package:uyr_doctor/src/features/dashboard/patient_list/presentation/widgets/doctor_appointment_list_helper.dart';

@RoutePage()
class DoctorListScreen extends StatelessWidget {
  final int patientId;

  const DoctorListScreen({super.key, required this.patientId});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => DoctorListNotifier()..fetchDoctorList(patientId),
      child: const _DoctorListScreenBody(),
    );
  }
}

class _DoctorListScreenBody extends StatelessWidget {
  const _DoctorListScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    final notifier = context.watch<DoctorListNotifier>();

    return Scaffold(
      body: Column(
        children: [
          // Header
          Container(
            width: double.infinity,
            padding: EdgeInsets.only(
              top: MediaQuery.of(context).padding.top,
              bottom: 12,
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
                stops: [
                  0.5,
                  0.8,
                  1.0,
                ],
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                    Text(
                      S.of(context).appointment_list,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
                10.toVSB,
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: TextFormField(
                    controller: notifier.searchController,
                    decoration: InputDecoration(
                      hintText: S.of(context).search_doctor,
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
                    onChanged: (value) {
                      notifier.updateSearchText(value);
                    },
                  ),
                ),
              ],
            ),
          ),

          // Body Content
          Expanded(
            child: notifier.isLoading
                ? const Center(child: CircularProgressIndicator())
                : notifier.errorMessage != null
                ? Center(child: Text(notifier.errorMessage!))
                : notifier.doctors.isEmpty
                ? Center(
              child: Text(
                S.of(context).data_not_found,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey,
                ),
              ),
            )
                : DoctorAppointmentListHelper.buildDoctorApointmentList(
              context, notifier.doctors,
            ),
          )

        ],
      ),
    );
  }
}
