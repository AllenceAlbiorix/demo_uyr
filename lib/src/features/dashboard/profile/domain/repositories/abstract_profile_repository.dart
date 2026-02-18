import 'package:dartz/dartz.dart';
import 'package:cross_file/cross_file.dart';
import 'package:uyr_doctor/src/core/network/error/failures.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/domain/models/request_models/careers_request_model.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/domain/models/request_models/change_password_request_model.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/domain/models/request_models/contact_us_request_model.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/domain/models/request_models/edit_profile_request_model.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/domain/models/response_models/LogoutResponse.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/domain/models/response_models/about_us_response.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/domain/models/response_models/change_password_response_model.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/domain/models/response_models/edit_profile_response_model.dart';

abstract class AbstractProfileRepository {

  Future<Either<Failure, LogoutResponse>> logoutUser();
  Future<Either<Failure, AboutUsResponse>> aboutUs();

  Future<Either<Failure, EditProfileResponseModel>> editProfile(
      editProfileRequestModel request);

  Future<Either<Failure, EditProfileResponseModel>> contactUs(
      ContactUsRequestModel request);

  Future<Either<Failure, EditProfileResponseModel>> careers(
      CareersRequestModel request,XFile? file);

  Future<Either<Failure, ChangePasswordResponseModel>> changePassword(
      ChangePasswordRequestModel request, int userId);
}
