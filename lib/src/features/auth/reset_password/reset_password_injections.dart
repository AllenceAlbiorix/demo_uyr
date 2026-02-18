import 'package:uyr_doctor/main.dart';
import 'package:uyr_doctor/src/core/network/web_service.dart';
import 'package:uyr_doctor/src/features/auth/reset_password/data/data_sources/remote/reset_password_impl_api.dart';
import 'package:uyr_doctor/src/features/auth/reset_password/data/repositories/reset_password_repo_impl.dart';
import 'package:uyr_doctor/src/features/auth/reset_password/domain/repositories/abstract_reset_password_repository.dart';

ResetPasswordInjection() {
  sl.registerSingleton<ResetPasswordImplApi>(ResetPasswordImplApi(sl<ApiService>()));
  sl.registerSingleton<AbstractResetPasswordRepository>(ResetPasswordRepoImpl(sl()));
}
