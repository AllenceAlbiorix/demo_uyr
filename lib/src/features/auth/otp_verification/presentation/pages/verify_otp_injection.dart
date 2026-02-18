
import 'package:uyr_doctor/main.dart';
import 'package:uyr_doctor/src/core/network/web_service.dart';
import 'package:uyr_doctor/src/features/auth/otp_verification/data/data_sources/remote/verify_otp_impl_api.dart';
import 'package:uyr_doctor/src/features/auth/otp_verification/data/repositories/verify_otp_repo_impl.dart';
import 'package:uyr_doctor/src/features/auth/otp_verification/domain/repositories/abstract_verify_otp_repository.dart';

VerifyOtpInjection() {
  sl.registerSingleton<VerifyOtpImplApi>(VerifyOtpImplApi(sl<ApiService>()));
  sl.registerSingleton<AbstractVerifyOtpRepository>(VerifyOtpRepoImpl(sl()));
}