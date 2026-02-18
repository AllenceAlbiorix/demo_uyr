import 'package:uyr_doctor/src/features/auth/otp_verification/domain/models/verify_otp_response_model.dart';

abstract class AbstractVerifyOtpApi {
  Future<VerifyOtpResponseModel> verifyOtp(String resetPasswordKey,String otp);
}
