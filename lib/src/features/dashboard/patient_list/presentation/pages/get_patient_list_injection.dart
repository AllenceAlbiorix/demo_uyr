import 'package:uyr_doctor/src/core/network/web_service.dart';
import 'package:uyr_doctor/src/features/dashboard/patient_list/data/data_sources/remote/get_patient_list_impl_api.dart';
import 'package:uyr_doctor/src/features/dashboard/patient_list/data/repositories/get_patient_list_impl_repo.dart';
import 'package:uyr_doctor/src/features/dashboard/patient_list/domain/repositories/abstract_get_patient_list_repository.dart';

import '../../../../../../main.dart';

GetPatientListInjection() {
  sl.registerSingleton<GetPatientListImplApi>(
      GetPatientListImplApi(sl<ApiService>()));
  sl.registerSingleton<AbstractGetPatientListRepository>(
      getPatientListImplRepo(sl()));
}
