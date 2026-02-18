import 'package:dartz/dartz.dart';
import 'package:uyr_doctor/src/core/network/error/failures.dart';
import 'package:uyr_doctor/src/features/auth/signup/domain/models/sign_up_request_model.dart';
import 'package:uyr_doctor/src/features/auth/signup/domain/models/sign_up_response_model.dart';

abstract class AbstractSignUpRepository {
  Future<Either<Failure, SignUpResponseModel>> signUp(
      SignUpRequestModel request);

  Future<Either<Failure, SignUpResponseModel>> forgotPassword(String email);
}
