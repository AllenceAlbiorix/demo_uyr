import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:uyr_doctor/main.dart';
import 'package:uyr_doctor/src/core/helper/extension.dart';
import 'package:uyr_doctor/src/core/route/router.gr.dart';
import 'package:uyr_doctor/src/core/style/app_colors.dart';
import 'package:uyr_doctor/src/features/appointment/doctor/presentation/notifier/search_doctor_notifier.dart';
import 'package:uyr_doctor/src/features/favorite_doctor/presentation/notifier/favorite_doctor_more_notifier.dart';
import 'package:uyr_doctor/src/features/favorite_doctor/presentation/notifier/favorite_doctor_notifier.dart';
import 'package:uyr_doctor/src/features/favorite_doctor/presentation/widgets/favorite_doctor_more_detail_helper.dart';

import '../../../../core/translations/l10n.dart';
import '../notifier/time_sloat_notifier.dart';

@RoutePage()
class FavoriteDoctorMoreDetails extends StatefulWidget {
  final int? favoriteDoctorIndex;
  final dynamic FavoriteDoctorData;
  final bool isFromSearch;
  final int? doctorId;
  final String? Charges;
  final String? normalCharges;
  final String? emergencyCharges;
  final int? patientId;
  final bool? isFromEditAppointment;
  final bool isFromEditAppointmentNurse;
  final String? appointmentType;

  const FavoriteDoctorMoreDetails({
    Key? key,
    required this.favoriteDoctorIndex,
    this.FavoriteDoctorData,
    this.isFromSearch = false,
    this.doctorId,
    this.Charges,
    this.patientId,
    this.isFromEditAppointment,
    this.isFromEditAppointmentNurse = false,
    this.appointmentType,
      this.normalCharges,
      this.emergencyCharges})
      : super(key: key);

  @override
  State<FavoriteDoctorMoreDetails> createState() =>
      _FavoriteDoctorMoreDetailsState();
}

class _FavoriteDoctorMoreDetailsState extends State<FavoriteDoctorMoreDetails> {
  final FavoriteDoctorMoreDetailHelper moreDetails =
  FavoriteDoctorMoreDetailHelper();
  final ScrollController scrollController = ScrollController();

  DateTime? selected_Date = DateTime.now();

