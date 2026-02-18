import 'package:dio/dio.dart';
import 'package:uyr_doctor/src/core/helper/helper.dart';
import 'package:uyr_doctor/src/core/network/error/exceptions.dart';
import 'package:uyr_doctor/src/core/network/web_service.dart';
import 'package:uyr_doctor/src/core/utils/constant/network_constant.dart';
import 'package:uyr_doctor/src/features/auth/reset_password/domain/models/reset-password_model.dart';

import 'abstract_reset_password_api.dart';

class ResetPasswordImplApi extends AbstractResetPasswordApi {
  ApiService apiService;

  ResetPasswordImplApi(this.apiService);


  @override
  Future<ResetPasswordResponse> resetPassword(String Password, String ConfirmPassword, String resetPasswordKey) async {
    try {
      final result = await apiService.post(
        resetPasswordApi(),
        data: {"password": Password, "password_confirmation": ConfirmPassword,"key":resetPasswordKey},
        options: Options(headers: Helper.getHeaders()),
      );

      if (result.data == null) {
        throw ServerException("Unknown Error", result.statusCode);
      }

      return ResetPasswordResponse.fromJson(result.data);
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(e.toString(), null);
    }
  }

 /* @override
  Future<ResetPasswordResponse> resetPassword(ResetPasswordRequest request) async {
    try {
      final result = await apiService.post(
        "", // Assuming you'll create this function
        data: request.toJson(),
        options: Options(
            headers: Helper.getHeaders(),
            validateStatus: (status) => true),
      );

      if (result.data == null) {
        throw ServerException("Unknown Error", result.statusCode);
      }

     *//* return ResetPasswordResponse.fromJson(result.data);*//*
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(e.toString(), null);
    }
  }*/
}
