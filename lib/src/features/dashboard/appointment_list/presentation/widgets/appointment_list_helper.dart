import 'package:dotted_line/dotted_line.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:uyr_doctor/main.dart';
import 'package:uyr_doctor/src/core/helper/extension.dart';
import 'package:uyr_doctor/src/core/style/app_colors.dart';
import 'package:uyr_doctor/src/core/utils/constant/app_constants.dart';
import 'package:uyr_doctor/src/features/dashboard/appointment_list/domain/models/appointment_list_response_model.dart';
import 'package:uyr_doctor/src/features/dashboard/appointment_list/presentation/notifier/appointment_notifier.dart';
import 'package:uyr_doctor/src/shared/object_box_service.dart';
import 'package:uyr_doctor/src/shared/presentation/widgets/cached_image_widget.dart';
import 'package:uyr_doctor/src/shared/presentation/widgets/common_list_items.dart';
import 'package:uyr_doctor/src/shared/presentation/widgets/common_tab_bar_view.dart';
import 'package:uyr_doctor/src/shared/presentation/widgets/image_view_dialog.dart';
import 'package:uyr_doctor/src/shared/presentation/widgets/pdf_view_dialog.dart';


class AppointmentListHelper {
  final token = sl<ObjectBoxService>().getToken();

  Widget buildTabBarContent({required List<String> tabsValue}) {
    return Consumer<AppointmentNotifier>(
      builder: (context, notifier, _) {
        return CommonTabBarView(
          tabs: tabsValue,
          statuses: AppointmentStatus.values,
          selectedStatus: notifier.selectedStatus,
          onTap: (status) async {
            notifier.clearAllAppointments();
            await notifier.fetchAppointmentsForStatus(status.name);
          },
          tabViews: AppointmentStatus.values.map((status) {
            final appointments = notifier.getAppointments(status.name);

            return NotificationListener<ScrollNotification>(
              onNotification: (scrollInfo) {
                if (scrollInfo.metrics.pixels >=
                    scrollInfo.metrics.maxScrollExtent - 100) {
                  notifier.loadMoreAppointments(status.name);
                }
                return false;
              },
              child: Builder(
                builder: (_) {
                  if (notifier.isLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (notifier.errorMessage != null) {
                    return Center(
                      child: Text(
                        notifier.errorMessage!,
                        style: const TextStyle(color: Colors.red),
                      ),
                    );
                  }
                  if (appointments.isEmpty) {
                    return const Center(
                      child: Text(
                        "No Appointments Available",
                        style: TextStyle(color: Colors.grey),
                      ),
                    );
                  }

                  return CommonListView<Data>(
                    items: appointments,
                    onTap: (appointment, index) {},
                    showBottomLoader: notifier.isFetchingMore,
                    contentBuilder: (context, appointment, index) {
                      // Base image height
                      double imageHeight = 110;

                      // Approximate extra height per line (20px per extra line)
                      // Estimate number of lines by character length
                      int extraLines =
                          ((appointment.doctorName?.length)! / 10).ceil() - 1;
                      if (extraLines > 0) {
                        imageHeight += extraLines * 20;
                      }

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          5.toVSB,
                          IntrinsicHeight(
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Doctor image
                                Container(
                                  width: 110,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                  child: CachedImageWidget(
                                    imageUrl: appointment.profile_photo_url,
                                    height: imageHeight,
                                    fit: BoxFit.fill,
                                  ),
                                ),
                                16.toHSB,
                                // Content
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      // Doctor name + View Report button
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Expanded(
                                            child: Text(
                                              "${appointment.doctorName}",
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .bodyMedium
                                                  ?.copyWith(
                                                    color: Theme.of(context)
                                                        .colorScheme
                                                        .onPrimary,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                              softWrap: true,
                                            ),
                                          ),
                                          if ((appointment.comment != null &&
                                                  appointment
                                                      .comment!.isNotEmpty) &&
                                              (appointment.pdfFile != null ||
                                                  (appointment.bloodtestreport_url !=
                                                          null &&
                                                      appointment
                                                          .bloodtestreport_url!
                                                          .isNotEmpty) ||
                                                  (appointment.othertestreport_url !=
                                                          null &&
                                                      appointment
                                                          .othertestreport_url!
                                                          .isNotEmpty)))
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                  left: 8.0),
                                              child: GestureDetector(
                                                onTap: () =>
                                                    showAccesstokenDialog(
                                                  context: context,
                                                  itemName:
                                                      "Remove Appointment",
                                                  onConfirm: (token) {
                                                    if (token.isEmpty ||
                                                        token !=
                                                            appointment
                                                                .pdfToken) {
                                                      ScaffoldMessenger.of(
                                                              context)
                                                          .showSnackBar(
                                                        const SnackBar(
                                                          content: Text(
                                                              "Invalid token, please try again."),
                                                          backgroundColor:
                                                              Colors.red,
                                                        ),
                                                      );
                                                      return;
                                                    }
                                                    showConsultationDialog(
                                                        context, appointment);
                                                  },
                                                  confirmText: "Ok",
                                                  cancelText: "Cancel",
                                                ),
                                                child: Container(
                                                  padding: const EdgeInsets
                                                      .symmetric(
                                                      horizontal: 10,
                                                      vertical: 6),
                                                  decoration: BoxDecoration(
                                                    color: AppColors
                                                        .primaryLightColor,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8),
                                                  ),
                                                  child: const Text(
                                                    "View Report",
                                                    style: TextStyle(
                                                      color: Colors.white,
                                                      fontSize: 12,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                        ],
                                      ),
                                      8.toVSB,
                                      // Other details
                                      Text(
                                        "Appointment Id: ${appointment.refNo}",
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleSmall
                                            ?.copyWith(
                                              color: Theme.of(context)
                                                  .colorScheme
                                                  .onPrimary,
                                              fontSize: 10,
                                            ),
                                        softWrap: true,
                                      ),
                                      5.toVSB,
                                      Wrap(
                                        spacing: 5,
                                        runSpacing: 2,
                                        children: [
                                          Text(
                                            formatAppointmentDate("${appointment.appointmentDate}"),
                                            style: Theme.of(context)
                                                .textTheme
                                                .titleSmall
                                                ?.copyWith(
                                                  color: Theme.of(context)
                                                      .colorScheme
                                                      .onPrimary,
                                                  fontSize: 10,
                                                ),
                                          ),
                                          Text(
                                            "${appointment.appointmentTime}",
                                            style: Theme.of(context)
                                                .textTheme
                                                .titleSmall
                                                ?.copyWith(
                                                  color: Theme.of(context)
                                                      .colorScheme
                                                      .onPrimary,
                                                  fontSize: 10,
                                                ),
                                          ),
                                        ],
                                      ),
                                      5.toVSB,
                                      Text(
                                        "Patient Name: ${appointment.patientName}",
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleSmall
                                            ?.copyWith(
                                              color: Theme.of(context)
                                                  .colorScheme
                                                  .onPrimary,
                                              fontSize: 10,
                                            ),
                                        softWrap: true,
                                      ),
                                      5.toVSB,
                                      Text(
                                        "Payment status: ${appointment.paypalStatus}",
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleSmall
                                            ?.copyWith(
                                              color: Theme.of(context)
                                                  .colorScheme
                                                  .onPrimary,
                                              fontSize: 10,
                                            ),
                                        softWrap: true,
                                      ),
                                      5.toVSB,
                                      Text(
                                        "Booking Type: ${appointment.bookingType != null && appointment.bookingType!.isNotEmpty ? appointment.bookingType![0].toUpperCase() + appointment.bookingType!.substring(1) : ''}",
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleSmall
                                            ?.copyWith(
                                              color: Theme.of(context)
                                                  .colorScheme
                                                  .onPrimary,
                                              fontSize: 10,
                                            ),
                                        softWrap: true,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          20.toVSB,
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                "Charges",
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onPrimary,
                                      fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(width: 8),
                              const Expanded(
                                flex: 3,
                                child: DottedLine(
                                  dashLength: 5,
                                  dashGapLength: 3,
                                  lineThickness: 2,
                                  dashColor: AppColors.inputBorderColor,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                "${euro}${appointment.amount?.toStringAsFixed(2)}",
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onPrimary,
                                      fontWeight: FontWeight.bold,
                                ),
                              )
                            ],
                          ),
                        ],
                      );
                    },
                  );
                },
              ),
            );
          }).toList(),
        );
      },
    );
  }

