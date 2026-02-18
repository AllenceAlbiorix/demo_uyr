import 'dart:convert';

import 'package:dotted_line/dotted_line.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';
import 'package:uyr_doctor/main.dart';
import 'package:uyr_doctor/src/core/helper/extension.dart';
import 'package:uyr_doctor/src/core/style/app_colors.dart';
import 'package:uyr_doctor/src/features/favorite_doctor/domain/models/final_get_appointment_response_model.dart';
import 'package:uyr_doctor/src/features/favorite_doctor/presentation/notifier/favorite_doctor_more_notifier.dart';
import 'package:uyr_doctor/src/features/favorite_doctor/presentation/notifier/time_sloat_notifier.dart';
import 'package:uyr_doctor/src/shared/object_box_service.dart';

import '../../../../core/translations/l10n.dart';
import '../../../../shared/presentation/widgets/custom_divider.dart';
import '../../../dashboard/profile/presentation/notifier/checkout_screen_notifier.dart';

class SummaryDetailHelper {
  final saved = sl<ObjectBoxService>().getUser();
  Map<String, dynamic>? paymentIntent;

  Widget bookingSummary(BuildContext context, AppointmentData appointmentData,
      bool isFromSearch, payerInformation, bool isFromEditAppointmentNurse) {
    return Consumer<TimeSloatApi>(
      builder: (context, notifier, _) {
        final appointment = notifier.finalAppointmentDetails?.appointmentData;

        if (appointment == null) {
          return const Center(child: CircularProgressIndicator());
        }

        return Column(children: [
          20.toVSB,
          CustomDivider(text: S.of(context).booking_summary, isVisible: true),
          20.toVSB,

          // 🟢 Patient Info Card
          /*       Card(
            elevation: 3,
            shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  buildInfoRow(context,
                      label: S
                          .of(context)
                          .first_name_lbl,
                      value: appointment.patientName ?? "Not Available"),
                  buildInfoRow(context,
                      label: S
                          .of(context)
                          .last_name_lbl,
                      value: saved?.lastName ?? "Not Available"),
                  buildInfoRow(context,
                      label: S
                          .of(context)
                          .email_lbl,
                      value: saved?.email ?? "Not Available"),
                  buildInfoRow(context,
                      label: S
                          .of(context)
                          .phone_no_lbl,
                      value: saved?.phoneNumber ?? "Not Available"),
                ],
              ),
            ),
          ),*/
          Consumer<FavoriteDoctorMoreNotifier>(
            builder: (context, moreDetailnotifier, _) {
              moreDetailnotifier.baseCharge =
                  (appointment.feesAmount ?? 0).toDouble();
              return Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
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
                                title: isFromEditAppointmentNurse
                                    ? "Nurse Info"
                                    : "Doctor Info",
                                name: appointment.doctorName ?? "",
                                subtitle: appointment.doctortype ?? "",
                                location: appointment.doctorAddress ?? "",
                                icon: Icons.local_hospital,
                              ),
                            ),
                            SizedBox(
                              height: context.mSize.height * 0.15,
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
                                name: appointment.patientName ?? "",
                                subtitle: "",
                                location: appointment.patientAddress ?? "",
                                icon: Icons.person,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Appointment details
                      _detailRow(
                          "Date", appointment.appointmentDate ?? "-", context),
                      _detailRow(
                          "Time", appointment.appointmentTime ?? "-", context),
                      _detailRow("Booking Type",
                          appointment.appointmentBookingType ?? "-", context),

                      // Charges
                      _detailRow(
                        "Charges",
                        "€ ${moreDetailnotifier.baseCharge.toStringAsFixed(2)}",
                        context,
                      ),

                      // Convenience Fee (only if method selected)
                      if (moreDetailnotifier.selectedIndex != -1)
                        _detailRow(
                          "Convenience Fee",
                          "€ ${moreDetailnotifier.convenienceFee.toStringAsFixed(2)}",
                          context,
                        ),

                      const Divider(height: 30),

                      // Total Row
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Total",
                            style: Theme.of(context)
                                .textTheme
                                .labelMedium
                                ?.copyWith(
                                  color:
                                      Theme.of(context).colorScheme.onPrimary,
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                          Text(
                            "€ ${moreDetailnotifier.totalAmount.toStringAsFixed(2)}",
                            style: Theme.of(context)
                                .textTheme
                                .labelMedium
                                ?.copyWith(
                                  color: AppColors.primaryLightColor,
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          ),

          20.toVSB,
          CustomDivider(
              text: S.of(context).payers_information, isVisible: true),
          20.toVSB,
          Card(
            elevation: 3,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  buildInfoRow(context,
                      label: S.of(context).first_name_lbl,
                      value: payerInformation.first_name ?? "Not Available"),
                  buildInfoRow(context,
                      label: S.of(context).last_name_lbl,
                      value: payerInformation.last_name ?? "Not Available"),
                  buildInfoRow(context,
                      label: S.of(context).email_lbl,
                      value: payerInformation.email ?? "Not Available"),
                  buildInfoRow(context,
                      label: S.of(context).phone_no_lbl,
                      value: payerInformation.phone_number ?? "Not Available"),
                ],
              ),
            ),
          ),
        ]);
      },
    );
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
        Expanded(
          child: Text(
            name,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  color: Theme.of(context).colorScheme.onPrimary,
                ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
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
                overflow: TextOverflow.ellipsis,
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
            child: Text(
              location,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    color: Theme.of(context).colorScheme.onPrimary,
                  ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      )
    ],
  );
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
      10.toVSB,
    ],
  );
}

