import 'package:dartz/dartz.dart';
import 'package:uyr_doctor/src/core/network/error/exceptions.dart';
import 'package:uyr_doctor/src/core/network/error/failures.dart';
import 'package:uyr_doctor/src/features/auth/signin/data/data_sources/remote/signin_impl_api.dart';
import 'package:uyr_doctor/src/features/auth/signin/domain/models/signIn_request_model.dart';
import 'package:uyr_doctor/src/features/auth/signin/domain/models/signIn_response_model.dart';
import 'package:uyr_doctor/src/features/auth/signin/domain/repositories/abstract_signin_repository.dart';

class SigninRepoImpl extends AbstractSigninRepository {
  final SigninImplApi signInApi;

  SigninRepoImpl(this.signInApi);

  @override
  Future<Either<Failure, SignInResponse>> signIn(SignInRequest request) async {
    try {
      final result = await signInApi.signIn(request);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message, e.statusCode));
    } on CancelTokenException catch (e) {
      return Left(CancelTokenFailure(e.message, e.statusCode));
    }
  }
}
