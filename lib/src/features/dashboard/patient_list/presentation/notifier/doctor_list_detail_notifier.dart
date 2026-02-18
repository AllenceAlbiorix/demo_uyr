import 'package:flutter/cupertino.dart';
import 'package:uyr_doctor/main.dart';
import 'package:uyr_doctor/src/features/dashboard/patient_list/domain/models/doctor_appointment_list_detail_response.dart';
import 'package:uyr_doctor/src/features/dashboard/patient_list/domain/repositories/abstract_get_patient_list_repository.dart';

class DoctorListDetailNotifier extends ChangeNotifier {
  final AbstractGetPatientListRepository repository =
      sl<AbstractGetPatientListRepository>();

  bool isLoading = false;
  String? errorMessage;
  DoctorAppointmentListDetailResponseModel? doctorDetailResponse;

  Future<void> fetchDoctorDetail(int appointmentId, String bookingFor) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();
    final bookingType =
        (bookingFor == "nurse") ? "getnurseData" : "getdoctorData";
    final result = await repository.getDoctorAppointmentListDetail(
      appointmentId: appointmentId, bookingFor: bookingType);

    result.fold(
      (failure) {
        errorMessage = failure.errorMessage;
      },
      (response) {
        doctorDetailResponse = response;
      },
    );

    isLoading = false;
    notifyListeners();
  }
}
