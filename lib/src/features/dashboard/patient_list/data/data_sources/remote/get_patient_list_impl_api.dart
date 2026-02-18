import 'package:dio/dio.dart';
import 'package:uyr_doctor/main.dart';
import 'package:uyr_doctor/src/core/network/error/exceptions.dart';
import 'package:uyr_doctor/src/core/network/web_service.dart';
import 'package:uyr_doctor/src/core/utils/constant/network_constant.dart';
import 'package:uyr_doctor/src/features/dashboard/patient_list/data/data_sources/remote/abstract_get_patient_list_api.dart';
import 'package:uyr_doctor/src/features/dashboard/patient_list/domain/models/delete_patient_response_model.dart';
import 'package:uyr_doctor/src/features/dashboard/patient_list/domain/models/doctor_appointment_list_detail_response.dart';
import 'package:uyr_doctor/src/features/dashboard/patient_list/domain/models/doctor_appointment_list_response_model.dart';
import 'package:uyr_doctor/src/features/dashboard/patient_list/domain/models/get_patient_list_response_model.dart';
import 'package:uyr_doctor/src/shared/object_box_service.dart';

class GetPatientListImplApi extends AbstractGetPatientListApi {
  ApiService apiService;

  GetPatientListImplApi(this.apiService);

  @override
  Future<GetPatientListResponse> getPatientListDetail(
      {required int pageNo,String? keyword}) async {
    try {
      final token = sl<ObjectBoxService>().getToken();

      if (token == null || token.isEmpty) {
        throw ServerException("No token found", 401);
      }

      final result = await apiService.get(
        getPatientListApi(),
        queryParams: {
          'pageNo': pageNo,
          'keyword': keyword
        },
        options: Options(headers: {
          'Authorization': 'Bearer $token',
        }),
      );

      if (result.data == null) {
        throw ServerException("Unknown Error", result.statusCode);
      }

      return GetPatientListResponse.fromJson(result.data);
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(e.toString(), null);
    }
  }

  @override
  Future<DoctorAppointmentListResponseModel> getDoctorAppointmentList(
      {required int patientId}) async {
    try {
      final token = sl<ObjectBoxService>().getToken();

      if (token == null || token.isEmpty) {
        throw ServerException("No token found", 401);
      }

      final result = await apiService.get(
        getDoctorAppointmentListApi(patientId),
        options: Options(headers: {
          'Authorization': 'Bearer $token',
        }),
      );

      if (result.data == null) {
        throw ServerException("Unknown Error", result.statusCode);
      }

      return DoctorAppointmentListResponseModel.fromJson(result.data);
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(e.toString(), null);
    }
  }

  @override
  Future<DoctorAppointmentListDetailResponseModel>
      getDoctorAppointmentListDetail(
          {required int appointmentId, required String bookingFor}) async {
    try {
      final token = sl<ObjectBoxService>().getToken();

      if (token == null || token.isEmpty) {
        throw ServerException("No token found", 401);
      }

      final result = await apiService.get(
        getDoctorAppointmentListDetailApi(appointmentId, bookingFor),
        options: Options(headers: {
          'Authorization': 'Bearer $token',
        }),
      );

      if (result.data == null) {
        throw ServerException("Unknown Error", result.statusCode);
      }

      return DoctorAppointmentListDetailResponseModel.fromJson(result.data);
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(e.toString(), null);
    }
  }

  @override
  Future<DeletePatientResponseModel> deletePatient({int? patientId}) async {
    try {
      final token = sl<ObjectBoxService>().getToken();

      if (token == null || token.isEmpty) {
        throw ServerException("No token found", 401);
      }

      final result = await apiService.delete(
        DeletePatientListItemApi(patientId), // 🔹 Your delete API endpoint
        options: Options(headers: {
          'Authorization': 'Bearer $token',
        }),
      );

      if (result.data == null) {
        throw ServerException("Unknown Error", result.statusCode);
      }

      return DeletePatientResponseModel.fromJson(result.data);
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(e.toString(), null);
    }
  }

/*

  GetUserDetailImplApi(this.apiService);

  @override
  Future<GetUserDetailResponse> getUserDetail() async {
    try {
      final token = sl<ObjectBoxService>().getToken();

      if (token == null || token.isEmpty) {
        throw ServerException("No token found", 401);
      }

      final result = await apiService.get(
        getUserApi(),
        options: Options(headers: {
          'Authorization': 'Bearer $token',
        }),
      );

      if (result.data == null) {
        throw ServerException("Unknown Error", result.statusCode);
      }

      return GetUserDetailResponse.fromJson(result.data);
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(e.toString(), null);
    }
  }
*/
}
