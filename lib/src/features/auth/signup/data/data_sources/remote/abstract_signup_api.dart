import 'package:uyr_doctor/src/features/auth/signup/domain/models/sign_up_request_model.dart';
import 'package:uyr_doctor/src/features/auth/signup/domain/models/sign_up_response_model.dart';

abstract class AbstractSignupApi {
  Future<SignUpResponseModel> signup(SignUpRequestModel request);

  Future<SignUpResponseModel> forgotPassword(String email);
}
