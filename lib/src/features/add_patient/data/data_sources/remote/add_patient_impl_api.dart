import 'package:dio/dio.dart';
import 'package:uyr_doctor/main.dart';
import 'package:uyr_doctor/src/core/network/error/exceptions.dart';
import 'package:uyr_doctor/src/core/network/web_service.dart';
import 'package:uyr_doctor/src/core/utils/constant/network_constant.dart';
import 'package:uyr_doctor/src/features/add_patient/data/data_sources/remote/abstract_add_patient_api.dart';
import 'package:uyr_doctor/src/features/add_patient/domain/models/add_patient_request_model.dart';
import 'package:uyr_doctor/src/features/add_patient/domain/models/add_patient_response_model.dart';
import 'package:uyr_doctor/src/features/add_patient/domain/models/get_patient_detail_response.dart';
import 'package:uyr_doctor/src/shared/object_box_service.dart';

class AddPatientImplApi extends AbstractAddPatientApi {
  ApiService apiService;

  AddPatientImplApi(this.apiService);

  @override
  Future<AddPatientResponseModel> addPatient(AddPatientRequestModel request) async {
    try {
      final token = sl<ObjectBoxService>().getToken();

      if (token == null || token.isEmpty) {
        throw ServerException("No token found", 401);
      }

      final response = await apiService.post(
        addPatientApi(), //endpoint method
        data: request.toFormData(),
        options: Options(
          contentType: 'multipart/form-data',
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );

      if (response.data == null) {
        throw ServerException("Unknown Error", response.statusCode);
      }

      return AddPatientResponseModel.fromJson(response.data);
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(e.toString(), null);
    }
  }

  @override
  Future<GetPatientDetailResponse> getPatient(int PatientId) async {
    try {
      final token = sl<ObjectBoxService>().getToken();

      if (token == null || token.isEmpty) {
        throw ServerException("No token found", 401);
      }
      // delete API endpoint
      final result = await apiService.get(
        getPatientDetailApi(PatientId),
        options: Options(headers: {
          'Authorization': 'Bearer $token',
        }),
      );

      if (result.data == null) {
        throw ServerException("Unknown Error", result.statusCode);
      }

      return GetPatientDetailResponse.fromJson(result.data);
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(e.toString(), null);
    }
  }

  @override
  Future<AddPatientResponseModel> updatePatient(int PatientId, AddPatientRequestModel request) async {
    try {
      final token = sl<ObjectBoxService>().getToken();

      if (token == null || token.isEmpty) {
        throw ServerException("No token found", 401);
      }

      final response = await apiService.post(
        editPatient(PatientId), //endpoint method
        data: request.toFormData(),
        options: Options(
          contentType: 'multipart/form-data',
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );

      if (response.data == null) {
        throw ServerException("Unknown Error", response.statusCode);
      }

      return AddPatientResponseModel.fromJson(response.data);
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(e.toString(), null);
    }
  }
}
