import 'package:dio/dio.dart';
import 'package:uyr_doctor/main.dart';
import 'package:uyr_doctor/src/core/network/error/exceptions.dart';
import 'package:uyr_doctor/src/core/network/web_service.dart';
import 'package:uyr_doctor/src/core/utils/constant/network_constant.dart';
import 'package:uyr_doctor/src/shared/data/data_sources/remote/abstract_get_user_api.dart';
import 'package:uyr_doctor/src/shared/domain/models/get_user_detail_response.dart';
import 'package:uyr_doctor/src/shared/object_box_service.dart';

class GetUserDetailImplApi extends AbstractGetUserApi {
  ApiService apiService = ApiService();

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
}
