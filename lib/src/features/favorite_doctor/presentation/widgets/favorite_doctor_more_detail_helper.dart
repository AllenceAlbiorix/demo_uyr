import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:reactive_phone_form_field/reactive_phone_form_field.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:uyr_doctor/src/core/helper/AppValidations.dart';
import 'package:uyr_doctor/src/core/helper/extension.dart';
import 'package:uyr_doctor/src/core/style/app_colors.dart';
import 'package:uyr_doctor/src/core/translations/l10n.dart';
import 'package:uyr_doctor/src/features/favorite_doctor/presentation/notifier/favorite_doctor_more_notifier.dart';
import 'package:uyr_doctor/src/features/favorite_doctor/presentation/notifier/favorite_doctor_notifier.dart';
import 'package:uyr_doctor/src/features/favorite_doctor/presentation/pages/custom_calender.dart';
import 'package:uyr_doctor/src/shared/presentation/widgets/custom_textfrom_field.dart';
import 'package:uyr_doctor/src/shared/presentation/widgets/reactive_phone_field.dart';

import '../notifier/time_sloat_notifier.dart';

class FavoriteDoctorMoreDetailHelper {
  Widget buildInfoForm(BuildContext context) {
    final provider = context.read<FavoriteDoctorMoreNotifier>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 20.toVSB,
        /*CustomDivider(text: S.of(context).payers_information, isVisible: true),*/

        Text(
          S.of(context).payers_information,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
          overflow: TextOverflow.ellipsis, // ✅ Handle overflow
        ),
        20.toVSB,
        ReactiveForm(
          formGroup: provider.form, // ✅ Use notifier.formData
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: CustomReactiveTextField(
                      formControlName: 'First Name',
                      labelText: S.of(context).first_name_lbl,
                      validationMessages: {
                        ValidationMessage.required: (_) =>
                            AppValidations.firstNameRequired,
                      },
                      isRequired: true,
                      hintText: S.of(context).first_name_lbl,
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: CustomReactiveTextField(
                      formControlName: 'Last Name',
                      labelText: S.of(context).last_name_lbl,
                      validationMessages: {
                        ValidationMessage.required: (_) =>
                            AppValidations.lastNameRequired,
                      },
                      isRequired: true,
                      hintText: S.of(context).last_name_lbl,
                    ),
                  ),
                ],
              ),
              CustomReactiveTextField(
                formControlName: 'Email',
                labelText: S.of(context).email_lbl,
                validationMessages: {
                  ValidationMessage.required: (_) =>
                      AppValidations.emailRequired,
                  ValidationMessage.pattern: (_) =>
                      AppValidations.emailRequired,
                },
                isRequired: true,
                hintText: S.of(context).email_lbl,
              ),
             /* Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 4,
                    child: SizedBox(
                      height: 48,
                      child: Container(
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: AppColors.inputBorderColor,
                            width: 1,
                          ),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Consumer<FavoriteDoctorMoreNotifier>(
                          builder: (context, notifier, _) {
                            return CountryCodePicker(
                              key: ValueKey(provider
                                  .countryCode), // 👈 forces rebuild when code changes
                              onChanged: (country) {
                                provider.updateCountryCode(
                                    country.dialCode ?? "+1");
                              },
                              initialSelection: notifier
                                  .countryCode, // 👈 must be "+91" style
                              favorite: [
                                '+91',
                                '+1'
                              ], // better use codes you expect
                              showCountryOnly: false,
                              showOnlyCountryWhenClosed: false,
                              alignLeft: false,
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                  10.horizontalSpace,
                  Expanded(
                    flex: 6,
                    child: CustomReactiveTextField(
                      formControlName: 'Phone no',
                      labelText: S.of(context).phone_no_lbl,
                      validationMessages: {
                        ValidationMessage.required: (_) =>
                            AppValidations.phoneRequired,
                        'invalidPhone': (_) => AppValidations.EnterValidPhoneNo,
                      },
                      onChanged: (value) {
                        final dialCode = provider.countryCode;
                        final control = provider.form.control('Phone no');
                        *//*       final isValid =
                            CountryUtils.validatePhoneNumber(value, dialCode);
                        if (isValid) {
                          control.removeError('invalidPhone');
                        } else {
                          control.setErrors({'invalidPhone': true});
                        }*//*
                      },
                      isRequired: true,
                      hintText: S.of(context).phone_no_lbl,
                      keyboardType: TextInputType.number,
                    ),
                  ),
                ],
              ),*/

