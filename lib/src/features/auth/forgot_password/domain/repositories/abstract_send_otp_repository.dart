import 'package:dartz/dartz.dart';
import 'package:uyr_doctor/src/core/network/error/failures.dart';
import 'package:uyr_doctor/src/features/auth/forgot_password/domain/models/send_otp_response.dart';

abstract class AbstractSendOtpRepository {
  Future<Either<Failure, SendOtpResponse>> sendOtp(String email);
}
