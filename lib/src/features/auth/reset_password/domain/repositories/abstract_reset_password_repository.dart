import 'package:dartz/dartz.dart';
import 'package:uyr_doctor/src/core/network/error/failures.dart';
import 'package:uyr_doctor/src/features/auth/reset_password/domain/models/reset-password_model.dart';


abstract class AbstractResetPasswordRepository {
  Future<Either<Failure, ResetPasswordResponse>> resetPassword(String password,String confirmPassword,String resetPasswordKey);
}
