import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:uyr_doctor/src/core/helper/extension.dart';
import 'package:uyr_doctor/src/core/route/router.gr.dart';
import 'package:uyr_doctor/src/core/style/app_colors.dart';
import 'package:uyr_doctor/src/core/translations/l10n.dart';
import 'package:uyr_doctor/src/features/dashboard/patient_list/domain/models/get_patient_list_response_model.dart';
import 'package:uyr_doctor/src/features/dashboard/patient_list/presentation/notifier/patient_list_notifier.dart';
import 'package:uyr_doctor/src/shared/presentation/widgets/common_list_items.dart';
import 'package:uyr_doctor/src/shared/presentation/widgets/remove_item_dialog.dart';

class PatientListHelper {
  static CommonListView<Data> buildPatientList(
    PatientListNotifier patientListNotifier,
    BuildContext context,
  ) {
    return CommonListView<Data>(
      items: patientListNotifier.patients,
      /* onTap: (patients, index) {
        context.router.push(
            PatientListViewRoute(patientIndex: index, patientData: patients));
      },*/
      contentBuilder: (context, patient, index) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            5.toVSB,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                   /* CachedImageWidget(
                      imageUrl: patient.profilePhoto,
                      height: 55,
                      width: 55,
                      radius: 5,
                    ),*/
                    /*    Container(
                      height: 55,
                      width: 55,
                      decoration:
                          BoxDecoration(borderRadius: BorderRadius.circular(5)),
                      child: Image(
                          image: AssetImage(patient['image'] ?? ""),
                          fit: BoxFit.cover),
                    ),*/
                    16.toHSB,
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        RichText(
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: "${patient.firstName} ",
                                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                  color: Theme.of(context).colorScheme.onPrimary,
                                  fontWeight: FontWeight.bold,
                                  overflow: TextOverflow.ellipsis
                                ),
                              ),
                              TextSpan(
                                text: "(${patient.userId})",
                                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                  color: Theme.of(context).colorScheme.onPrimary,
                                  fontWeight: FontWeight.normal,
                                ),
                              ),
                            ],
                          ),
                        ),
                      /*  5.toVSB,
                        Text("${patient['id']}",
                            style: Theme.of(context)
                                .textTheme
                                .titleSmall
                                ?.copyWith(
                                  color:
                                      Theme.of(context).colorScheme.onPrimary,
                                )),*/
                          5.toVSB,
                        Text("${patient.phoneNumber}",
                            style: Theme.of(context)
                                .textTheme
                            .titleSmall
                            ?.copyWith(
                          color: Theme.of(context)
                              .colorScheme
                              .onPrimary,
                        )),
                        5.toVSB,
                        Text("${patient.email}",
                            style: Theme.of(context)
                                .textTheme
                            .titleSmall
                            ?.copyWith(
                          color: Theme.of(context)
                              .colorScheme
                              .onPrimary,
                        )),

                        /*                          Row(
                          children: [
                            Row(
                              children: [
                            */ /*    const Icon(Icons.calendar_month_outlined, size: 20),*/ /*
                               */ /* const SizedBox(width: 8),*/ /*
                                Text("${patient['Dob']}",style: Theme.of(context)
                                    .textTheme
                                    .titleSmall
                                    ?.copyWith(
                                  color: Theme.of(context)
                                      .colorScheme
                                      .onPrimary,
                                )),
                              ],
                            ),
                            16.toHSB,
                          */ /*  Row(
                              children: [
                        */ /**/ /*        const Icon(Icons.accessibility_outlined, size: 20),*/ /**/ /*
                                */ /**/ /*const SizedBox(width: 8),*/ /**/ /*
                                Text("${patient['age']}",style: Theme.of(context)
                                    .textTheme
                                    .titleSmall
                                    ?.copyWith(
                                  color: Theme.of(context)
                                      .colorScheme
                                      .onPrimary,
                                )),
                              ],
                            ),*/ /*
                          ],
                        ),*/
                      ],
                    ),
                  ],
                ),
                Container(
                  padding: EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: AppColors.white, // background color
                      borderRadius: BorderRadius.circular(8), // rounded corners
                      border: Border.all(
                        color: AppColors.redColor, // border color
                        width: 1, // border thickness
                      ),
                    ),
                  child: GestureDetector(
                    onTap: () {
                      context.router.push(PatientListViewRoute(
                          patientIndex: index, patientData: patient));
                    },
                    child: Icon(
                      Icons.remove_red_eye_outlined,
                      color: AppColors.redColor,
                      size: 20,
                    ),
                  ),
                )
              ],
            ),
            20.toVSB,
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 40,
                    decoration: BoxDecoration(
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primaryLightColor,
                          blurRadius: 0,
                          offset: Offset(1, 1),
                        ),
                      ],
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: AppColors.primaryLightColor),
                    ),
                    child: TextButton.icon(
                        onPressed: () {
                          context.router.push(AddPatientRoute(isEdit: true,patientId: patient.patientId));
                        },
                        icon: const Icon(Icons.edit,
                            size: 16, color: AppColors.primaryLightColor),
                        label: Text(S.of(context).edit,
                            style:
                                TextStyle(color: AppColors.primaryLightColor))),
                  ),
                ),
                8.toHSB,
                Expanded(
                  child: Container(
                    height: 40,
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                          color: AppColors.redColor, width: 1),
                    ),
                    child: TextButton.icon(
                      onPressed: () => RemoveItemDialog.show(
                        context: context,
                        itemName: patient.firstName ?? "",
                        onConfirm: () {
                          patientListNotifier.deletePatient(
                              index, patient.patientId);
                        },
                      ) /*patientListNotifier.deletePatient(index)*/,
                      icon: const Icon(Icons.delete,
                          size: 16, color: AppColors.redColor),
                      label: Text(S.of(context).delete,
                          style: const TextStyle(color: AppColors.redColor)),
                    ),
                  ),
                ),
              ],
            ),
            5.toVSB
          ],
        );
      },
    );
  }
}
