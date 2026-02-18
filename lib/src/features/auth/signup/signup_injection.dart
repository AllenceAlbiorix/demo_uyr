import 'package:uyr_doctor/main.dart';
import 'package:uyr_doctor/src/features/auth/signup/data/data_sources/remote/signup_impl_api.dart';
import 'package:uyr_doctor/src/features/auth/signup/data/repositories/signup_repo_impl.dart';
import 'package:uyr_doctor/src/features/auth/signup/domain/reposirories/abstract_signup_repository.dart';

SignUpInjection() {
  sl.registerSingleton<SignupImplApi>(SignupImplApi(sl()));
  sl.registerLazySingleton<AbstractSignUpRepository>(
      () => SignupRepoImpl(sl<SignupImplApi>()));
}
