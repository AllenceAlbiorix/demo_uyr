import 'package:dotted_line/dotted_line.dart';
import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:uyr_doctor/src/core/helper/extension.dart';
import 'package:uyr_doctor/src/core/style/app_colors.dart';
import 'package:uyr_doctor/src/core/translations/l10n.dart';
import 'package:uyr_doctor/src/shared/presentation/widgets/custom_divider.dart';

class CheckOutScreenHelper {
  FormGroup buildAddPersonalInfoForm() => FormGroup({
        'First Name': FormControl<String>(
          validators: [Validators.required],
        ),
        'Last Name': FormControl<String>(
          validators: [Validators.required],
        ),
        'Email': FormControl<String>(validators: [Validators.required]),
        'Phone no': FormControl<String>(validators: [Validators.required]),
      });

  Widget bookingSummary(
      BuildContext context, Map<String, String> favoriteDoctorData) {
    return Column(children: [
      CustomDivider(text: S.of(context).booking_summary, isVisible: true),
      20.toVSB,
      Card(
          elevation: 4,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                IntrinsicHeight(
                    child: Row(
                  children: [
                    Expanded(
                      child: _infoSection(
                        context: context,
                        title: "Doctor Info",
                        name: favoriteDoctorData['name'] ?? "",
                        subtitle: favoriteDoctorData['type'] ?? "",
                        location: favoriteDoctorData["Address"] ?? "",
                        icon: Icons.local_hospital,
                      ),
                    ),
                    SizedBox(
                      height: context.mSize.height * 0.15,
                      // Adjust height as needed
                      child: Center(
                        child: RotatedBox(
                          quarterTurns: 5,
                          child: DottedLine(
                            dashLength: 3,
                            dashGapLength: 5,
                            lineThickness: 1,
                            dashColor: AppColors.inputBorderColor,
                          ),
                        ),
                      ),
                    ),
                    20.toHSB,
                    Expanded(
                      child: _infoSection(
                        context: context,
                        title: "Patient Info",
                        name: favoriteDoctorData["Patient name"] ?? "",
                        subtitle: "",
                        location: favoriteDoctorData["Address"] ?? "",
                        icon: Icons.person,
                      ),
                    ),
                  ],
                )),
                const SizedBox(height: 20),
                _detailRow("Date", favoriteDoctorData["Date"] ?? "", context),
                _detailRow("Time", favoriteDoctorData["Time"] ?? "", context),
                _detailRow("Booking Type",
                    favoriteDoctorData["Booking Type"] ?? "", context),
                _detailRow("Charges", "107.44 €", context),
                const Divider(height: 30),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Total",
                        style: Theme.of(context)
                            .textTheme
                            .labelMedium
                            ?.copyWith(
                                color: Theme.of(context).colorScheme.onPrimary,
                                fontWeight: FontWeight.bold)),
                    Text(
                      "107.44 €",
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                          color: AppColors.primaryLightColor,
                          fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ],
            ),
          ))
    ]);
  }
}

Widget _infoSection({
  required String title,
  required String name,
  required String subtitle,
  required String location,
  required IconData icon,
  required BuildContext context,
}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(title,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Theme.of(context).colorScheme.onPrimary,
              fontWeight: FontWeight.bold)),
      const SizedBox(height: 8),
      Row(children: [
        Icon(icon, size: 14),
        8.toHSB,
        Text(name,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  color: Theme.of(context).colorScheme.onPrimary,
                )),
      ]),
      4.toVSB,
      if (subtitle.isNotEmpty)
        Row(
          children: [
            Icon(Icons.description_outlined, size: 14),
            8.toHSB,
            Expanded(
              child: Text(
                subtitle,
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      color: Theme.of(context).colorScheme.onPrimary,
                    ),
                maxLines: 2,
                softWrap: true,
                overflow: TextOverflow.ellipsis, // Correct usage
              ),
            ),
          ],
        ),
      4.toVSB,
      Row(
        children: [
          const Icon(Icons.location_on, size: 14),
          const SizedBox(width: 4),
          Expanded(
            // <-- Add this
            child: Text(
              location,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    color: Theme.of(context).colorScheme.onPrimary,
                  ),
              maxLines: 2,
              softWrap: true,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      )
    ],
  );
}

Widget _detailRow(String label, String value, BuildContext context) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppColors.primaryTextColour,
                fontWeight: FontWeight.w600)),
        Text(value,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.secondaryTextColour,
                )),
      ],
    ),
  );
}
