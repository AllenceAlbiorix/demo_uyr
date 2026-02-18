import 'dart:convert';
import 'package:cross_file/cross_file.dart'; // XFile
import 'package:dio/dio.dart';
import 'package:uyr_doctor/main.dart';
import 'package:uyr_doctor/src/core/network/error/exceptions.dart';
import 'package:uyr_doctor/src/core/network/web_service.dart';
import 'package:uyr_doctor/src/core/utils/constant/network_constant.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/data/data_sources/remote/abstract_profile_api.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/domain/models/request_models/careers_request_model.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/domain/models/request_models/change_password_request_model.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/domain/models/request_models/contact_us_request_model.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/domain/models/request_models/edit_profile_request_model.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/domain/models/response_models/LogoutResponse.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/domain/models/response_models/about_us_response.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/domain/models/response_models/change_password_response_model.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/domain/models/response_models/edit_profile_response_model.dart';
import 'package:uyr_doctor/src/shared/object_box_service.dart';

class ProfileImplApi extends AbstractProfileApi {
  ApiService apiService;

  ProfileImplApi(this.apiService);

  @override
  Future<LogoutResponse> logoutUser() async {
    try {
      final token = sl<ObjectBoxService>().getToken();

      final result = await apiService.post(
        logoutApi(),
        options: Options(headers: {
          'Authorization': 'Bearer $token',
        }),
      );

      if (result.data == null) {
        throw ServerException("Unknown Error", result.statusCode);
      }

      return LogoutResponse.fromJson(result.data);
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(e.toString(), null);
    }
  }

  @override
  Future<AboutUsResponse> aboutUs() async {
    try {

      final result = await apiService.get(
        aboutUSApi(),
        options: Options()
      );

      if (result.data == null) {
        throw ServerException("Unknown Error", result.statusCode);
      }

      return AboutUsResponse.fromJson(result.data);
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(e.toString(), null);
    }
  }
  @override
  Future<EditProfileResponseModel> editProfile(
      editProfileRequestModel request) async {
    try {
      final token = sl<ObjectBoxService>().getToken();

      final result = await apiService.post(
        PostEditProfileApi(),
        data: request.toJson(),
        options: Options(headers: {
          'Authorization': 'Bearer $token',
        }),
      );

      if (result.data == null) {
        throw ServerException("Unknown Error", result.statusCode);
      }

      return EditProfileResponseModel.fromJson(result.data);
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(e.toString(), null);
    }
  }

  @override
  Future<ChangePasswordResponseModel> changePassword(
      ChangePasswordRequestModel request,
      {required int userId}) async {
    try {
      final token = sl<ObjectBoxService>().getToken();

      final result = await apiService.post(
        ChangePasswordApi(userId),
        data: request.toJson(),
        options: Options(headers: {
          'Authorization': 'Bearer $token',
        }),
      );

      if (result.data == null) {
        throw ServerException("Unknown Error", result.statusCode);
      }

      return ChangePasswordResponseModel.fromJson(result.data);
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(e.toString(), null);
    }
  }

  @override
  Future<EditProfileResponseModel> contactUs(
      ContactUsRequestModel request) async {
    try {
      final token = sl<ObjectBoxService>().getToken();

      final result = await apiService.post(
        PostContactUsApi(),
        data: request.toJson(),
        options: Options(),
      );

      if (result.data == null) {
        throw ServerException("Unknown Error", result.statusCode);
      }

      return EditProfileResponseModel.fromJson(result.data);
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(e.toString(), null);
    }
  }

  @override
  Future<EditProfileResponseModel> careers(
      CareersRequestModel request,
      XFile? file,
      ) async {
    try {
      // Create FormData map
      final Map<String, dynamic> formMap = {
        "formData": jsonEncode(request.toJson()), // your JSON data
      };

      if (file != null && file.path.isNotEmpty) {
        final multipartFile = await MultipartFile.fromFile(
          file.path,
          filename: file.name,
        );
        formMap["file"] = multipartFile;
      }

      final formData = FormData.fromMap(formMap);

      final result = await apiService.post(
        PostCareersApi(),
        data: formData,
        options: Options(),
      );

      if (result.data == null) {
        throw ServerException("Unknown Error", result.statusCode);
      }

      return EditProfileResponseModel.fromJson(result.data);
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(e.toString(), null);
    }
  }


}
