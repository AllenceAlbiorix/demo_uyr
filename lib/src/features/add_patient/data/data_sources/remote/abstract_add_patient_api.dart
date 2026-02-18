import 'package:uyr_doctor/src/features/add_patient/domain/models/add_patient_request_model.dart';
import 'package:uyr_doctor/src/features/add_patient/domain/models/add_patient_response_model.dart';
import 'package:uyr_doctor/src/features/add_patient/domain/models/get_patient_detail_response.dart';

abstract class AbstractAddPatientApi{
  Future<AddPatientResponseModel> addPatient(AddPatientRequestModel request);
  Future<GetPatientDetailResponse> getPatient(int PatientId);
  Future<AddPatientResponseModel> updatePatient(int PatientId,AddPatientRequestModel request);
}
