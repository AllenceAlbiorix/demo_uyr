import 'package:dartz/dartz.dart';
import 'package:uyr_doctor/src/core/network/error/failures.dart';
import 'package:uyr_doctor/src/features/add_patient/domain/models/add_patient_request_model.dart';
import 'package:uyr_doctor/src/features/add_patient/domain/models/add_patient_response_model.dart';
import 'package:uyr_doctor/src/features/add_patient/domain/models/get_patient_detail_response.dart';

abstract class AbstractAddPatientRepository {
  Future<Either<Failure, AddPatientResponseModel>> addPatient(
      AddPatientRequestModel requestModel);

  Future<Either<Failure, GetPatientDetailResponse>> getPatientDetail(
      int patientId);

  Future<Either<Failure, AddPatientResponseModel>> updatePatient(
      int patientId, AddPatientRequestModel requestModel);
}
