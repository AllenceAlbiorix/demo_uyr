import 'package:auto_route/auto_route.dart';
import 'package:dotted_line/dotted_line.dart';
import 'package:flutter/material.dart';
import 'package:uyr_doctor/src/core/helper/extension.dart';
import 'package:uyr_doctor/src/core/route/router.gr.dart';
import 'package:uyr_doctor/src/core/style/app_colors.dart';
import 'package:uyr_doctor/src/core/translations/l10n.dart';
import 'package:uyr_doctor/src/features/dashboard/patient_list/domain/models/doctor_appointment_list_response_model.dart';
import 'package:uyr_doctor/src/shared/presentation/widgets/cached_image_widget.dart';
import 'package:uyr_doctor/src/shared/presentation/widgets/common_list_items.dart';

class DoctorAppointmentListHelper {
  static Padding buildDoctorApointmentList(BuildContext context,
      List<AppointmentData> doctors,) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: CommonListView(
        items: doctors,
        /*     onTap: (doctors, index) {
          context.router.push(
            DoctorAppointmentDetailRoute(appointmentIndex:index,doctorAppointmentData :doctors)
          );
        },*/
        /* context.router.push(
             */ /* PatientListViewRoute(patientIndex: index, patientData: patients));*/ /*
        },*/
        contentBuilder: (context, doctor, index) {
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
                      Container(
                        width: 110,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(5)),
                        child: CachedImageWidget(
                             imageUrl:doctor.profile_photo_url ,
                            fit: BoxFit.fill),
                      ),
                      16.toHSB,
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            width: context.mSize.width * 0.35,
                            child: Text("${doctor.doctorName}",
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onPrimary,
                                      fontWeight: FontWeight.bold,
                                    )),
                          ),
                          10.toVSB,
                          Text("${doctor.ref_no}",
                              style: Theme.of(context)
                                  .textTheme
                                  .titleSmall
                                  ?.copyWith(
                                    color:
                                        Theme.of(context).colorScheme.onPrimary,
                                  )),
                          10.toVSB,
                          Text("${doctor.appointmentDate}",
                              style: Theme.of(context)
                                  .textTheme
                                  .titleSmall
                                  ?.copyWith(
                                    color:
                                        Theme.of(context).colorScheme.onPrimary,
                                  )),
                          10.toVSB,
                          Row(
                            children: [
                              Row(
                                children: [
                                  Text("${doctor.appointmentTime}",
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleSmall
                                          ?.copyWith(
                                            color: Theme.of(context)
                                                .colorScheme
                                                .onPrimary,
                                          )),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                  /*  Container(
                    padding: EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: AppColors.white, // background color
                      borderRadius: BorderRadius.circular(8), // rounded corners
                      border: Border.all(
                        color: AppColors.redColor, // border color
                        width: 1, // border thickness
                      )),
                    child: Icon(
                      Icons.videocam_outlined, // Video camera icon
                      color: AppColors.redColor, // Icon color
                      size: 20,
                    ),
                  )*/
                ],
              ),
              20.toVSB,
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Flexible(
                    flex: 4,
                    child: Container(
                      height: 40,
                      padding: EdgeInsets.symmetric(vertical: 2),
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
                          context.router.push(DoctorAppointmentDetailRoute(
                              appointmentId: doctor.id!,
                              bookingFor: doctor.bookingFor ?? ""));
                        },
                        icon: SizedBox.shrink(), // Avoid null, just show label
                        label: Text(S.of(context).view_details,
                            style: Theme.of(context)
                                .textTheme
                                .titleSmall
                                ?.copyWith(
                                  color: AppColors.primaryLightColor,
                                )),
                      ),
                    ),
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    flex: 3,
                    child: DottedLine(
                      dashLength: 5,
                      dashGapLength: 3,
                      lineThickness: 2,
                      dashColor: AppColors.inputBorderColor,
                    ),
                  ),
                  SizedBox(width: 8),
                  Text(
                    "€${doctor.feesAmount}",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              )
              /* 5.toVSB*/
            ],
          );
        },
      ),
    );
  }
}