Widget ConfirmAndPayButton(
  CheckOutNotifier checkOutNotifier,
  FavoriteDoctorMoreNotifier moreDetailnotifier,
  BuildContext context,
  int? patientId,
) {
  final timeSlotNotifier = context.read<TimeSloatApi>();
  final appointmentid =
      timeSlotNotifier.finalAppointmentDetails?.appointmentData?.id;

  // Check if a payment method is selected
  final isPaymentMethodSelected = moreDetailnotifier.selectedIndex != -1;

  // Button is enabled only if both agreed and payment method selected
  final isButtonEnabled = checkOutNotifier.agreed && isPaymentMethodSelected;

  return ValueListenableBuilder<String?>(
    valueListenable: paymentSessionNotifier,
    builder: (context, sessionId, _) {
      if (sessionId != null) {
        WidgetsBinding.instance.addPostFrameCallback((_) async {
          // Reset notifier to prevent multiple triggers
          paymentSessionNotifier.value = null;

          // Your payment success handling logic:
          debugPrint("sessionId: ${sessionId}");

          await moreDetailnotifier.paymentRedirection(
              "",
              patientId,
              appointmentid,
              context,
              checkOutNotifier,
              moreDetailnotifier,
              sessionId);
        });
      }
      return Stack(
        children: [
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: isButtonEnabled
                  ? () async {
                      checkOutNotifier.isCheckoutLoading = true;
                      Future.delayed(Duration(seconds: 2));
                      final selectedMethod = moreDetailnotifier
                          .paymentMethods[moreDetailnotifier.selectedIndex];

                      switch (selectedMethod["name"]) {
                        case "iDEAL":
                          await moreDetailnotifier.confirmAndPay(
                              "ideal",
                              patientId,
                              appointmentid,
                              context,
                              checkOutNotifier,
                              moreDetailnotifier);
                          break;
                        case "PayPal":
                          await moreDetailnotifier.confirmAndPay(
                              "paypal",
                              patientId,
                              appointmentid,
                              context,
                              checkOutNotifier,
                              moreDetailnotifier);
                          break;
                        case "Credit Card":
                          await moreDetailnotifier.confirmAndPay(
                              "card",
                              patientId,
                              appointmentid,
                              context,
                              checkOutNotifier,
                              moreDetailnotifier);
                          /*startStripeCheckout(context, moreDetailnotifier);*/
                          break;
                        default:
                          checkOutNotifier.isCheckoutLoading = false;
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                                content: Text(
                                    "Please select a valid payment method")),
                          );
                      }
                    }
                  : null, // button disabled if conditions not met
              child: Text(S.of(context).confirm_pay),
            ),
          ),
          /*   // Full-page loader when API is running
        if (moreDetailnotifier.isLoading)
          Positioned.fill(
            child: Container(
              color: Colors.white.withOpacity(0.9),
              child: const Center(
                child: CircularProgressIndicator(
                  color: AppColors.primaryLightColor,
                ),
              ),
            ),
          ),*/
        ],
      );
    },
  );
}

SizedBox paymentCardGrid(
  BuildContext context,
  FavoriteDoctorMoreNotifier moreDetailNotifier,
) {
  return SizedBox(
    width: MediaQuery.of(context).size.width,
    height: MediaQuery.of(context).size.width * 0.70,
    child: Stack(
      children: [
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: moreDetailNotifier.paymentMethods.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.5,
          ),
          itemBuilder: (context, index) {
            final method = moreDetailNotifier.paymentMethods[index];
            final isSelected = moreDetailNotifier.selectedIndex == index;

            return GestureDetector(
              onTap: moreDetailNotifier.isPaymentLoading
                  ? null
                  : () => moreDetailNotifier.selectMethod(index),
              child: Card(
                color: isSelected
                    ? AppColors.primaryLightColor
                    : const Color(0xFFE3E8F9),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      method["icon"],
                      size: 32,
                      color: isSelected ? AppColors.white : Colors.black,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      method["name"],
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: isSelected ? AppColors.white : Colors.black,
                        fontWeight:
                            isSelected ? FontWeight.bold : FontWeight.normal,
                      ),
                    ),
                    if (isSelected)
                      const Icon(Icons.check_circle, color: Colors.white),
                  ],
                ),
              ),
            );
          },
        ),
        if (moreDetailNotifier.isPaymentLoading)
          Positioned.fill(
            child: Container(
              color: Colors.white.withAlpha(30),
              child: Center(
                  child: CircularProgressIndicator(
                color: AppColors.primaryLightColor,
              )),
            ),
          )
      ],
    ),
  );
}

CheckboxListTile buildCheckboxListTile(
    CheckOutNotifier notifier, BuildContext context) {
  return CheckboxListTile(
    contentPadding: EdgeInsets.zero,
    value: notifier.agreed,
    onChanged: (value) {
      context.read<CheckOutNotifier>().toggleAgreement(value ?? false);
    },
    title: Text(
      S.of(context).agree_terms,
      style: Theme.of(context).textTheme.labelSmall?.copyWith(
            color: AppColors.primaryTextColour,
            fontSize: 14,
          ),
    ),
    controlAffinity: ListTileControlAffinity.leading,
  );
}

Future<Map<String, dynamic>> createPaymentIntent(
    int amount, String currency) async {
  try {
    var body = {
      'amount': amount.toString(),
      'currency': currency,
    };

    var response = await http.post(
      Uri.parse('https://api.stripe.com/v1/payment_intents'),
      headers: {
        'Authorization': 'Bearer ', // TODO: Add your Stripe Secret Key here
        'Content-Type': 'application/x-www-form-urlencoded',
      },
      body: body,
    );

    return jsonDecode(response.body);
  } catch (err) {
    throw Exception('Error creating PaymentIntent: $err');
  }
}
// 🔹 New method to fetch PaymentIntent status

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
