import 'package:dio/dio.dart';
import 'package:intl/intl.dart';
import 'package:uyr_doctor/main.dart';
import 'package:uyr_doctor/src/core/network/error/exceptions.dart';
import 'package:uyr_doctor/src/core/network/web_service.dart';
import 'package:uyr_doctor/src/core/utils/constant/network_constant.dart';
import 'package:uyr_doctor/src/features/dashboard/patient_list/domain/models/delete_patient_response_model.dart';
import 'package:uyr_doctor/src/features/favorite_doctor/data/data_sources/abstract_get_favorite_doctor_list_api.dart';
import 'package:uyr_doctor/src/features/favorite_doctor/domain/models/confirm_and_pay_request_model.dart';
import 'package:uyr_doctor/src/features/favorite_doctor/domain/models/confirm_and_pay_response_model.dart';
import 'package:uyr_doctor/src/features/favorite_doctor/domain/models/favorite_doctor_response_model.dart';
import 'package:uyr_doctor/src/features/favorite_doctor/domain/models/final_create_appointment_response.dart';
import 'package:uyr_doctor/src/features/favorite_doctor/domain/models/final_get_appointment_response_model.dart';
import 'package:uyr_doctor/src/features/favorite_doctor/domain/models/payment_type_response_model.dart';
import 'package:uyr_doctor/src/features/favorite_doctor/domain/models/time_sloat_response_model.dart';
import 'package:uyr_doctor/src/shared/object_box_service.dart';

class GetFavoriteDoctorListImplApi extends AbstractGetFavoriteDoctorListApi {
  ApiService apiService;

  GetFavoriteDoctorListImplApi(this.apiService);

  @override
  Future<FavoriteDoctorResponseModel> getFavoriteDoctorList(
      {required int pageNo, required String role}) async {
    try {
      final token = sl<ObjectBoxService>().getToken();

      if (token == null || token.isEmpty) {
        throw ServerException("No token found", 401);
      }

      final String endpoint =
          role == 'Nurse' ? getFavoriteNurseListApi() : getFavoriteDoctorListApi();
      final result = await apiService.get(
        endpoint,
        queryParams: {
          'page': pageNo,
        },
        options: Options(headers: {
          'Authorization': 'Bearer $token',
        }),
      );

      if (result.data == null) {
        throw ServerException("Unknown Error", result.statusCode);
      }

      return FavoriteDoctorResponseModel.fromJson(result.data);
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(e.toString(), null);
    }
  }

  @override
  Future<DeletePatientResponseModel> deleteFavoriteDoctorItems(
      {required int doctorId, required int patientId, required String action}) async {
    try {
      final token = sl<ObjectBoxService>().getToken();

      if (token == null || token.isEmpty) {
        throw ServerException("No token found", 401);
      }

      final result = await apiService.get(
        deleteFavoriteDoctor(doctorId, patientId, action),
        // 🔹 Your delete API endpoint
        options: Options(headers: {
          'Authorization': 'Bearer $token',
        }),
      );

      if (result.data == null) {
        throw ServerException("Unknown Error", result.statusCode);
      }

      return DeletePatientResponseModel.fromJson(result.data);
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(e.toString(), null);
    }
  }

  @override
  Future<TimeSlotResponseModel> timeSloatApi(
      {required int doctorId, required String date}) async {
    try {
      final token = sl<ObjectBoxService>().getToken();

      if (token == null || token.isEmpty) {
        throw ServerException("No token found", 401);
      }
      final encodedDate = Uri.encodeQueryComponent(date);
      final result = await apiService.get(
        timesloatApi(),
        queryParams: {
          "appointment_date": encodedDate,
          "doctor_id": doctorId,
        },
        options: Options(headers: {
          'Authorization': 'Bearer $token',
        }),
      );

      if (result.data == null) {
        throw ServerException("Unknown Error", result.statusCode);
      }

      return TimeSlotResponseModel.fromJson(result.data);
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(e.toString(), null);
    }
  }

