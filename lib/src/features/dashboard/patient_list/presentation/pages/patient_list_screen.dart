import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:uyr_doctor/src/core/helper/extension.dart';
import 'package:uyr_doctor/src/core/route/router.gr.dart';
import 'package:uyr_doctor/src/core/style/app_colors.dart';
import 'package:uyr_doctor/src/core/style/app_text_style.dart';
import 'package:uyr_doctor/src/core/translations/l10n.dart';
import 'package:uyr_doctor/src/features/dashboard/patient_list/presentation/notifier/patient_list_notifier.dart';
import 'package:uyr_doctor/src/features/dashboard/patient_list/presentation/widgets/patient_list_helper.dart';

@RoutePage()
class PatientListScreen extends StatelessWidget {
  const PatientListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: AppColors.primaryLightColor,
        statusBarIconBrightness: Brightness.light,
      ),
    );
    final patientListNotifier = context.watch<PatientListNotifier>();
    return Scaffold(
      body: Stack(
        children: [
          Column(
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
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          S.of(context).patient_list,
                          style: AppTextStyle.xxxLargeBlack.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    TextFormField(
                      controller: patientListNotifier.searchController,
                      autofocus: false,
                      decoration: InputDecoration(
                        hintText: S.of(context).search_patient,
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
                        patientListNotifier.updateSearchText(value);
                      },
                    ),
                  ],
                ),
              ),

              // ✅ Body Content
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      10.toVSB,
                      if (patientListNotifier.patients.length <= 4)
                        SizedBox(
                          width: context.mSize.width,
                          child: ElevatedButton(
                            onPressed: () {
                              context.router.push(AddPatientRoute(isEdit: false));
                            },
                            child: Text(S.of(context).add_a_new_patient),
                          ),
                        ),
                      10.toVSB,
                      Expanded(
                        child: patientListNotifier.isLoading &&
                            patientListNotifier.patients.isEmpty
                            ? const SizedBox.shrink()
                            : patientListNotifier.patients.isEmpty &&
                            patientListNotifier.errorMessage == null
                            ? Center(
                          child: Text(
                            S.of(context).data_not_found,
                            style: TextStyle(
                              fontSize: 24,
                              color: Colors.grey,
                              fontWeight: FontWeight.w500,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        )
                            : PatientListHelper.buildPatientList(
                          patientListNotifier,
                          context,
                        ),
                      )
                    ],
                  ),
                ),
              )
            ],
          ),

          // ✅ Loading overlay
          if (patientListNotifier.isLoading)
            Positioned.fill(
              child: AbsorbPointer(
                absorbing: true,
                child: Container(
                  color: Colors.white.withOpacity(0.1),
                  child: const Center(
                    child: CircularProgressIndicator(
                      color: AppColors.primaryLightColor,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );

  }
}
