import 'package:uyr_doctor/src/features/auth/signin/domain/models/signIn_request_model.dart';
import 'package:uyr_doctor/src/features/auth/signin/domain/models/signIn_response_model.dart';

abstract class AbstractSigninApi {
  // Post signin Api
  Future<SignInResponse> signIn(SignInRequest request);
}
