import 'package:uyr_doctor/main.dart';
import 'package:uyr_doctor/src/core/network/web_service.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/data/data_sources/remote/profile_impl_api.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/data/data_sources/repositories/profile_repo_impl.dart';
import 'package:uyr_doctor/src/features/dashboard/profile/domain/repositories/abstract_profile_repository.dart';

EditProfileInjection() {
  sl.registerSingleton<ProfileImplApi>(ProfileImplApi(sl<ApiService>()));
  sl.registerSingleton<AbstractProfileRepository>(ProfileRepoImpl(sl()));
}
