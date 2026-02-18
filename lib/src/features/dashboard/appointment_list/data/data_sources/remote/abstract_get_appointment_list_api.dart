import 'package:uyr_doctor/src/features/dashboard/appointment_list/domain/models/appointment_list_response_model.dart';
import 'package:uyr_doctor/src/features/dashboard/appointment_list/domain/models/latest_appointment_response_model.dart';

abstract class AbstractGetAppointmentListApi {
  Future<AppointmentListResponseModel> getAppointmentList(
      {required int pageNo, required String role,required String status});

  Future<LatestAppointmentResponseModel> getLatestAppointmentData();
}
