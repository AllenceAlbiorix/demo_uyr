import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:language_code/language_code.dart';
import 'package:provider/provider.dart';
import 'package:uyr_doctor/src/core/helper/extension.dart';
import 'package:uyr_doctor/src/core/helper/helper.dart';
import 'package:uyr_doctor/src/core/route/router.gr.dart';
import 'package:uyr_doctor/src/core/style/app_colors.dart';
import 'package:uyr_doctor/src/core/translations/l10n.dart';
import 'package:uyr_doctor/src/core/utils/constant/app_constants.dart';
import 'package:uyr_doctor/src/features/favorite_doctor/presentation/widgets/favorite_doctor_detail_helper.dart';
import 'package:uyr_doctor/src/shared/presentation/widgets/cached_image_widget.dart';

import '../notifier/favorite_doctor_more_notifier.dart';
import '../notifier/time_sloat_notifier.dart';

@RoutePage()
class FavoriteDoctorDetailScreen extends StatefulWidget {
  final int? favoriteDoctorIndex;
  final dynamic FavoriteDoctorData;
  final bool isFromSearch;
  final String? charge;
  final int? patientId;
  final bool? isFromEditAppointment;
  final bool isFromEditAppointmentNurse;
  final bool isFavorite;
  final String? appointmentType;

  const FavoriteDoctorDetailScreen({
    super.key,
    this.favoriteDoctorIndex,
    this.FavoriteDoctorData,
    this.isFromSearch = false,
    this.charge,
    this.patientId,
    this.isFromEditAppointment = false,
    this.isFromEditAppointmentNurse = false,
    this.isFavorite = false,
      this.appointmentType});

  @override
  State<FavoriteDoctorDetailScreen> createState() =>
      _FavoriteDoctorDetailScreenState();
}

