import 'package:uyr_doctor/main.dart';
import 'package:uyr_doctor/src/features/auth/forgot_password/data/data_sources/remote/send_otp_impl_api.dart';
import 'package:uyr_doctor/src/features/auth/forgot_password/data/repositories/send_otp_repo_impl.dart';
import 'package:uyr_doctor/src/features/auth/forgot_password/domain/repositories/abstract_send_otp_repository.dart';

import '../../../../../core/network/web_service.dart';

ForgetPasswordInjection() {
  sl.registerSingleton<SendOtpImplApi>(SendOtpImplApi(sl<ApiService>()));
  sl.registerSingleton<AbstractSendOtpRepository>(SendOtpRepoImpl(sl()));
}
