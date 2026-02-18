import 'package:uyr_doctor/main.dart';
import 'package:uyr_doctor/src/core/network/web_service.dart';
import 'package:uyr_doctor/src/features/auth/signin/data/data_sources/remote/signin_impl_api.dart';
import 'package:uyr_doctor/src/features/auth/signin/data/repositories/signin_repo_impl.dart';
import 'package:uyr_doctor/src/features/auth/signin/domain/repositories/abstract_signin_repository.dart';

signInInjection() {
  sl.registerLazySingleton<SigninImplApi>(
      () => SigninImplApi(sl<ApiService>()));
  sl.registerLazySingleton<AbstractSigninRepository>(
      () => SigninRepoImpl(sl<SigninImplApi>()));
}
