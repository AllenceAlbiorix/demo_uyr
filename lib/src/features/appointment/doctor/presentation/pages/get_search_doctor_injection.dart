import 'package:uyr_doctor/main.dart';
import 'package:uyr_doctor/src/core/network/web_service.dart';
import 'package:uyr_doctor/src/features/appointment/doctor/data/data_sources/remote/get_search_doctor_list_impl_api.dart';
import 'package:uyr_doctor/src/features/appointment/doctor/data/repositories/get_search_doctor_list_impl_repo.dart';
import 'package:uyr_doctor/src/features/appointment/doctor/domain/repositories/abstract_get_search_doctor_list_repository.dart';


GetSearchDoctorListInjection() {
  sl.registerSingleton<getSearchDoctorListImplApi>(
      getSearchDoctorListImplApi(sl<ApiService>()));
  sl.registerSingleton<AbstractGetSearchDoctorListRepository>(
      GetSearchDoctorListImplRepo(sl()));
}