class _FavoriteDoctorDetailScreenState
    extends State<FavoriteDoctorDetailScreen> {
  final FavoritDoctorDetailsHelper favoritdoctor = FavoritDoctorDetailsHelper();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final timeSloatApi = context.read<TimeSloatApi>();

      final doctorId = !widget.isFromSearch
          ? widget.FavoriteDoctorData?.doctorId
          : widget.FavoriteDoctorData?.doctorInformationId;

      if (doctorId != null) {
        timeSloatApi.bookAppointment(doctorId, DateTime.now(),
            context.read<FavoriteDoctorMoreNotifier>()
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final timeSloatApi = context.watch<TimeSloatApi>();
    final dates = timeSloatApi.response?.availableDates ?? [];
    double availableWidth = MediaQuery.of(context).size.width;
    double itemWidth = (availableWidth) / 8.5;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: AppColors.primaryLightColor,
        statusBarBrightness: Brightness.dark,
      ),
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: AppColors.primaryLightColor,
          elevation: 0,
          systemOverlayStyle: SystemUiOverlayStyle.light,
          toolbarHeight: 0,
        ),
        body: LayoutBuilder(
          builder: (context, constraints) {
            final height = constraints.maxHeight;
            final width = constraints.maxWidth;

            return Stack(
              children: [
                IgnorePointer(
                  child: SizedBox(
                    width: width,
                    height: height,
                    child: Image.asset(
                      Helper.getImagePath(splash_bg),
                      fit: BoxFit.cover,
                      color: AppColors.primaryLightColor,
                      colorBlendMode: BlendMode.lighten,
                    ),
                  ),
                ),
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: CachedImageWidget(
                    imageUrl: widget.FavoriteDoctorData.profilePhotoUrl,
                    height: height * 0.4,
                    width: double.infinity,
                    radius: 0,
                  ),
                ),
                // --- End of background UI ---
                Positioned(
                  top: height * 0.28,
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: Container(
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius:
                      BorderRadius.vertical(top: Radius.circular(24)),
                    ),
                    child: SingleChildScrollView(
                      padding: EdgeInsets.only(bottom: 80.h),
                      child: Column(
                        children: [
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(16),
                            decoration: const BoxDecoration(
                              color: AppColors.primaryLightColor,
                              borderRadius: BorderRadius.vertical(
                                  top: Radius.circular(24)),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Text(
                                        widget.FavoriteDoctorData?.firstName ??
                                            'Dr. Dianne Johnson',
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 22,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                    widget.isFavorite || !widget.isFromSearch
                                        ? const Icon(Icons.favorite,
                                        color: AppColors.redColor) // Red if isFavorite is true
                                        : const Icon(Icons.favorite_border,
                                        color: Colors.white), // Different icon/color if false (e.g., outlined heart, or a
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  widget.FavoriteDoctorData?.typeName ??
                                      'Gynecologist',
                                  style: const TextStyle(
                                      color: Colors.white70, fontSize: 14),
                                ),
                                Text(
                                  !widget.isFromSearch
                                      ? widget.FavoriteDoctorData.doctor_address
                                      : widget.FavoriteDoctorData?.address ??
                                      "215, Mapleview Heights, Queen St E, Ottawa",
                                  style: const TextStyle(
                                    color: Colors.white70,
                                    fontSize: 14,
                                  ),
                                ),
                                const SizedBox(height: 16),
                                Row(
                                  children: [
                                    /*  Expanded(
                                      child: favoritdoctor.infoBox(
                                        Icons.account_circle,
                                        S.of(context).patients,
                                        (widget.FavoriteDoctorData
                                        is FavoriteDoctorResponseModel &&
                                            widget.FavoriteDoctorData
                                                .patientArr !=
                                                null &&
                                            widget.FavoriteDoctorData
                                                .patientArr.isNotEmpty)
                                            ? widget.FavoriteDoctorData
                                            .patientArr.first.firstName ??
                                            ''
                                            : '',
                                        context,
                                      ),
                                    ),*/
                                    Expanded(
                                      child: favoritdoctor.infoBox(
                                        Icons.language,
                                        S.of(context).language,
                                        getLanguageNames(widget.FavoriteDoctorData.languages),
                                        context,
                                      ),
                                    )
                                  ],
                                ),
                              ],
                            ),
                          ),
                          // --- End of Doctor Info Header ---

                          // --- Main Content Body ---
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(16),
                            decoration:
                            const BoxDecoration(color: Colors.white),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  widget.isFromEditAppointmentNurse
                                      ? S.of(context).about_nurse
                                      : S.of(context).about_doctor,
                                  style: const TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  !widget.isFromSearch?widget.FavoriteDoctorData.brief_summary:widget.FavoriteDoctorData.briefSummary,
                                  style: Theme.of(context).textTheme.labelSmall,
                                ),
                                20.toVSB,
                                /*   Divider(color: Colors.grey.withAlpha(40),),*/
                                10.verticalSpace,
                                if (widget.appointmentType != "emergency") ...[
                                  Row(
                                    children: [
                                      const Icon(Icons.calendar_month,
                                          size: 20),
                                      8.toHSB,
                                      Text(
                                        'Next Available Time slot',
                                        style: const TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w500,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ],
                                  ),
                                  10.toVSB,
                                  Consumer<TimeSloatApi>(
                                    builder:
                                        (context, timeSlotNotifier, child) {
                                      if (timeSlotNotifier.isLoading) {
                                        return const Center(
                                            child: CircularProgressIndicator());
                                      }

                                      if (timeSlotNotifier.errorMessage !=
                                          null) {
                                        return Center(
                                            child: Text(timeSlotNotifier
                                                .errorMessage!));
                                      }

                                      final availableDates = timeSlotNotifier
                                              .response?.availableDates ??
                                          [];

                                      if (availableDates.isEmpty) {
                                        return Center(
                                          child: Text(
                                            S.of(context).no_slots_available,
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodyMedium
                                                ?.copyWith(
                                                    color: AppColors
                                                        .secondaryTextColour),
                                          ),
                                        );
                                      }

                                      return Wrap(
                                        spacing: 4,
                                        runSpacing: 0,
                                        children: availableDates
                                            .asMap()
                                            .entries
                                            .map((entry) {
                                          String date = entry.value;
                                          return Consumer<
                                              FavoriteDoctorMoreNotifier>(
                                            builder:
                                                (context, moreNotifier, child) {
                                              return AnimatedContainer(
                                                duration: const Duration(
                                                    milliseconds: 200),
                                                width:
                                                    itemWidth.clamp(35.0, 50.0),
                                                height: 100,
                                                decoration: BoxDecoration(
                                                  color: Colors.blueAccent
                                                      .withAlpha(20),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          100),
                                                ),
                                                child: Column(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  children: [
                                                    const SizedBox(height: 6),
                                                    Text(
                                                      _getMonthName(
                                                              DateTime.parse(
                                                                      date)
                                                                  .month)
                                                          .substring(0, 3),
                                                      style: TextStyle(
                                                        fontSize: 11,
                                                        color: Colors.grey[600],
                                                        fontWeight:
                                                            FontWeight.normal,
                                                      ),
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                    ),
                                                    const SizedBox(height: 4),
                                                    Container(
                                                      padding:
                                                          const EdgeInsets.all(
                                                              8),
                                                      height: 30,
                                                      width: 30,
                                                      decoration: BoxDecoration(
                                                        color: Colors.grey
                                                            .withAlpha(30),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(50),
                                                      ),
                                                      child: Center(
                                                        child: Text(
                                                          DateTime.parse(date)
                                                              .day
                                                              .toString(),
                                                          style:
                                                              const TextStyle(
                                                            fontSize: 10,
                                                            color:
                                                                Colors.black87,
                                                            fontWeight:
                                                                FontWeight
                                                                    .normal,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    const SizedBox(height: 6),
                                                    Text(
                                                      _getDayName(
                                                          DateTime.parse(date)),
                                                      style: TextStyle(
                                                        fontSize: 11,
                                                        color: Colors.grey[600],
                                                        fontWeight:
                                                            FontWeight.normal,
                                                      ),
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                    ),
                                                    const SizedBox(height: 6),
                                                  ],
                                                ),
                                              );
                                            },
                                          );
                                        }).toList(),
                                      );
                                    },
                                  ),
                                  Divider(color: Colors.grey.withAlpha(40)),
                                ],
                                20.toVSB,
                                // The button will be positioned at the bottom, so no need for it here in the SingleChildScrollView
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                // --- Your existing back button and share icon UI (no changes) ---
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: SafeArea(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // Back Button
                          Material(
                            color: Colors.transparent,
                            shape: const CircleBorder(),
                            child: InkWell(
                              borderRadius: BorderRadius.circular(100),
                              onTap: () => context.router.pop(),
                              child: Container(
                                height: 40,
                                width: 40,
                                decoration: const BoxDecoration(
                                  color: AppColors.primaryLightColor,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.arrow_back_ios_new_rounded,
                                  color: Colors.white,
                                  size: 25,
                                ),
                              ),
                            ),
                          ),

                          // Share Button (same size)
                          Container(
                            height: 40,
                            width: 40,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.black, width: 1),
                            ),
                            child: const Icon(
                              Icons.share,
                              color: Colors.black,
                              size: 25,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                // --- Positioned button at the bottom ---
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    color: Colors.white,
                    // Ensure the button has a white background below it
                    padding:
                        EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
                    child: SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: timeSloatApi.response == null
                            ? null
                            : () {
                                context.router.push(
                                  FavoriteDoctorMoreDetails(
                                    FavoriteDoctorData: timeSloatApi.response,
                                    favoriteDoctorIndex:
                                        widget.favoriteDoctorIndex ?? 0,
                                    isFromSearch: widget.isFromSearch,
                                    doctorId: !widget.isFromSearch
                                        ? widget.FavoriteDoctorData.doctorId
                                        : widget.FavoriteDoctorData
                                            .doctorInformationId,
                                    Charges: widget.charge,
                                    normalCharges: !widget.isFromSearch
                                        ? widget.FavoriteDoctorData
                                            .fee_amount_normal
                                        : "",
                                    emergencyCharges: !widget.isFromSearch
                                        ? widget.FavoriteDoctorData
                                            .fee_amount_emergency
                                        : "",
                                    patientId: widget.patientId,
                                    isFromEditAppointment:
                                        widget.isFromEditAppointment,
                                    isFromEditAppointmentNurse:
                                        widget.isFromEditAppointmentNurse,
                                    appointmentType: widget.appointmentType,
                                  ),
                                );
                              },
                        child: timeSloatApi.isLoading
                            ? const SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(
                                    strokeWidth: 2, color: Colors.white),
                              )
                            : Text(S.current.proceedAndMakeBooking),
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  bool isSameDay(DateTime date1, DateTime date2) {
    return date1.year == date2.year &&
        date1.month == date2.month &&
        date1.day == date2.day;
  }
  String getLanguageNames(String? codes) {
    if (codes == null || codes.isEmpty) return "English";

    return codes.split(",").map((code) {
      try {
        final lang = LanguageCodes.fromCode(code.trim());
        return lang?.englishName ?? code.trim();
      } catch (_) {
        return code.trim(); // fallback if code not found
      }
    }).join(", ");
  }

  String _getMonthName(int month) {
    const monthNames = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];
    return monthNames[month - 1];
  }

  String _getDayName(DateTime date) {
    const dayNames = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return dayNames[date.weekday - 1];
  }
}