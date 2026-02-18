import 'package:dartz/dartz.dart';
import 'package:uyr_doctor/src/core/network/error/failures.dart';
import 'package:uyr_doctor/src/features/dashboard/patient_list/domain/models/delete_patient_response_model.dart';
import 'package:uyr_doctor/src/features/favorite_doctor/domain/models/confirm_and_pay_request_model.dart';
import 'package:uyr_doctor/src/features/favorite_doctor/domain/models/confirm_and_pay_response_model.dart';
import 'package:uyr_doctor/src/features/favorite_doctor/domain/models/favorite_doctor_response_model.dart';
import 'package:uyr_doctor/src/features/favorite_doctor/domain/models/final_create_appointment_response.dart';
import 'package:uyr_doctor/src/features/favorite_doctor/domain/models/final_get_appointment_response_model.dart';
import 'package:uyr_doctor/src/features/favorite_doctor/domain/models/payment_type_response_model.dart';
import 'package:uyr_doctor/src/features/favorite_doctor/domain/models/time_sloat_response_model.dart';

abstract class AbstractGetFavoriteDoctorListReository {
  Future<Either<Failure, FavoriteDoctorResponseModel>> getFavoriteDoctorDetail(
      {required int pageNo, required String role});

  Future<Either<Failure, DeletePatientResponseModel>> deleteFavoriteDoctor(
      {required int doctorId, required int patientId, required String action});

  Future<Either<Failure, TimeSlotResponseModel>> timeSloat(
      {required int doctorId, required String date});

  Future<Either<Failure, FinalCreateAppointmentResponse>> finalCreateAppointment(
      {required String appointmentDate,required String appointmentTime,required int doctorSuggestedId,
        required int doctorId,required String appointmentBookingType,required String charges,required String BookingFor});

  Future<Either<Failure, FinalGetAppointmentResponseModel>> getBookingData(
      {required int createAppointmentId});

  Future<Either<Failure, PaymentTypeResponseModel>> paymentType(
      {required String paymentType});

  Future<Either<Failure, ConfirmAndPayResponseModel>> confirmAndPay(
      {required ConfirmAndPayRequestModel requestModel});

  Future<Either<Failure, int>> doPayment({required String orderId});

  Future<Either<Failure, int>> stripeSuccesss({required String sessionId});

}
