import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:uyr_doctor/src/core/style/app_colors.dart';
import 'package:uyr_doctor/src/features/favorite_doctor/presentation/notifier/favorite_doctor_more_notifier.dart';
import 'package:uyr_doctor/src/features/favorite_doctor/presentation/notifier/favorite_doctor_notifier.dart';
import 'package:uyr_doctor/src/features/favorite_doctor/presentation/notifier/time_sloat_notifier.dart';

class StyledHorizontalDateSelector extends StatelessWidget {
  final Color? selectedColor;
  final int doctorId;

  const StyledHorizontalDateSelector({
    Key? key,
    this.selectedColor,
    required this.doctorId,
  }) : super(key: key);

  // ✅ Removed all internal state variables (selectedDate, displayText, etc.)

  Future<void> _showDatePicker(BuildContext context) async {
    // ✅ Read notifiers using context.read inside the method
    final moreNotifier = context.read<FavoriteDoctorMoreNotifier>();
    final DateTime now = DateTime.now();
    final DateTime lastSelectableDate = DateTime(now.year, now.month + 3, now.day);

    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: moreNotifier.selectedDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: lastSelectableDate,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: selectedColor ?? AppColors.primaryLightColor,
              onPrimary: Colors.white,
              surface: Colors.white,
              onSurface: Colors.black87,
            ),
            dialogBackgroundColor: Colors.white,
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      final timeSloatApi = context.read<TimeSloatApi>();
      final favDocNotifier = context.read<FavoriteDoctorNotifier>();
      await favDocNotifier.updateDate(picked, timeSloatApi, doctorId,context,isFromCalender: true);
      List<String> availableDates = timeSloatApi.response?.availableDates ?? [];
      int foundIndex = -1;
      for (int i = 0; i < availableDates.length; i++) {
        try {
          if (isSameDay(DateTime.parse(availableDates[i]), picked)) {
            foundIndex = i;
            break;
          }
        } catch (e) { continue; }
      }
      if (foundIndex != -1) {
        moreNotifier.selectDate(foundIndex, availableDates[foundIndex]);
      } else {
        moreNotifier.selectCustomDate(picked);
      }
    }
  }

  String _formatDateForDisplay(DateTime? date) {
    if (date == null) {
      // Provide a default display text if no date is selected
      DateTime now = DateTime.now();
      return "${_getMonthName(now.month)} ${now.day}, ${now.year}";
    }
    return "${_getMonthName(date.month)} ${date.day}, ${date.year}";
  }

  String _getMonthName(int month) {
    const months = [
      '', 'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];
    return months[month];
  }



  @override
  Widget build(BuildContext context) {
    // ✅ Watch the notifier. The widget will now rebuild whenever the notifier changes.
    final moreNotifier = context.watch<FavoriteDoctorMoreNotifier>();

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 0.0),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => _showDatePicker(context),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Flexible(
                  child: Text(
                    // ✅ Read the display text directly from the notifier's state.
                    _formatDateForDisplay(moreNotifier.selectedDate),
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
          const Spacer(),
          GestureDetector(
              onTap: () => _showDatePicker(context),
              child: const Icon(Icons.calendar_month, size: 20)
          ),
        ],
      ),
    );
  }
}