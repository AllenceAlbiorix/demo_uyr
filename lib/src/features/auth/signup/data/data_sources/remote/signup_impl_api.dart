import 'package:dio/dio.dart';
import 'package:uyr_doctor/src/core/helper/helper.dart';
import 'package:uyr_doctor/src/core/network/error/exceptions.dart';
import 'package:uyr_doctor/src/core/network/web_service.dart';
import 'package:uyr_doctor/src/core/utils/constant/network_constant.dart';
import 'package:uyr_doctor/src/features/auth/signup/data/data_sources/remote/abstract_signup_api.dart';
import 'package:uyr_doctor/src/features/auth/signup/domain/models/sign_up_request_model.dart';
import 'package:uyr_doctor/src/features/auth/signup/domain/models/sign_up_response_model.dart';

class SignupImplApi extends AbstractSignupApi {
  ApiService apiService;

  SignupImplApi(this.apiService);

  @override
  Future<SignUpResponseModel> signup(SignUpRequestModel request) async {
    try {
      final result = await apiService.post(
        postSignUpApi(),
        data: request.toJson(),
        options: Options(headers: Helper.getHeaders(), followRedirects: false),
      );

      if (result.data == null) {
        throw ServerException("Unknown Error", result.statusCode);
      }

      return SignUpResponseModel.fromJson(result.data);
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(e.toString(), null);
    }
  }

  @override
  Future<SignUpResponseModel> forgotPassword(String email) async {
    try {
      final result = await apiService.post(
        postForgetPasswordApi(),
        data: {"email": email},
        options: Options(headers: Helper.getHeaders()),
      );

      if (result.data == null) {
        throw ServerException("Unknown Error", result.statusCode);
      }

      return SignUpResponseModel.fromJson(result.data);
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(e.toString(), null);
    }
  }
}