  Future<void> showAccesstokenDialog({
    required BuildContext context,
    required String itemName,
    required void Function(String token) onConfirm,
    String? confirmText,
    String? cancelText,
  }) {
    final TextEditingController textController = TextEditingController();

    return showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return Dialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          insetPadding: const EdgeInsets.symmetric(horizontal: 24),
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.warning_amber_rounded,
                    size: 48, color: AppColors.primaryLightColor),
                const SizedBox(height: 16),

                // Subtitle
                Text(
                  'Please enter the PDF access token',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        color: Colors.grey[700],
                      ),
                ),

                const SizedBox(height: 16),

                // TextField for reason
                TextField(
                  controller: textController,
                  decoration: InputDecoration(
                    hintText: "PDF access token",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.of(dialogContext).pop(),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.redAccent,
                          side: const BorderSide(
                              color: AppColors.primaryLightColor),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        child: Text(
                          cancelText ?? "Cancel",
                          style:
                              Theme.of(context).textTheme.titleSmall?.copyWith(
                                    fontSize: 14,
                                    color: AppColors.primaryLightColor,
                                  ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.of(dialogContext).pop();
                          onConfirm(textController.text.trim());
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primaryLightColor,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        child: Text(
                          confirmText ?? "Delete",
                          style:
                              Theme.of(context).textTheme.titleSmall?.copyWith(
                                    fontSize: 14,
                                    color: Colors.white,
                                  ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> showConsultationDialog(BuildContext context, Data appointment) {
    return showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return Dialog(
          backgroundColor: Colors.white,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          insetPadding: const EdgeInsets.symmetric(horizontal: 24),
          // Same as access token dialog
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Header
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.primaryLightColor,
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(8)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Title
                    Expanded(
                      child: Text(
                        "Consultation Details",
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                              fontSize: 16,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                        textAlign: TextAlign.center,
                      ),
                    ),

                    // Close Button
                    IconButton(
                      icon: const Icon(Icons.close, color: Colors.white),
                      onPressed: () => Navigator.of(context).pop(),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                    ),
                  ],
                ),
              ),
              // Content
              Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 24.0, vertical: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text("Consultation Report",
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      10.toVSB,

                      // Consultation Report Button
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: () {
                            Navigator.of(context).pop();
                            PdfViewerDialog.show(
                              context,
                              appointment.filePath ?? '',
                              'prescription_${appointment.id}.pdf',
                            );
                          },
                          icon: const Icon(Icons.picture_as_pdf,
                              color: Colors.white, size: 18),
                          label: Text(
                            "View Consultation",
                            style: Theme.of(context)
                                .textTheme
                                .titleSmall
                                ?.copyWith(
                                  fontSize: 14,
                                  color: Colors.white,
                                ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primaryLightColor,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 14),
                          ),
                        ),
                      ),

                      10.toVSB,
                      const Divider(),
                      10.toVSB,

                      const Text("Additional Reports",
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      10.toVSB,

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Blood Test Report
                          const Text(
                            "Blood Test Report",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 4),
                          appointment.bloodtestreport_url == null ||
                                  appointment.bloodtestreport_url!.isEmpty
                              ? const Text(
                                  "Not available",
                                  style: TextStyle(color: Colors.grey),
                                )
                              : InkWell(
                                  onTap: () => _openReport(
                                    context,
                                    _cleanUrl(appointment.bloodtestreport_url!),
                                  ),
                                  child: Row(
                                    children: [
                                      const Icon(Icons.download,
                                          size: 16, color: Colors.blue),
                                      const SizedBox(width: 4),
                                      Flexible(
                                        child: Text(
                                          _cleanUrl(
                                              appointment.bloodtestreport!),
                                          style: const TextStyle(
                                            color: Colors.blue,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                          const SizedBox(height: 16),

                          // Other Test Report
                          const Text(
                            "Other Test Report",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 4),
                          appointment.othertestreport_url == null ||
                                  appointment.othertestreport_url!.isEmpty
                              ? const Text(
                                  "Not available",
                                  style: TextStyle(color: Colors.grey),
                                )
                              : InkWell(
                                  onTap: () {
                                    final cleanUrl = _cleanUrl(
                                        appointment.othertestreport_url!);
                                    _openReport(context, cleanUrl);
                                  },
                                  child: Row(
                                    children: [
                                      const Icon(Icons.download,
                                          size: 16, color: Colors.blue),
                                      const SizedBox(width: 4),
                                      Flexible(
                                        child: Text(
                                          _cleanUrl(
                                              appointment.othertestreport!),
                                          style: const TextStyle(
                                            color: Colors.blue,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                        ],
                      ),

                      10.toVSB,
                    ],
                  ))
            ],
          ),
        );
      },
    );
  }

  String _cleanUrl(String url) {
    return url.replaceAll(r'\', '');
  }

  void _openReport(BuildContext context, String url) {
    final cleanedUrl = _cleanUrl(url);
    final originalFileName = cleanedUrl.split('/').last;

    if (cleanedUrl.toLowerCase().endsWith('.pdf')) {
      PdfViewerDialog.show(context, cleanedUrl, originalFileName);
    } else {
      ImageViewerDialog.show(context, cleanedUrl, originalFileName);
    }
  }

  /*final originalFileName = cleanedUrl.split('/').last;

    // Get current date-time for file name
    final now = DateTime.now();
    final timestamp =
        DateFormat('yyyyMMdd_HHmmss').format(now); // e.g., 20250925_131045

    // Create unique file name with timestamp
    final fileName =
        '${originalFileName.split('.').first}_$timestamp.${originalFileName.split('.').last}';

    // Optional: organize by date folder (year-month-day)
    final dateFolder = DateFormat('yyyy-MM-dd').format(now);
    final directory =
        Directory.systemTemp; // You can replace with your preferred directory
    final folderPath = '${directory.path}/$dateFolder';
    await Directory(folderPath).create(recursive: true);

    final filePath = '$folderPath/$fileName';
    final file = File(filePath);

    // If file exists (unlikely with timestamp), delete to replace
    if (await file.exists()) {
      await file.delete();
    }

    if (cleanedUrl.toLowerCase().endsWith('.pdf')) {
      // Show PDF dialog
      PdfViewerDialog.show(
        context,
        cleanedUrl,
        fileName,
      );
    } else {
      // Download other files
      PdfViewerDialog.downloadPDF(context, cleanedUrl, fileName);
    }
  }*/
  String formatAppointmentDate(String rawDate) {
    try {
      final parsedDate = DateFormat("d MMMM, yyyy").parse(rawDate);
      return DateFormat("d MMM yyyy").format(parsedDate); // 16 Sep 2025
    } catch (e) {
      debugPrint("Date parsing failed: $rawDate, error: $e");
      return rawDate; // fallback
    }
  }
/*  String _cleanUrl(String url) {
    return url.replaceAll(r'\', '');
  }*/
/*  String _cleanUrl(String url) {
    return url.replaceAll(r'\', '');
  }*/
}