              ReactivePhoneField(
                control: provider.form.control('Phone no') as FormControl<PhoneNumber>,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget buildDatePicker(
    BuildContext context,
    FavoriteDoctorNotifier provider,
    int doctorId,
  ) {
    final monthName = DateFormat.MMMM().format(provider.currentMonth);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Schedules',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onPrimary,
                fontWeight: FontWeight.bold,
              ),
        ),
        GestureDetector(
          onTap: () async {
            final picked = await showDatePicker(
              context: context,
              initialDate: provider.selectedDate,
              // ✅ bind to notifier
              firstDate: DateTime.now(),
              lastDate: DateTime(2100),
              builder: (context, child) {
                return Theme(
                  data: Theme.of(context).copyWith(
                    colorScheme: ColorScheme.light(
                      primary: AppColors.primaryLightColor,
                      onPrimary: Colors.white,
                      onSurface: AppColors.primaryTextColor,
                    ),
                    dialogBackgroundColor: Colors.white,
                  ),
                  child: child!,
                );
              },
            );

            if (picked != null) {
              final timeSloatApi = context.read<TimeSloatApi>();
             await  provider.updateDate(
                  picked, timeSloatApi, doctorId,context); // ✅ updates notifier
            }
          },
          child: Row(
            children: [
              Text(
                monthName,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Theme.of(context).colorScheme.onPrimary,
                    ),
              ),
              10.toHSB,
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.grey.shade300,
                    width: 1,
                  ),
                ),
                child: Icon(
                  Icons.arrow_forward_ios,
                  size: 16,
                  color: AppColors.primaryLightColor,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget buildHorizontalDateView(
    BuildContext context,
    FavoriteDoctorNotifier provider,
    int doctorId, // pass doctorId to call API
  ) {
    final today = DateTime.now();
    final dates = List.generate(
      31,
      (index) => DateTime(
          provider.currentMonth.year, provider.currentMonth.month, index + 1),
    );

    final timeSloatApi = context.read<TimeSloatApi>();

    return SizedBox(
      height: context.mSize.height * 0.1,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: dates.length,
        itemBuilder: (context, index) {
          final date = dates[index];

          final isPast =
              date.isBefore(DateTime(today.year, today.month, today.day));
          final isSelected = date.day == provider.selectedDate.day &&
              date.month == provider.selectedDate.month &&
              date.year == provider.selectedDate.year;

          return GestureDetector(
            onTap: isPast
                ? null // disable tap
                : () async {
                    provider.updateSelectedDate(date);
                    await provider.updateDate(date, timeSloatApi, doctorId,context);
                  },
            child: Container(
              width: context.mSize.width * 0.15,
              margin: const EdgeInsets.only(right: 10),
              decoration: BoxDecoration(
                border: Border.all(
                  color:
                      isSelected ? AppColors.transparent : Colors.grey.shade300,
                ),
                borderRadius: BorderRadius.circular(12),
                color: isPast
                    ? Colors.grey.shade200 // greyed out
                    : isSelected
                        ? AppColors.primaryLightColor
                        : Colors.white,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    date.day.toString(),
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: isPast
                              ? Colors.grey
                              : isSelected
                                  ? AppColors.white
                                  : Theme.of(context).colorScheme.onPrimary,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  Text(
                    DateFormat.E().format(date),
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: isPast
                              ? Colors.grey
                              : isSelected
                                  ? AppColors.white
                                  : AppColors.secondaryTextColour,
                        ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget buildHorizontalTimeView(
    BuildContext context,
    FavoriteDoctorNotifier provider,
  ) {

    return Consumer<TimeSloatApi>(
      builder: (context, timeSloatApi, _) {
        final timeSlots =
            timeSloatApi.response?.bookslot ?? []; // List<Map<String,dynamic>>

        if (timeSloatApi.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (timeSlots.isEmpty) {
          return Center(
            child: Text(
              S.of(context).no_slots_available,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.secondaryTextColour,
                  ),
            ),
          );
        }

        return LayoutBuilder(
          builder: (context, constraints) {
            // ✅ Calculate width for 4 items per row with spacing
            double availableWidth = constraints.maxWidth;
            double spacing = 10.0;
            double itemWidth = (availableWidth - (3 * spacing)) / 3; // 4 items per row
            return Wrap(
              spacing: spacing, // ✅ Horizontal spacing between items
              runSpacing: 8.0, // ✅ Vertical spacing between rows
              children: timeSlots.map<Widget>((slotData) {
                final slotMap = slotData as Map<String, dynamic>;
                final slot = slotMap['time'] ?? ''; // "2:00 PM"
                final isSelected = provider.selectedTime == slot;
                final isDisabled = slotMap['status'] == true; // ✅ check status

                return GestureDetector(
                  onTap: isDisabled
                      ? null // ✅ disable tap
                      : () {
                    provider.updateSelectedTime(slot);
                  },
                  child: Container(
                    width: itemWidth, // ✅ Fixed width for 4 items per row
                    height: context.mSize.width * 0.08, // ✅ Keep same height
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: isDisabled
                          ? Colors.grey.withAlpha(20) // ✅ greyed out bg
                          : (isSelected
                          ? AppColors.primaryLightColor
                          : Colors.green.withAlpha(40)),
                    ),
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: Text(
                          slot.toString(),
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontSize: 12,
                            color: isDisabled
                                ? Colors.black.withAlpha(35) // ✅ grey text for disabled
                                : (isSelected
                                ? AppColors.white
                                : AppColors.secondaryTextColour),
                          ),
                          overflow: TextOverflow.visible, // ✅ Handle text overflow
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            );
          },
        );

      },
    );
  }


  Widget compactTimeSlotHeader({
    String title = "Choose Time Slot",
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,

        children: [
          // ✅ Title
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 16,
              color: Colors.black87,
            ),
          ),
         Spacer(),
          // ✅ Legend row
          Row(
            children: [
              _compactLegendItem(Colors.green, "Available"),
              const SizedBox(width: 10),
              _compactLegendItem(Colors.grey.withAlpha(50), "Unavailable"),
            ],
          ),
        ],
      ),
    );
  }

  Widget _compactLegendItem(Color color, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: TextStyle(
            fontSize: 8,
            color: Colors.grey[600],
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  DateTime? selectedDate;

  Widget buildNextAvailableTimeSloat(BuildContext context,int doctorId,
      final ScrollController scrollController,
      {required Function(DateTime selectedDate) onDateSelected,final double scrollAmount = 58.0}) {
    final favDocNotifier = context.read<FavoriteDoctorNotifier>();


    return Consumer<TimeSloatApi>(
      builder: (context, timeSloatApi, _) {
        final dates = timeSloatApi.listAllAppointmentDates ?? [];
        double availableWidth = MediaQuery.of(context).size.width;
        double itemWidth = (availableWidth) / 8.5;
        bool isSelected = selectedDate != null && isSameDay(selectedDate!, DateTime.now());


        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
          /*  CustomDivider(
              text: "Choose Date and Time",
              isVisible: true,
            ),*/

           // 10.verticalSpace,
            /*Container(
              padding: EdgeInsets.all(8.0),

              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 8),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade300),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: DropdownButton<String>(
                      value: 'September 2023',
                      items: <String>['September 2023'].map((String value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Text(value),
                        );
                      }).toList(),
                      style: Theme.of(context)
                          .textTheme
                          .labelSmall
                          ?.copyWith(color: AppColors.secondaryTextColour),
                      onChanged: (_) {},
                      underline: SizedBox.shrink()
                    ),
                  ),
                 Spacer(),
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade300),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: IconButton(
                        icon: Icon(Icons.arrow_back_ios_rounded),
                        iconSize: 16,
                        onPressed: () {},
                      ),
                    ),
                  ),
                  SizedBox(width: 8.0),
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade300),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: IconButton(
                      iconSize: 16,
                      icon: Icon(Icons.arrow_forward_ios_rounded),
                      onPressed: () {},
                    ),
                  ),
                ],
              ),
            ),*/
            10.verticalSpace,
            StyledHorizontalDateSelector(
                        doctorId: doctorId,
            ),

            Padding(
              padding: const EdgeInsets.all(0.0),
              child: dates.isNotEmpty
                  ? SizedBox(
                height: 120,
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        double newOffset = (scrollController.offset - scrollAmount).clamp(0.0, scrollController.position.maxScrollExtent);
                        scrollController.animateTo(newOffset, duration: Duration(milliseconds: 300), curve: Curves.easeOut);
                      },
                      child: Icon(Icons.keyboard_arrow_left),
                    ),
                    Expanded(
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: dates.length,
                        controller: scrollController,
                        itemBuilder: (context, index) {
                          String dateString = dates[index];
                          // ✅ Consumer now just rebuilds this specific chip when state changes
                          return Consumer<FavoriteDoctorMoreNotifier>(
                            builder: (BuildContext context, moreNotifier, Widget? child) {
                              bool isSelected = moreNotifier.selectedDate != null &&
                                  isSameDay(DateTime.parse(dateString), moreNotifier.selectedDate!);

                              return GestureDetector(
                                onTap: () async {
                                  DateTime tappedDate = DateTime.parse(dateString);
                                  moreNotifier.selectDate(index, dateString);
                                  await favDocNotifier.updateDate(tappedDate, timeSloatApi, doctorId,context,isFromCalender: true);
                                  onDateSelected(tappedDate);
                                },
                                child: Padding( // Added Padding for spacing between items
                                  padding: const EdgeInsets.symmetric(horizontal: 4.0), // Adjust spacing
                                  child: AnimatedContainer(
                                    duration: Duration(milliseconds: 200),
                                    width: 50, // Set a fixed width for items or use other sizing logic
                                    // height is determined by the SizedBox containing the ListView
                                    decoration: BoxDecoration(
                                      color: Colors.blueAccent.withAlpha(20),
                                      borderRadius: BorderRadius.circular(100),
                                    ),
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        SizedBox(height: 6),
                                        Text(
                                          _getMonthName(DateTime.parse(dateString).month).substring(0, 3),
                                          style: TextStyle(
                                            fontSize: 11,
                                            color: isSelected ? Colors.black : Colors.grey[600],
                                            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        SizedBox(height: 4),
                                        Container(
                                          padding: EdgeInsets.all(8),
                                          height: 30,
                                          width: 30,
                                          decoration: BoxDecoration(
                                            color: isSelected ? AppColors.primaryLightColor : Colors.grey.withAlpha(30),
                                            borderRadius: BorderRadius.circular(50),
                                          ),
                                          child: Center(
                                            child: Text(
                                              DateTime.parse(dateString).day.toString(),
                                              style: TextStyle(
                                                fontSize: 10,
                                                color: isSelected
                                                    ? Colors.white
                                                    : Colors.black87,
                                                fontWeight: FontWeight.normal, // Simplified fontWeight logic
                                              ),
                                            ),
                                          ),
                                        ),
                                        SizedBox(height: 6),
                                        Text(
                                          _getDayName(DateTime.parse(dateString)),
                                          style: TextStyle(
                                            fontSize: 11,
                                            color: isSelected ? Colors.black : Colors.grey[600],
                                            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        SizedBox(height: 6),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            },
                          );
                        },
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        double newOffset = (scrollController.offset + scrollAmount).clamp(0.0, scrollController.position.maxScrollExtent);
                        scrollController.animateTo(newOffset, duration: Duration(milliseconds: 300), curve: Curves.easeOut);
                      },
                      child: Icon(Icons.keyboard_arrow_right),
                    ),
                  ],
                ),
              )
                  : Center(
                child: Text(
                  S.of(context).no_slots_available,
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.copyWith(color: AppColors.secondaryTextColour),
                ),
              ),),
            /*Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: BorderSide.none,
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: dates.isNotEmpty
                    ? Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: dates.map((date) {
                          return Container(
                            width: (MediaQuery.of(context).size.width - 50) / 5,
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.green),
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  rerunDay(date),
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleSmall
                                      ?.copyWith(
                                          color: AppColors.secondaryTextColour),
                                ),
                                Text(
                                  rerunDateDay(date),
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleLarge
                                      ?.copyWith(
                                          color: AppColors.secondaryTextColour),
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                      )
                    : Center(
                        child: Text(
                          S.of(context).no_slots_available,
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(color: AppColors.secondaryTextColour),
                        ),
                      ),
              ),
            ),*/
          ],
        );
      },
    );
  }

  String _getDayName(DateTime date) {
    const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return days[date.weekday - 1];
  }

  String _getMonthName(int month) {
    const months = [
      '', 'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];
    return months[month];
  }
  DateTime selectedMonth = DateTime.now(); // default month/year

  Widget buildCompactCalendar(BuildContext context, void Function(DateTime) onDateSelected) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
      padding: EdgeInsets.all(8.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: TableCalendar<dynamic>(
        firstDay: DateTime.utc(2020, 1, 1),
        lastDay: DateTime.utc(2030, 12, 31),
        focusedDay: selectedMonth,
        currentDay: DateTime.now(),
        //selectedDayPredicate: (day) => isSameDay(selectedDay, day),
        onDaySelected: (selectedDay, focusedDay) {
          selectedDay = selectedDay;
          selectedMonth = focusedDay;
          onDateSelected(selectedDay);
        },

        // Compact settings
        rowHeight: 35, // Reduced row height
        daysOfWeekHeight: 25, // Reduced header height

        calendarStyle: CalendarStyle(
          cellMargin: EdgeInsets.all(2), // Smaller cell margins
          todayDecoration: BoxDecoration(
            color: AppColors.primaryLightColor.withOpacity(0.3),
            shape: BoxShape.circle,
          ),
          selectedDecoration: BoxDecoration(
            color: AppColors.primaryLightColor,
            shape: BoxShape.circle,
          ),
          defaultTextStyle: TextStyle(fontSize: 12), // Smaller text
          weekendTextStyle: TextStyle(fontSize: 12, color: Colors.red.shade400),
          selectedTextStyle: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.white),
          todayTextStyle: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.primaryLightColor),
          outsideDaysVisible: false,
        ),

        headerStyle: HeaderStyle(
          formatButtonVisible: false,
          titleCentered: true,
          headerPadding: EdgeInsets.symmetric(vertical: 4),
          titleTextStyle: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
          leftChevronIcon: Icon(Icons.chevron_left, size: 18, color: AppColors.primaryLightColor),
          rightChevronIcon: Icon(Icons.chevron_right, size: 18, color: AppColors.primaryLightColor),
        ),

        daysOfWeekStyle: DaysOfWeekStyle(
          weekdayStyle: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: Colors.black54),
          weekendStyle: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: Colors.red.shade400),
        ),
      ),
    );
  }

  Future<DateTime?> _showCustomMonthPicker(BuildContext context) async {
    final List<String> months = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];
    int selectedYear = selectedMonth.year;
    int selectedMonthIndex = selectedMonth.month - 1;

    return showDialog<DateTime>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Select Month and Year'),
          content: StatefulBuilder(
            builder: (context, setState) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  DropdownButton<int>(
                    value: selectedMonthIndex,
                    items: List.generate(12, (index) => index)
                        .map((index) => DropdownMenuItem(
                      value: index,
                      child: Text(months[index]),
                    ))
                        .toList(),
                    onChanged: (value) {
                      setState(() {
                        selectedMonthIndex = value!;
                      });
                    },
                  ),
                  SizedBox(height: 16),
                  DropdownButton<int>(
                    value: selectedYear,
                    items: List.generate(101, (index) => 2000 + index)
                        .map((year) => DropdownMenuItem(
                      value: year,
                      child: Text(year.toString()),
                    ))
                        .toList(),
                    onChanged: (value) {
                      setState(() {
                        selectedYear = value!;
                      });
                    },
                  ),
                ],
              );
            },
          ),
          actions: [
            TextButton(
              child: Text('Cancel'),
              onPressed: () => Navigator.of(context).pop(),
            ),
            TextButton(
              child: Text('OK'),
              onPressed: () {
                Navigator.of(context).pop(DateTime(selectedYear, selectedMonthIndex + 1));
              },
            ),
          ],
        );
      },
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
        10.toVSB, // Add vertical spacing after each row
      ],
    );
  }

  String formatDate(String dateStr) {
    try {
      final date = DateTime.parse(dateStr);
      return DateFormat("E, d MMM yyyy").format(date);
      // E = short weekday (Sat), d = day, MMM = short month (Sept), yyyy = year
    } catch (e) {
      return dateStr; // fallback if parsing fails
    }
  }

  String rerunDay(String dateStr) {
    try {
      final date = DateTime.parse(dateStr);
      return DateFormat("E").format(date);
      // E = short weekday (Sat), d = day, MMM = short month (Sept), yyyy = year
    } catch (e) {
      return dateStr; // fallback if parsing fails
    }
  }

  String rerunDateDay(String dateStr) {
    try {
      final date = DateTime.parse(dateStr);
      return DateFormat("d").format(date);
      // E = short weekday (Sat), d = day, MMM = short month (Sept), yyyy = year
    } catch (e) {
      return dateStr; // fallback if parsing fails
    }
  }
}
