import 'dart:async';

import 'package:dotted_line/dotted_line.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:uyr_doctor/src/core/helper/extension.dart';
import 'package:uyr_doctor/src/core/helper/helper.dart';
import 'package:uyr_doctor/src/core/style/app_colors.dart';
import 'package:uyr_doctor/src/core/translations/l10n.dart';
import 'package:uyr_doctor/src/features/dashboard/patient_list/domain/models/doctor_appointment_list_detail_response.dart';
import 'package:uyr_doctor/src/shared/presentation/widgets/cached_image_widget.dart';
import 'package:uyr_doctor/src/shared/presentation/widgets/custom_divider.dart';

class DoctorAppointmentDetailHelper {
  Completer<GoogleMapController> _mapController = Completer();

  static final CameraPosition _initialCameraPosition = CameraPosition(
    target: LatLng(37.42796133580664, -122.085749655962), // Default location
    zoom: 14.4746,
  );

  Widget buildAppointmentGenralInfo(BuildContext context,
      DoctorData? doctorAppointmentData) {
    return Column(
      children: [
        CustomDivider(text: S.of(context).personal_info, isVisible: true),
        10.toVSB,
        Card(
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
                    CachedImageWidget(
                      imageUrl: doctorAppointmentData?.profilePhotoUrl,
                      height: 60,
                      width: 60,
                      radius: 5,
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text("${doctorAppointmentData?.firstName}",
                              style: Theme.of(context)
                                  .textTheme
                                  .labelLarge
                                  ?.copyWith(
                                      color: AppColors.secondaryTextColour,
                                      fontWeight: FontWeight.w600)),
                          Text(Helper.maskEmail(doctorAppointmentData?.email ?? ""),
                              style: Theme.of(context)
                                  .textTheme
                                  .labelSmall
                                  ?.copyWith(
                                      color: AppColors.secondaryTextColour,
                                      fontWeight: FontWeight.normal)),
                        ],
                      ),
                    )
                  ],
                ),
                10.toVSB,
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
                10.toVSB,
                buildInfoRow(
                  context,
                  label: S.of(context).first_name_lbl,
                  value: doctorAppointmentData?.firstName ?? "",
                ),
                buildInfoRow(
                  context,
                  label: S.of(context).last_name_lbl,
                  value: doctorAppointmentData?.lastName ?? "",
                ),
                buildInfoRow(
                  context,
                  label: S.of(context).phone_no_lbl,
                  value: Helper.maskPhone(doctorAppointmentData?.phoneNumber ?? ""),
                ),
                buildInfoRow(
                  context,
                  label: S.of(context).user_name,
                  value: doctorAppointmentData?.userName ?? "",
                ),
                /*  buildInfoRow(
                  context,
                  label: S.of(context).gender,
                  value: doctorAppointmentData?.gender??"",
                ),*/
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget buildLocationCard(BuildContext context,
      DoctorData? doctorAppointmentData) {
    double? lat = double.tryParse(doctorAppointmentData?.latitude ?? '');
    double? lng = double.tryParse(doctorAppointmentData?.longitude ?? '');

    CameraPosition cameraPosition = (lat != null && lng != null)
        ? CameraPosition(
      target: LatLng(lat, lng),
      zoom: 14.5,
    )
        : DoctorAppointmentDetailHelper._initialCameraPosition;
    return Column(
      children: [
        CustomDivider(text: S.of(context).location, isVisible: true),
        10.toVSB,
        Card(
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
                /* 20.toVSB,*/
                /*   Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4), // Matches endIndent
                  child: DottedLine(
                    dashLength: 5,
                    dashGapLength: 3,
                    lineThickness: 2,
                    dashColor: AppColors.inputBorderColor,
                  ),
                ),
                20.toVSB,*/
                buildSmartInfoRow(
                  context,
                  label: S.of(context).address_lbl,
                  value: doctorAppointmentData?.address ?? "",
                ),
                buildInfoRow(
                  context,
                  label: S.of(context).address2,
                  value: doctorAppointmentData?.address2 ?? "",
                ),
                buildSmartInfoRow(
                  context,
                  label: S.of(context).area,
                  value: doctorAppointmentData?.area ?? "",
                ),
                buildSmartInfoRow(
                  context,
                  label: S.of(context).city_lbl,
                  value: doctorAppointmentData?.city ?? "",
                ),
                buildSmartInfoRow(
                  context,
                  label: S.of(context).state_lbl,
                  value: doctorAppointmentData?.state ?? "",
                ),
                buildSmartInfoRow(
                  context,
                  label: S.of(context).country_lbl,
                  value: doctorAppointmentData?.country ?? "",
                ),
                buildSmartInfoRow(
                  context,
                  label: S.of(context).zip_code_lbl,
                  value: doctorAppointmentData?.zipCode ?? "",
                ),
                buildSmartInfoRow(
                  context,
                  label: S.of(context).latitude,
                  value: doctorAppointmentData?.latitude ?? "",
                ),
                buildSmartInfoRow(
                  context,
                  label: S.of(context).longitude,
                  value: doctorAppointmentData?.longitude ?? "",
                ),
                10.toVSB,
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
                10.toVSB,
                SizedBox(
                  height: 200,
                  child: AbsorbPointer(
                    absorbing: false,
                    child: GoogleMap(
                      initialCameraPosition: cameraPosition,
                      mapType: MapType.normal,
                      myLocationEnabled: true,
                      compassEnabled: true,
                      onMapCreated: (GoogleMapController controller) {
                        if (!_mapController.isCompleted) {
                          _mapController.complete(controller);
                        }
                      },
                      gestureRecognizers: <Factory<
                          OneSequenceGestureRecognizer>>{
                        Factory<OneSequenceGestureRecognizer>(
                            () => EagerGestureRecognizer()),
                      },
                      markers: (lat != null && lng != null)
                          ? {
                              Marker(
                                markerId: MarkerId("doctor_location"),
                                position: LatLng(lat, lng),
                                infoWindow:
                                    InfoWindow(title: "Doctor Location"),
                              ),
                            }
                          : {},
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget buildIdAndLicensingCredentislCard(BuildContext context,
      DoctorData doctorAppointmentData) {
    return Column(
      children: [
        CustomDivider(text: S.of(context).id_and_licensing, isVisible: true),
        10.toVSB,
        Card(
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
                /* buildInfoRow(
                  context,
                  label: S.of(context).type,
                  value: doctorAppointmentData.type ?? "",
                ),*/
                buildInfoRow(
                  context,
                  label: S.of(context).registration_date,
                  value: doctorAppointmentData.dateOfRegistration ?? "",
                ),
                buildInfoRow(
                  context,
                  label: S.of(context).years_of_exp,
                  value: doctorAppointmentData.experience ?? "",
                ),
                buildInfoRow(
                  context,
                  label: S.of(context).clinic_hospital,
                  value: doctorAppointmentData.currentClinicHospital ?? "",
                ),
                buildInfoRow(
                  context,
                  label: S.of(context).availability,
                  value: doctorAppointmentData.availabilityTimeFrom ?? "",
                ),
                buildInfoRow(
                  context,
                  label: S.of(context).procided_service,
                  value: "",
                ),
                buildInfoRow(
                  context,
                  label: S.of(context).willing_as,
                  value: doctorAppointmentData.willingToServeAs ?? "",
                ),
                buildInfoRow(
                  context,
                  label: S.of(context).equipment_list,
                  value: doctorAppointmentData.equipment ?? "",
                ),
                buildInfoRow(
                  context,
                  label: S.of(context).area_coverage,
                  value: doctorAppointmentData.areaOfCoverage ?? "",
                ),
              ],
            ),
          ),
        ),
        10.toVSB,
      ],
    );
  }

  Widget buildAvailableTimeSlot(BuildContext context,
      AppointmentData? doctorAppointmentData) {
    return Column(
      children: [
        CustomDivider(text: S.of(context).scheduled_appointment, isVisible: true),
        10.toVSB,
        Card(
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
                buildInfoRow(
                  context,
                  label: S.of(context).date,
                  value: doctorAppointmentData?.appointmentDate ?? "",
                ),
                buildInfoRow(
                  context,
                  label: S.of(context).time,
                  value: doctorAppointmentData?.appointmentTime ?? "",
                ),
              ],
            ),
          ),
        ),
        10.toVSB,
      ],
    );
  }

  Widget buildSmartInfoRow(
    BuildContext context, {
    required String label,
    required String value,
    int lengthThreshold = 20, // you can adjust this
  }) {
    final trimmedValue = value.trim();

    if (trimmedValue.isEmpty) return const SizedBox.shrink();

    if (trimmedValue.length > lengthThreshold) {
      return buildAddressInfoRow(
        context,
        label: label,
        value: trimmedValue,
      );
    } else {
      return buildInfoRow(
        context,
        label: label,
        value: trimmedValue,
      );
    }
  }

  Widget buildInfoRow(
    BuildContext context, {
    required String label,
    required String value,
  }) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    color: AppColors.secondaryTextColour,
                  ),
            ),
            Text(
              value,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    color: AppColors.secondaryTextColour,
                    fontWeight: FontWeight.bold,
                  ),
            ),
          ],
        ),
        10.toVSB, // Add vertical spacing after each row
      ],
    );
  }

  Widget buildAddressInfoRow(
    BuildContext context, {
    required String label,
    required String value,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                color: AppColors.secondaryTextColour,
              ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                color: AppColors.secondaryTextColour,
                fontWeight: FontWeight.bold,
              ),
          maxLines: null, // Allows wrapping
          softWrap: true,
        ),
        10.toVSB,
      ],
    );
  }
}
