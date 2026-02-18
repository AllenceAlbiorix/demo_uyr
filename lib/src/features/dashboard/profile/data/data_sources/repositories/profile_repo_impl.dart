
import 'package:dartz/dartz.dart';
import 'package:uyr_doctor/src/core/network/error/exceptions.dart';
import 'package:uyr_doctor/src/core/network/error/failures.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/data/data_sources/remote/profile_impl_api.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/domain/models/request_models/careers_request_model.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/domain/models/request_models/change_password_request_model.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/domain/models/request_models/contact_us_request_model.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/domain/models/request_models/edit_profile_request_model.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/domain/models/response_models/LogoutResponse.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/domain/models/response_models/about_us_response.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/domain/models/response_models/change_password_response_model.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/domain/models/response_models/edit_profile_response_model.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/domain/repositories/abstract_profile_repository.dart';

class ProfileRepoImpl extends AbstractProfileRepository {
  final ProfileImplApi editProfileApi;

  ProfileRepoImpl(this.editProfileApi);

  @override
  Future<Either<Failure, LogoutResponse>> logoutUser() async {
    try {
      final result = await editProfileApi.logoutUser();
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message, e.statusCode));
    } on CancelTokenException catch (e) {
      return Left(CancelTokenFailure(e.message, e.statusCode));
    }
  }

  @override
  Future<Either<Failure, AboutUsResponse>> aboutUs() async {
    try {
      final result = await editProfileApi.aboutUs();
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message, e.statusCode));
    } on CancelTokenException catch (e) {
      return Left(CancelTokenFailure(e.message, e.statusCode));
    }
  }

  @override
  Future<Either<Failure, EditProfileResponseModel>> editProfile(
      editProfileRequestModel request) async {
    try {
      final result = await editProfileApi.editProfile(request);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message, e.statusCode));
    } on CancelTokenException catch (e) {
      return Left(CancelTokenFailure(e.message, e.statusCode));
    }
  }

  @override
  Future<Either<Failure, ChangePasswordResponseModel>> changePassword(
      ChangePasswordRequestModel request, int userId) async {
    try {
      final result =
      await editProfileApi.changePassword(request, userId: userId);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message, e.statusCode));
    } on CancelTokenException catch (e) {
      return Left(CancelTokenFailure(e.message, e.statusCode));
    }
  }

  @override
  Future<Either<Failure, EditProfileResponseModel>> contactUs(
      ContactUsRequestModel request) async {
    try {
      final result = await editProfileApi.contactUs(request);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message, e.statusCode));
    } on CancelTokenException catch (e) {
      return Left(CancelTokenFailure(e.message, e.statusCode));
    }
  }

  @override
  Future<Either<Failure, EditProfileResponseModel>> careers(
      CareersRequestModel request,XFile) async {
    try {
      final result = await editProfileApi.careers(request,XFile);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message, e.statusCode));
    } on CancelTokenException catch (e) {
      return Left(CancelTokenFailure(e.message, e.statusCode));
    }
  }
}


