import 'package:auto_route/auto_route.dart';
import 'package:dotted_line/dotted_line.dart';
import 'package:flutter/material.dart';
import 'package:uyr_doctor/src/core/helper/extension.dart';
import 'package:uyr_doctor/src/core/route/router.gr.dart';
import 'package:uyr_doctor/src/core/style/app_colors.dart';
import 'package:uyr_doctor/src/core/translations/l10n.dart';
import 'package:uyr_doctor/src/features/dashboard/patient_list/domain/models/get_patient_list_response_model.dart';
import 'package:uyr_doctor/src/features/dashboard/patient_list/presentation/widgets/patient_list_view_helper.dart';

@RoutePage()
class PatientListViewScreen extends StatelessWidget {
  final int patientIndex;
  final Data patientData;

  PatientListViewScreen(
      {super.key, required this.patientIndex, required this.patientData});

  final PatientListViewHelper patientViewHelper = PatientListViewHelper();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: true,
          leadingWidth: 30,
          centerTitle: false,
          title: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              10.toHSB,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("${patientData.firstName} ${patientData.lastName ?? ""}",
                      style: Theme.of(context)
                          .textTheme
                          .bodyLarge
                          ?.copyWith(color: AppColors.white),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text("${patientData.age ?? ''} years",
                      style: Theme.of(context)
                          .textTheme
                          .bodySmall
                          ?.copyWith(color: AppColors.white))
                ],
              ),
            ],
          ),
        ),
        body: Column(
          children: [
            Padding(
              padding: EdgeInsets.all(16),
              child: Card(
                elevation: 3,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  // Keep circular corners
                  side: BorderSide.none, // 👈 Removes the border completely
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Row(
                        children: [
                         /* CachedImageWidget(
                            imageUrl: patientData.profilePhoto,
                            height: 60,
                            width: 60,
                            radius: 5,
                          ),*/
                          /* Container(
                            height: 60,
                            width: 60,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(5)),
                          */ /*  child: Image(
                                image: AssetImage(patientData['image'] ?? ""),
                                fit: BoxFit.cover),*/ /*
                          ),*/
                          12.toHSB,
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                  "${patientData.firstName}",
                                  style: Theme.of(context)
                                      .textTheme
                                      .labelLarge
                                      ?.copyWith(
                                          color: AppColors.secondaryTextColour,
                                          fontWeight: FontWeight.w600),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),

                              Text(patientData.email ?? "",
                                  style: Theme.of(context)
                                      .textTheme
                                      .labelSmall
                                      ?.copyWith(
                                          color: AppColors.secondaryTextColour,
                                          fontWeight: FontWeight.w600)),
                            ],
                          )
                        ],
                      ),
                      20.toVSB,
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 4),
                        // Matches endIndent
                        child: DottedLine(
                          dashLength: 5,
                          dashGapLength: 3,
                          lineThickness: 2,
                          dashColor: AppColors.inputBorderColor,
                        ),
                      ),
                      20.toVSB,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Full Name:",
                            style: Theme.of(context)
                                .textTheme
                                .titleSmall
                                ?.copyWith(
                                    color: AppColors.secondaryTextColour),
                          ),
                          Text(
                              "${patientData.firstName ?? ''} ${patientData.lastName ?? ''}",
                              style: Theme.of(context)
                                  .textTheme
                                  .titleSmall
                                  ?.copyWith(
                                      color: AppColors.secondaryTextColour,
                                      fontWeight: FontWeight.bold)),
                        ],
                      ),
                      10.toVSB,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Contact No:",
                            style: Theme.of(context)
                                .textTheme
                                .titleSmall
                                ?.copyWith(
                                    color: AppColors.secondaryTextColour),
                          ),
                          Text(patientData.phoneNumber ?? "",
                              style: Theme.of(context)
                                  .textTheme
                                  .titleSmall
                                  ?.copyWith(
                                      color: AppColors.secondaryTextColour,
                                      fontWeight: FontWeight.bold)),
                        ],
                      ),
                      10.toVSB,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Email:",
                            style: Theme.of(context)
                                .textTheme
                                .titleSmall
                                ?.copyWith(
                                    color: AppColors.secondaryTextColour),
                          ),
                          Text(patientData.email ?? "",
                              style: Theme.of(context)
                                  .textTheme
                                  .titleSmall
                                  ?.copyWith(
                                      color: AppColors.secondaryTextColour,
                                      fontWeight: FontWeight.bold)),
                        ],
                      ),
                      10.toVSB,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Address:",
                              style: Theme.of(context)
                                  .textTheme
                                  .titleSmall
                                  ?.copyWith(
                                      color: AppColors.secondaryTextColour)),
                          20.toHSB,
                          Expanded(
                            child: Text(patientData.address ?? "",
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                textDirection: TextDirection.rtl,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleSmall
                                    ?.copyWith(
                                      color: AppColors.secondaryTextColour,
                                      fontWeight: FontWeight.bold,
                                    )),
                          )
                        ],
                      ),
                      10.toVSB,

                      ///Dob hide
                      /* Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Date Of Birth:",
                            style: Theme.of(context)
                                .textTheme
                                .titleSmall
                                ?.copyWith(
                                    color: AppColors.secondaryTextColour),
                          ),
                          Text(patientData['Dob'] ?? "",
                              style: Theme.of(context)
                                  .textTheme
                                  .titleSmall
                                  ?.copyWith(
                                      color: AppColors.secondaryTextColour,
                                      fontWeight: FontWeight.bold))
                        ],
                      )*/
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        /*         final doctorNotifier = context.read<DoctorListNotifier>();*/
                        /*       doctorNotifier.fetchDoctorList(patientData.patientId??0);*/
                        context.router.push(DoctorListRoute(
                            patientId: patientData.patientId ?? 0));
                      },
                      child: Container(
                        height: 40,
                        decoration: BoxDecoration(
                          color: AppColors.primaryLightColor,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                              color: AppColors.primaryLightColor, width: 1),
                        ),
                        child: Center(
                          child: Text(
                            S.of(context).my_appointment,
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            )
            /*    Expanded(
              child: CommonTabBarView(
                AppbarTitle: (S.of(context).patient_list_view),
                tabs: PatientViewTabTitles,
                tabViews: tabViews,
              ),
            ),*/
          ],
        ));
  }
}
