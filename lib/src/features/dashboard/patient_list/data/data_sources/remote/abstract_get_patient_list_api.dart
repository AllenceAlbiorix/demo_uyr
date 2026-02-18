import 'package:uyr_doctor/src/features/dashboard/patient_list/domain/models/delete_patient_response_model.dart';
import 'package:uyr_doctor/src/features/dashboard/patient_list/domain/models/doctor_appointment_list_detail_response.dart';
import 'package:uyr_doctor/src/features/dashboard/patient_list/domain/models/doctor_appointment_list_response_model.dart';
import 'package:uyr_doctor/src/features/dashboard/patient_list/domain/models/get_patient_list_response_model.dart';

abstract class AbstractGetPatientListApi {
  Future<GetPatientListResponse> getPatientListDetail({required int pageNo,String? keyword});

  Future<DoctorAppointmentListResponseModel> getDoctorAppointmentList(
      {required int patientId});

  Future<DoctorAppointmentListDetailResponseModel>
      getDoctorAppointmentListDetail(
          {required int appointmentId, required String bookingFor});

  Future<DeletePatientResponseModel> deletePatient({required int patientId});
}
