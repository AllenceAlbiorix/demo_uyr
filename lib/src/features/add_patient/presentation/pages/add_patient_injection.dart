import 'package:uyr_doctor/main.dart';
import 'package:uyr_doctor/src/core/network/web_service.dart';
import 'package:uyr_doctor/src/features/add_patient/data/data_sources/remote/add_patient_impl_api.dart';
import 'package:uyr_doctor/src/features/add_patient/data/repositories/add_patient_repo.dart';
import 'package:uyr_doctor/src/features/add_patient/domain/repositories/abstract_add_patient_repository.dart';

addPatientInjection() {
  sl.registerSingleton<AddPatientImplApi>(AddPatientImplApi(sl<ApiService>()));
  sl.registerSingleton<AbstractAddPatientRepository>(AddPatientImplRepo(sl()));
}
