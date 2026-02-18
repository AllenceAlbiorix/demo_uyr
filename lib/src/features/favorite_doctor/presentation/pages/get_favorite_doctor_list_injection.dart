import 'package:uyr_doctor/main.dart';
import 'package:uyr_doctor/src/core/network/web_service.dart';
import 'package:uyr_doctor/src/features/favorite_doctor/data/data_sources/get_favorite_doctor_list_impl_api.dart';
import 'package:uyr_doctor/src/features/favorite_doctor/data/repositories/get_favorite_doctor_list_impl_repo.dart';
import 'package:uyr_doctor/src/features/favorite_doctor/domain/repositories/abstract_get_favorite_doctor_list_repository.dart';

GetFavoriteDoctorListInjection() {
  sl.registerSingleton<GetFavoriteDoctorListImplApi>(
      GetFavoriteDoctorListImplApi(sl<ApiService>()));
  sl.registerSingleton<AbstractGetFavoriteDoctorListReository>(
      GetFavoriteDoctorListImplRepo(sl()));
}