  @override
  Future<FinalCreateAppointmentResponse> finalCreateAppointment(
      {required String appointmentDate,
      required String appointmentTime,
      required int doctorSuggestedId,
      required int doctorId,
      required String appointmentBookingType,
      required String charges,
      required String BookingFor}) async {
    try {
      final token = sl<ObjectBoxService>().getToken();

      if (token == null || token.isEmpty) {
        throw ServerException("No token found", 401);
      }
      final encodedDate = Uri.encodeQueryComponent(appointmentDate);
      /*  final encodedTime = Uri.encodeQueryComponent(
          formatTimeForApi(appointmentTime));*/
      final result = await apiService.get(
        finalCreateAppointmentData(),
        queryParams: {
          "appointment_date": encodedDate,
          "appointment_time": formatWithoutAmPm(appointmentTime),
          "doctor_suggest_id": doctorSuggestedId,
          "doctor_id": doctorId,
          "appointment_booking_type": appointmentBookingType,
          "charge": (double.tryParse(charges) ?? 0.0).toString(),
          "booking_for": BookingFor.toLowerCase(),
        },
        options: Options(headers: {
          'Authorization': 'Bearer $token',
        }),
      );

      if (result.data == null) {
        throw ServerException("Unknown Error", result.statusCode);
      }

      return FinalCreateAppointmentResponse.fromJson(result.data);
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(e.toString(), null);
    }
  }

  String formatWithoutAmPm(String timeAmPm) {
    // Parse "8:00 PM" into DateTime
    final parsedTime = DateFormat("h:mm a").parse(timeAmPm);

    // Format into "HH:mm" (24-hour format, no AM/PM)
    return DateFormat("HH:mm:ss").format(parsedTime);
  }

  @override
  Future<FinalGetAppointmentResponseModel> getBookingData(
      {required int createAppointmentId}) async {
    try {
      final token = sl<ObjectBoxService>().getToken();

      if (token == null || token.isEmpty) {
        throw ServerException("No token found", 401);
      }
      final result = await apiService.get(
        getFinalAppointmentDetailApi(createAppointmentId),
        options: Options(headers: {
          'Authorization': 'Bearer $token',
        }),
      );

      if (result.data == null) {
        throw ServerException("Unknown Error", result.statusCode);
      }

      return FinalGetAppointmentResponseModel.fromJson(result.data);
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(e.toString(), null);
    }
  }

  @override
  Future<PaymentTypeResponseModel> paymentType({required String paymentType}) async {
    try {
      final token = sl<ObjectBoxService>().getToken();

      if (token == null || token.isEmpty) {
        throw ServerException("No token found", 401);
      }
      final result =
          await apiService.get(paymentTypeApi(paymentType), options: Options());

      if (result.data == null) {
        throw ServerException("Unknown Error", result.statusCode);
      }

      return PaymentTypeResponseModel.fromJson(result.data);
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(e.toString(), null);
    }
  }

  @override
  Future<ConfirmAndPayResponseModel> confirmAndPay(
      {required ConfirmAndPayRequestModel requestModel}) async {
    try {
      final token = sl<ObjectBoxService>().getToken();

      final result = await apiService.post(
        confirmAndPayApi(),
        data: requestModel.toJson(),
        options: Options(headers: {
          'Authorization': 'Bearer $token',
        }),
      );

      if (result.data == null) {
        throw ServerException("Unknown Error", result.statusCode);
      }

      return ConfirmAndPayResponseModel.fromJson(result.data);
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(e.toString(), null);
    }
  }

  @override
  Future<int> doPayment({required String orderId}) async {
    try {
      final response = await apiService.get(
        doPaymentApi(),
        queryParams: {
          "token": orderId,
          "PayerID": "",
        },
      );

      if (response.statusCode != null) {
        return response.statusCode!; // ✅ safe unwrap
      } else {
        throw ServerException("Status code is null", null);
      }
    } catch (e) {
      print("❌ Error in doPayment: $e");
      rethrow;
    }
  }

  @override
  Future<int?> stripeSuccesss({required String sessionId}) async {
    try {
      final response = await apiService.get(
        doStripPaymentApi(),
        queryParams: {
          "session_id": sessionId,
        },
      );

      if (response.statusCode != null) {
        return response.statusCode!; // ✅ safe unwrap
      } else {
        throw ServerException("Status code is null", null);
      }
    } catch (e) {
      print("❌ Error in doPayment: $e");
      rethrow;
    }
  }
}
