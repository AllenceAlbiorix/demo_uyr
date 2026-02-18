import 'package:dartz/dartz.dart';
import 'package:uyr_doctor/src/core/network/error/failures.dart';
import 'package:uyr_doctor/src/features/auth/signin/domain/models/signIn_request_model.dart';
import 'package:uyr_doctor/src/features/auth/signin/domain/models/signIn_response_model.dart';

abstract class AbstractSigninRepository {
  Future<Either<Failure, SignInResponse>> signIn(SignInRequest request);
}
