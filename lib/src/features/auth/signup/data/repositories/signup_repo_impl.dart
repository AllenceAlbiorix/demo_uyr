import 'package:dartz/dartz.dart';
import 'package:uyr_doctor/src/core/network/error/exceptions.dart';
import 'package:uyr_doctor/src/core/network/error/failures.dart';
import 'package:uyr_doctor/src/features/auth/signup/data/data_sources/remote/signup_impl_api.dart';
import 'package:uyr_doctor/src/features/auth/signup/domain/models/sign_up_request_model.dart';
import 'package:uyr_doctor/src/features/auth/signup/domain/models/sign_up_response_model.dart';
import 'package:uyr_doctor/src/features/auth/signup/domain/reposirories/abstract_signup_repository.dart';

class SignupRepoImpl extends AbstractSignUpRepository {
  final SignupImplApi signUpApi;

  SignupRepoImpl(this.signUpApi);

  @override
  Future<Either<Failure, SignUpResponseModel>> signUp(
      SignUpRequestModel request) async {
    try {
      final result = await signUpApi.signup(request);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message, e.statusCode));
    } on CancelTokenException catch (e) {
      return Left(CancelTokenFailure(e.message, e.statusCode));
    }
  }

  @override
  Future<Either<Failure, SignUpResponseModel>> forgotPassword(
      String email) async {
    try {
      final result = await signUpApi.forgotPassword(email);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message, e.statusCode));
    } on CancelTokenException catch (e) {
      return Left(CancelTokenFailure(e.message, e.statusCode));
    }
  }
}
