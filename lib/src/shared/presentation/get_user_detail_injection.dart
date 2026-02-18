import 'package:uyr_doctor/src/core/network/web_service.dart';
import 'package:uyr_doctor/src/shared/data/data_sources/remote/get_user_impl_api.dart';
import 'package:uyr_doctor/src/shared/data/repositories/get_user_impl_repo.dart';
import 'package:uyr_doctor/src/shared/domain/repositories/abstract_get_user_repository.dart';

import '../../../main.dart';

GetUserInjection() {
  sl.registerSingleton<GetUserDetailImplApi>(
      GetUserDetailImplApi(sl<ApiService>()));
  sl.registerSingleton<AbstractGetUserRepository>(getUserImplRepo(sl()));
}
