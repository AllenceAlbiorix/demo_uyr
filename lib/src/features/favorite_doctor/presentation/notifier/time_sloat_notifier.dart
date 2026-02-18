import 'package:flutter/cupertino.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:uyr_doctor/main.dart';
import 'package:uyr_doctor/src/features/favorite_doctor/domain/models/final_create_appointment_response.dart';
import 'package:uyr_doctor/src/features/favorite_doctor/domain/models/final_get_appointment_response_model.dart';
import 'package:uyr_doctor/src/features/favorite_doctor/domain/models/time_sloat_response_model.dart';
import 'package:uyr_doctor/src/features/favorite_doctor/domain/repositories/abstract_get_favorite_doctor_list_repository.dart';
import 'package:uyr_doctor/src/features/favorite_doctor/presentation/notifier/favorite_doctor_more_notifier.dart';

class TimeSloatApi extends ChangeNotifier {
  final AbstractGetFavoriteDoctorListReository repository =
      sl<AbstractGetFavoriteDoctorListReository>();

  bool isLoading = false;
  TimeSlotResponseModel? response;
  FinalCreateAppointmentResponse? createAppointmentResponse;
  List<String> listAllAppointmentDates=[];
  FinalGetAppointmentResponseModel? finalAppointmentDetails;
  String? errorMessage;

  // --- Fetch time slots ---
  Future<void> bookAppointment(int doctorId, DateTime date,FavoriteDoctorMoreNotifier moreNotifier) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    final formattedDate = formatDate(date);
    final result =
    await repository.timeSloat(doctorId: doctorId, date: formattedDate);
    int foundIndex = -1;
    result.fold(
          (failure) {
        errorMessage = failure.errorMessage;
      },
          (success) {
        response = success;
        final Set<String> combinedDatesStrings = {};
        if (success.availableDates != null) {
          combinedDatesStrings.addAll(success.availableDates!);
        }
        if (success.allAvailableDatesFromSelected != null) {
          combinedDatesStrings.addAll(success.allAvailableDatesFromSelected!);
        }

        if (combinedDatesStrings.isNotEmpty) {
          try {
            List<DateTime> dateTimeObjects = combinedDatesStrings
                .map((dateStr) => DateTime.parse(dateStr))
                .toList();
            dateTimeObjects.sort((a, b) => a.compareTo(b));
            listAllAppointmentDates =
                dateTimeObjects.map((dt) => dt.toIso8601String()).toList();
          } catch (e) {
            print("Error parsing or sorting dates in TimeSloatApi: $e");
            listAllAppointmentDates = combinedDatesStrings.toList();
          }
        } else {
          listAllAppointmentDates = []; // Empty list if no dates
        }


        for (int i = 0; i < listAllAppointmentDates.length; i++) {
          try {
            if (isSameDay(DateTime.parse(listAllAppointmentDates[i]), date)) {
              foundIndex = i;
              break;
            }
          } catch (e) { continue; }
        }
        if (foundIndex != -1) {
          moreNotifier.selectDate(foundIndex, listAllAppointmentDates[foundIndex]);
        }
      },
    );

    isLoading = false;
    notifyListeners();
  }
  // --- Create appointment API call ---
  Future<void> createAppointment(
    String appointmentDate,
    String appointmentTime,
    int doctorSuggestedId,
    int doctorId,
    String appointmentBookingType,
    String charges,
    String BookingFor,
  ) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    final result = await repository.finalCreateAppointment(
      appointmentDate: appointmentDate,
      appointmentTime: appointmentTime,
      doctorSuggestedId: doctorSuggestedId,
      doctorId: doctorId,
      appointmentBookingType: appointmentBookingType,
      charges: charges,
      BookingFor: BookingFor,
    );

    await result.fold(
      (failure) async {
        errorMessage = failure.errorMessage;
      },
      (success) async {
        createAppointmentResponse = success;

        if (createAppointmentResponse?.appointmentId != null) {
          await finalAppointmentDetail(
              createAppointmentResponse?.appointmentId ?? 0);
        }
      },
    );

    isLoading = false;
    notifyListeners();
  }

  Future<void> finalAppointmentDetail(int createAppointmentId) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    final result = await repository.getBookingData(
        createAppointmentId: createAppointmentId);

    result.fold(
      (failure) {
        errorMessage = failure.errorMessage;
      },
      (success) {
        finalAppointmentDetails = success;
      },
    );

    isLoading = false;
    notifyListeners();
  }

  String formatDate(DateTime date) {
    final weekDay = DateFormat('E').format(date); // Tue
    final month = DateFormat('MMM').format(date); // Sep
    final day = DateFormat('dd').format(date); // 16
    final year = DateFormat('yyyy').format(date); // 2025

    final offset = date.timeZoneOffset;
    final hours = offset.inHours.abs().toString().padLeft(2, '0');
    final minutes = (offset.inMinutes.abs() % 60).toString().padLeft(2, '0');

    final tz = 'GMT $hours$minutes (${date.timeZoneName})';

    return "$weekDay $month $day $year 00:00:00 $tz";
  }
}
