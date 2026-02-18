import 'package:dartz/dartz.dart';
import 'package:uyr_doctor/src/core/network/error/exceptions.dart';
import 'package:uyr_doctor/src/core/network/error/failures.dart';
import 'package:uyr_doctor/src/features/auth/reset_password/data/data_sources/remote/reset_password_impl_api.dart';
import 'package:uyr_doctor/src/features/auth/reset_password/domain/models/reset-password_model.dart';
import 'package:uyr_doctor/src/features/auth/reset_password/domain/repositories/abstract_reset_password_repository.dart';

class ResetPasswordRepoImpl extends AbstractResetPasswordRepository {
  final ResetPasswordImplApi resetPasswordApi;

  ResetPasswordRepoImpl(this.resetPasswordApi);

  @override
  Future<Either<Failure, ResetPasswordResponse>> resetPassword(String password, String confirmPassword, String resetPasswordKey) async {
    try {
      final result = await resetPasswordApi.resetPassword(password,confirmPassword,resetPasswordKey);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message, e.statusCode));
    } on CancelTokenException catch (e) {
      return Left(CancelTokenFailure(e.message, e.statusCode));
    }
  }
}
