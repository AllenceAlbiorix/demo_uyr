import 'package:uyr_doctor/main.dart';
import 'package:uyr_doctor/src/core/network/web_service.dart';
import 'package:uyr_doctor/src/features/dashboard/appointment_list/data/data_sources/remote/get_appointment_list_impl_api.dart';
import 'package:uyr_doctor/src/features/dashboard/appointment_list/data/repositories/get_appointment_list_impl_repo.dart';
import 'package:uyr_doctor/src/features/dashboard/appointment_list/domain/repositories/abstract_get_appointment_list_repository.dart';

GetAppointmentListInjection() {
  sl.registerSingleton<GetAppointmentListImplApi>(
      GetAppointmentListImplApi(sl<ApiService>()));
  sl.registerSingleton<AbstractGetAppointmentListRepository>(
      GetAppointmentListImplRepo(sl()));
}
