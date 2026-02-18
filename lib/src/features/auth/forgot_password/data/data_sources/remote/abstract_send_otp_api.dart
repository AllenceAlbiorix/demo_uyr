import 'package:uyr_doctor/src/features/auth/forgot_password/domain/models/send_otp_response.dart';

abstract class AbstractSendOtpApi {
  Future<SendOtpResponse> sendOtp(String email);
}
