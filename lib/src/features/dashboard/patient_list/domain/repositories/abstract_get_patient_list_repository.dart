import 'package:dartz/dartz.dart';
import 'package:uyr_doctor/src/core/network/error/failures.dart';
import 'package:uyr_doctor/src/features/dashboard/patient_list/domain/models/delete_patient_response_model.dart';
import 'package:uyr_doctor/src/features/dashboard/patient_list/domain/models/doctor_appointment_list_detail_response.dart';
import 'package:uyr_doctor/src/features/dashboard/patient_list/domain/models/doctor_appointment_list_response_model.dart';
import 'package:uyr_doctor/src/features/dashboard/patient_list/domain/models/get_patient_list_response_model.dart';

abstract class AbstractGetPatientListRepository {
  Future<Either<Failure, GetPatientListResponse>> getPatientDetail(
      {required int pageNo,String ? keyword});

  Future<Either<Failure, DoctorAppointmentListResponseModel>>
      getDoctorAppointmentList({required int patientId});

  Future<Either<Failure, DoctorAppointmentListDetailResponseModel>>
      getDoctorAppointmentListDetail(
          {required int appointmentId, required String bookingFor});

  Future<Either<Failure, DeletePatientResponseModel>> deletePatient(
      {int? patientId});
}
