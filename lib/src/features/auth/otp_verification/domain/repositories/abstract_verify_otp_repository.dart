import 'package:dartz/dartz.dart';
import 'package:uyr_doctor/src/core/network/error/failures.dart';
import 'package:uyr_doctor/src/features/auth/otp_verification/domain/models/verify_otp_response_model.dart';

abstract class AbstractVerifyOtpRepository {
  Future<Either<Failure, VerifyOtpResponseModel>> verifyOtp(String resetPasswordKey,String otp);
}
