import 'package:dio/dio.dart';
import 'package:uyr_doctor/main.dart';
import 'package:uyr_doctor/src/core/network/error/exceptions.dart';
import 'package:uyr_doctor/src/core/network/web_service.dart';
import 'package:uyr_doctor/src/core/utils/constant/network_constant.dart';
import 'package:uyr_doctor/src/features/dashboard/appointment_list/data/data_sources/remote/abstract_get_appointment_list_api.dart';
import 'package:uyr_doctor/src/features/dashboard/appointment_list/domain/models/appointment_list_response_model.dart';
import 'package:uyr_doctor/src/features/dashboard/appointment_list/domain/models/latest_appointment_response_model.dart';
import 'package:uyr_doctor/src/shared/object_box_service.dart';

class GetAppointmentListImplApi extends AbstractGetAppointmentListApi {
  ApiService apiService;

  GetAppointmentListImplApi(this.apiService);

  @override
  Future<AppointmentListResponseModel> getAppointmentList(
      {required int pageNo, required String role,required String status}) async {
    try {
      final token = sl<ObjectBoxService>().getToken();

      if (token == null || token.isEmpty) {
        throw ServerException("No token found", 401);
      }
      final String endpoint = role == 'Nurse'
          ? getNurseAppointmentListApi(pageNo)
          : getAppointmentListApi(pageNo);
      final result = await apiService.post(
        endpoint,
        data: {
          'status':status
        },
        options: Options(headers: {
          'Authorization': 'Bearer $token',
        }),
      );

      if (result.data == null) {
        throw ServerException("Unknown Error", result.statusCode);
      }

      return AppointmentListResponseModel.fromJson(result.data);
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(e.toString(), null);
    }
  }

  @override
  Future<LatestAppointmentResponseModel> getLatestAppointmentData() async {
    try {
      final token = sl<ObjectBoxService>().getToken();

      if (token == null || token.isEmpty) {
        throw ServerException("No token found", 401);
      }

      final result = await apiService.get(
        getAppointmentFiveData(),
        options: Options(headers: {
          'Authorization': 'Bearer $token',
        }),
      );

      if (result.data == null) {
        throw ServerException("Unknown Error", result.statusCode);
      }

      return LatestAppointmentResponseModel.fromJson(result.data);
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(e.toString(), null);
    }
  }
}
