import 'package:flutter/material.dart';
import 'package:uyr_doctor/main.dart';
import 'package:uyr_doctor/src/core/network/error/exceptions.dart';
import 'package:uyr_doctor/src/features/appointment/doctor/domain/models/Book_Appointment_Response.dart';
import 'package:uyr_doctor/src/features/appointment/doctor/domain/repositories/abstract_get_search_doctor_list_repository.dart';
import '../../../../../shared/domain/models/emergency_policy_response_model.dart';

class BookAppointmentNotifier extends ChangeNotifier {
  final AbstractGetSearchDoctorListRepository repository =
  sl<AbstractGetSearchDoctorListRepository>();

  /// Initialize all GlobalKeys once here
  final Map<String, GlobalKey<FormFieldState>> fieldKeys = {
    'patient': GlobalKey<FormFieldState>(),
    'specialty': GlobalKey<FormFieldState>(),
    'bookingType': GlobalKey<FormFieldState>(),
    'visitType': GlobalKey<FormFieldState>(),
    'medicalRecommendation': GlobalKey<FormFieldState>(),
    'otherReason': GlobalKey<FormFieldState>(),
    'medicalHistory': GlobalKey<FormFieldState>(),
    'medicalHistoryNone': GlobalKey<FormFieldState>(),
    'isEmergencyBooking': GlobalKey<FormFieldState>(),
    'otherDetails': GlobalKey<FormFieldState>(),
  };

  bool _isPolicyAccepted = false;

  bool get isPolicyAccepted => _isPolicyAccepted;

  int? _selectedBookingTypeId;
  int? get selectedBookingTypeId => _selectedBookingTypeId;

  EmergencyPolicyResponseModel? emergencyPolicyResponse;

  final bookingTypeMap = {
    'normal': '11', // backend sends "normal"
    'emergency': '12', // backend sends "emergency"
  };

  bool isLoading = false;
  BookAppointmentResponse? doctorListResponse;
  String? errorMessage;

  Future<void> bookAppointment(int doctorId, bool isFromNurse) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    final result = await repository.bookAppointment(
        doctorId: doctorId, isFromNurse: isFromNurse);

    result.fold(
          (failure) {
        errorMessage = failure.errorMessage;
      },
          (success) {
        doctorListResponse = success;
      },
    );

    isLoading = false;
    notifyListeners();
  }

  void updatePolicyAcceptedStatus(bool accepted) {
    _isPolicyAccepted = accepted;
    debugPrint("[NOTIFIER] _isPolicyAccepted: $_isPolicyAccepted");
    notifyListeners();
  }

  void updateBookingType(String newId) {
    _selectedBookingTypeId = int.tryParse(newId);
    notifyListeners();
  }

  Future<void> fetchAndShowEmergencyPolicy(BuildContext context) async {
    try {
      final policyData = await repository.getEmergencyBookingPolicy();

      policyData.fold(
            (failure) {
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("Error: ${failure.toString()}")),
            );
          }
        },
        (data) {
          if (context.mounted) {
            emergencyPolicyResponse = data;
          }
        },
      );
    } on ServerException catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Error fetching policy: ${e.message}")),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Unexpected error: $e")),
        );
      }
    }
  }

  void resetKeys() {
    fieldKeys.clear();
  }
}