  @override
  void initState() {
    super.initState();

    final moreNotifier = context.read<FavoriteDoctorMoreNotifier>();
    final doctorNotifier = context.read<FavoriteDoctorNotifier>();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (widget.isFromEditAppointment == false) {
        moreNotifier.clearForm();
      }
    });
    doctorNotifier.resetDateAndTime();
  }

  List<DateTime> getDaysInMonth(DateTime month) {
    final lastDay = DateTime(month.year, month.month + 1, 0);
    return List.generate(
      lastDay.day,
          (index) => DateTime(month.year, month.month, index + 1),
    );
  }

  List<TimeRange> generateTimeSlots() {
    final now = DateTime.now();
    final List<TimeRange> timeSlots = [];

    for (int hour = 1; hour < 24; hour += 2) {
      final start = DateTime(now.year, now.month, now.day, hour);
      final end = start.add(const Duration(hours: 2));
      timeSlots.add(TimeRange(start: start, end: end));
    }

    return timeSlots;
  }

  @override
  Widget build(BuildContext context) {
    final today = DateTime.now();
    final provider = Provider.of<FavoriteDoctorNotifier>(context);
    final notifier = Provider.of<SearchDoctorNotifier>(context);

    final selectedDate = provider.selectedDate;
    final currentMonth = provider.currentMonth;

    final dates = getDaysInMonth(currentMonth)
        .where((date) =>
    date.year > today.year ||
        (date.year == today.year && date.month > today.month) ||
        (date.year == today.year &&
            date.month == today.month &&
            date.day >= today.day))
        .toList();

    final monthName = DateFormat.MMMM().format(currentMonth);
    final timeSlots = generateTimeSlots();

    void _updateSelectedDate(DateTime newDate) {
      print('Updating parent selected date to: $newDate'); // Debug
      setState(() {
        selected_Date = newDate;
      });
    }

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: AppColors.primaryLightColor,
        statusBarBrightness: Brightness.dark,
      ),
      child: Scaffold(
        appBar: AppBar(leadingWidth: 30, title: Text("Choose Date and Time")),
        backgroundColor: Colors.white.withAlpha(10),
        body: Consumer<FavoriteDoctorMoreNotifier>(
          builder: (BuildContext context, favoriteDoctorMoreNotifier,
              Widget? child) {
            return Stack(
              children: [
                if (!favoriteDoctorMoreNotifier.isLoading)
                  SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (widget.appointmentType != "emergency") ...[
                            moreDetails.buildNextAvailableTimeSloat(
                              context,
                              widget.doctorId!,
                              scrollController,
                              onDateSelected: (DateTime selectedDate) {
                                selected_Date;
                              },
                            ),
                            Divider(color: Colors.grey.withAlpha(40)),
                            moreDetails.compactTimeSlotHeader(),
                            Container(
                              padding: const EdgeInsets.all(12),
                              child: moreDetails.buildHorizontalTimeView(
                                  context, provider),
                            ),
                            Divider(color: Colors.grey.withAlpha(40)),
                          ],
                          10.toVSB,
                          moreDetails.buildInfoForm(context),
                          20.toVSB,
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: favoriteDoctorMoreNotifier.isSubmitting
                                  ? null
                                  : () async {
                                      favoriteDoctorMoreNotifier.isLoading =
                                          true;
                                      favoriteDoctorMoreNotifier.isSubmitting =
                                          true;

                                      try {
                                        final isValid =
                                            await favoriteDoctorMoreNotifier
                                                .submitMoreDetailForm(context);

                                        if (!isValid) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text(
                                          'Please fill all required fields correctly',
                                        ),
                                      ),
                                    );
                                    return;
                                  }

                                        if (widget.appointmentType !=
                                                "emergency" &&
                                            (provider.selectedTime == null ||
                                                provider
                                                    .selectedTime!.isEmpty)) {
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(
                                            const SnackBar(
                                              content: Text(
                                                  'Please select a time slot'),
                                            ),
                                          );
                                          return;
                                        }

                                        final timeSloatApi = context.read<
                                      TimeSloatApi>();

                                        String appointmentDate;
                                        String appointmentTime;
                                        String chargesToPass;

                                        if (widget.appointmentType == "emergency") {
                                    final now = DateTime.now();
                                    appointmentDate =
                                        timeSloatApi.formatDate(now);
                                    appointmentTime =
                                        DateFormat('hh:mm a').format(now);
                                    chargesToPass = widget.emergencyCharges ??
                                        widget.Charges ??
                                        "";
                                  } else {
                                    appointmentDate =
                                        timeSloatApi.formatDate(
                                            provider.selectedDate);
                                    appointmentTime =
                                        provider.selectedTime.toString();
                                    chargesToPass =
                                        widget.normalCharges ??
                                            widget.Charges ?? "";
                                  }

                                        // Apply the isFromSearch logic for charges
                                        if (!widget.isFromSearch) {
                                          chargesToPass =
                                              widget.appointmentType ==
                                                      "emergency"
                                                  ? (widget.emergencyCharges ??
                                                      widget.Charges ??
                                                      "")
                                                  : (widget.normalCharges ??
                                                      widget.Charges ??
                                                      "");
                                        } else {
                                          chargesToPass = widget.Charges ?? "";
                                        }

                                        await timeSloatApi.createAppointment(
                                    appointmentDate,
                                    appointmentTime,
                                    notifier.bookingRequestId ?? 0,
                                    widget.doctorId!,
                                    notifier.bookingtype ?? "",
                                    chargesToPass,
                                    notifier.bookingfor ?? "",
                                  );

                                        if (timeSloatApi.errorMessage != null) {
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(
                                            SnackBar(
                                              content: Text(
                                                  timeSloatApi.errorMessage!),
                                            ),
                                          );
                                          return;
                                        }

                                        // Reset loader before navigation
                                        favoriteDoctorMoreNotifier.isLoading =
                                            false;
                                        favoriteDoctorMoreNotifier
                                            .isSubmitting = false;

                                        // Navigate
                                        appRouteConfig.push(
                                          SummaryDetailRoute(
                                            isFromSearch: widget.isFromSearch,
                                            payerInformation:
                                                favoriteDoctorMoreNotifier
                                                    .requestModel,
                                            patientId: widget.patientId,
                                            isFromEditAppointmentNurse: widget
                                                .isFromEditAppointmentNurse,
                                          ),
                                        );
                                      } catch (e) {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          SnackBar(
                                              content: Text(
                                                  "Something went wrong: $e")),
                                        );
                                      } finally {
                                        // Always reset loading and submitting flags
                                        favoriteDoctorMoreNotifier.isLoading =
                                            false;
                                        favoriteDoctorMoreNotifier
                                            .isSubmitting = false;
                                      }
                                    },
                              child: favoriteDoctorMoreNotifier.isSubmitting
                                  ? const SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                        valueColor:
                                            AlwaysStoppedAnimation<Color>(
                                                Colors.white),
                                      ),
                              )
                                  : Text(S.of(context).submit),
                            ),
                          ),
                          20.toVSB
                        ],
                      ),
                    ),
                  ),
                if (favoriteDoctorMoreNotifier.isLoading)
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

class TimeRange {
  final DateTime start;
  final DateTime end;

  TimeRange({required this.start, required this.end});
}