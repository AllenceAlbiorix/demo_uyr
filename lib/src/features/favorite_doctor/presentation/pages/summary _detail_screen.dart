import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:uyr_doctor/src/core/helper/extension.dart';
import 'package:uyr_doctor/src/core/route/router.gr.dart';
import 'package:uyr_doctor/src/core/style/app_colors.dart';
import 'package:uyr_doctor/src/core/translations/l10n.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/presentation/notifier/checkout_screen_notifier.dart';
import 'package:uyr_doctor/src/features/favorite_doctor/presentation/notifier/favorite_doctor_more_notifier.dart';
import 'package:uyr_doctor/src/features/favorite_doctor/presentation/notifier/time_sloat_notifier.dart';
import 'package:uyr_doctor/src/features/favorite_doctor/presentation/widgets/summary_detail_helper.dart';

@RoutePage()
class SummaryDetailScreen extends StatefulWidget {
  final bool isFromSearch;
  final dynamic payerInformation;
  final int? patientId;
  final bool isFromEditAppointmentNurse;

  const SummaryDetailScreen(
      {super.key,
      this.isFromSearch = false,
      this.payerInformation,
      this.patientId,
      this.isFromEditAppointmentNurse = false});

  @override
  State<SummaryDetailScreen> createState() => _SummaryDetailScreenState();
}

class _SummaryDetailScreenState extends State<SummaryDetailScreen> {
  @override
  void initState() {
    super.initState();
    // Reset notifiers when screen opens
    Future.microtask(() {
      /* context.read<FavoriteDoctorMoreNotifier>().resetPaymentSelection()*/;
      context.read<CheckOutNotifier>().toggleAgreement(false);
    });
  }

  @override
  Widget build(BuildContext context) {
    final summaryHelper = SummaryDetailHelper();
    final checkOutNotifier = context.watch<CheckOutNotifier>();
    final moreDetailnotifier = context.watch<FavoriteDoctorMoreNotifier>();

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: AppColors.primaryLightColor,
        statusBarBrightness: Brightness.dark,
      ),
      child: Scaffold(
        appBar: AppBar(
          leadingWidth: 30,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () {
              if(moreDetailnotifier.isLoading) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Please wait, loading in progress..."),
                    duration: Duration(seconds: 2),
                  ),
                );
                return;
              }else{
                Navigator.pop(context);
              }},
          ),
          title: Text(S.of(context).checkout),
          actions: [
            IconButton(
              icon: const Icon(Icons.edit),
              onPressed: () {
                if (moreDetailnotifier.isLoading) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Please wait, loading in progress..."),
                      duration: Duration(seconds: 2),
                    ),
                  );
                  return;
                }
                final appointmentData = context
                    .read<TimeSloatApi>()
                    .finalAppointmentDetails
                    ?.appointmentData;

                moreDetailnotifier.isLoading = false;

                if (appointmentData != null) {
                  context.router.push(
                    DoctorAppointment(
                      doctorSuggestedId: appointmentData.doctorSuggestId,
                      isFromEditAppointment: true,
                      isFromEditAppointmentNurse:
                      widget.isFromEditAppointmentNurse, // pass here
                    ),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("No appointment data found."),
                    ),
                  );
                }
              },
            ),
            const SizedBox(width: 8),
          ],
        ),
        body: Consumer<CheckOutNotifier>(
          builder: (BuildContext context, CheckOutNotifier value, Widget? child) {

            return Stack(
              children: [
                SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Consumer<TimeSloatApi>(
                        builder: (context, notifier, _) {
                          final appointmentData =
                              notifier.finalAppointmentDetails?.appointmentData;

                          if (appointmentData == null) {
                            return const Center(child: CircularProgressIndicator());
                          }

                          return summaryHelper.bookingSummary(
                              context,
                              appointmentData,
                              widget.isFromSearch,
                              widget.payerInformation,
                              widget.isFromEditAppointmentNurse
                          );
                        },
                      ),
                      20.toVSB,
                      paymentCardGrid(context, moreDetailnotifier),
                      5.toVSB,
                      buildCheckboxListTile(checkOutNotifier, context),
                      5.toVSB,
                      ConfirmAndPayButton(checkOutNotifier, moreDetailnotifier,
                          context, widget.patientId),
                      20.toVSB,
                    ],
                  ),
                ),
                if (moreDetailnotifier.isLoading)
                  Container(
                    color: Colors.white,
                    child: const Center(
                      child: CircularProgressIndicator(),
                    ),
                  ),
              ],
            );
          },

        ),
      ),
    );
  }
}
