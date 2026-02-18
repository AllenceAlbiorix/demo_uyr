

import 'package:uyr_doctor/src/features/auth/reset_password/domain/models/reset-password_model.dart';

abstract class AbstractResetPasswordApi {
  // Post reset_password Api
  Future<ResetPasswordResponse> resetPassword(String Password,String ConfirmPassword,String resetPasswordKey);
}
