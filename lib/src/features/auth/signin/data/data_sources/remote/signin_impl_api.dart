import 'package:dio/dio.dart';
import 'package:uyr_doctor/src/core/helper/helper.dart';
import 'package:uyr_doctor/src/core/network/error/exceptions.dart';
import 'package:uyr_doctor/src/core/network/web_service.dart';
import 'package:uyr_doctor/src/core/utils/constant/network_constant.dart';
import 'package:uyr_doctor/src/features/auth/signin/domain/models/signIn_request_model.dart';
import 'package:uyr_doctor/src/features/auth/signin/domain/models/signIn_response_model.dart';

import 'abstract_signin_api.dart';

class SigninImplApi extends AbstractSigninApi {
  ApiService apiService;

  SigninImplApi(this.apiService);

  @override
  Future<SignInResponse> signIn(SignInRequest request) async {
    try {
      final result = await apiService.post(
        postSignInApi(),
        data: request.toJson(),
        options: Options(
            headers: Helper.getHeaders(),
            validateStatus: (status) => true),
      );

      if (result.data == null) {
        throw ServerException("Unknown Error", result.statusCode);
      }

      return SignInResponse.fromJson(result.data);
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(e.toString(), null);
    }
  }
}
