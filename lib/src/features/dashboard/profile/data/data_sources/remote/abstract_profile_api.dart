import 'package:cross_file/cross_file.dart'; // XFile
import 'package:uyr_doctor/src/features/dashboard/profile/domain/models/request_models/careers_request_model.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/domain/models/request_models/change_password_request_model.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/domain/models/request_models/contact_us_request_model.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/domain/models/request_models/edit_profile_request_model.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/domain/models/response_models/LogoutResponse.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/domain/models/response_models/about_us_response.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/domain/models/response_models/change_password_response_model.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/domain/models/response_models/edit_profile_response_model.dart';

abstract class AbstractProfileApi {
  Future<LogoutResponse> logoutUser();
  Future<AboutUsResponse> aboutUs();
  Future<EditProfileResponseModel> editProfile(editProfileRequestModel request);

  Future<EditProfileResponseModel> contactUs(ContactUsRequestModel request);

  Future<EditProfileResponseModel> careers(CareersRequestModel request,XFile? file);

  Future<ChangePasswordResponseModel> changePassword(
      ChangePasswordRequestModel request,
      {required int userId});
}
