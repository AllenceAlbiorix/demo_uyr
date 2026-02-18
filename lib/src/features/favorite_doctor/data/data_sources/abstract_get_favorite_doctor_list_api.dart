import 'package:uyr_doctor/src/features/dashboard/patient_list/domain/models/delete_patient_response_model.dart';
import 'package:uyr_doctor/src/features/favorite_doctor/domain/models/confirm_and_pay_response_model.dart';
import 'package:uyr_doctor/src/features/favorite_doctor/domain/models/favorite_doctor_response_model.dart';
import 'package:uyr_doctor/src/features/favorite_doctor/domain/models/final_create_appointment_response.dart';
import 'package:uyr_doctor/src/features/favorite_doctor/domain/models/payment_type_response_model.dart';
import 'package:uyr_doctor/src/features/favorite_doctor/domain/models/time_sloat_response_model.dart';

import '../../domain/models/confirm_and_pay_request_model.dart';
import '../../domain/models/final_get_appointment_response_model.dart';

abstract class AbstractGetFavoriteDoctorListApi {
  Future<FavoriteDoctorResponseModel> getFavoriteDoctorList(
      {required int pageNo, required String role});

  Future<DeletePatientResponseModel> deleteFavoriteDoctorItems(
      {required int doctorId, required int patientId, required String action});

  Future<TimeSlotResponseModel> timeSloatApi(
      {required int doctorId,required String date});

  Future<FinalCreateAppointmentResponse> finalCreateAppointment(
      {required String appointmentDate,required String appointmentTime,required int doctorSuggestedId,
        required int doctorId,required String appointmentBookingType,required String charges,required String BookingFor});

  Future<FinalGetAppointmentResponseModel> getBookingData(
      {required int createAppointmentId});

  Future<PaymentTypeResponseModel> paymentType({required String paymentType});

  Future<ConfirmAndPayResponseModel> confirmAndPay({required ConfirmAndPayRequestModel requestModel});

  Future<int?> doPayment({required String orderId});


  Future<int?> stripeSuccesss({required String sessionId});

}
