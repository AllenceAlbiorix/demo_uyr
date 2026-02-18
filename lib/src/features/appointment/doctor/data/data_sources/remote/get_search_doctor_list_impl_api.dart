import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart' show XFile;
import 'package:uyr_doctor/main.dart';
import 'package:uyr_doctor/src/core/network/error/exceptions.dart';
import 'package:uyr_doctor/src/core/network/web_service.dart';
import 'package:uyr_doctor/src/core/utils/constant/network_constant.dart';
import 'package:uyr_doctor/src/features/appointment/doctor/domain/models/Book_Appointment_Response.dart';
import 'package:uyr_doctor/src/features/appointment/doctor/domain/models/BookingPatientDropdownDataResponse.dart';
import 'package:uyr_doctor/src/features/appointment/doctor/domain/models/create_appointment_request_model.dart';
import 'package:uyr_doctor/src/features/appointment/doctor/domain/models/create_appointment_response_model.dart';
import 'package:uyr_doctor/src/features/appointment/doctor/domain/models/get_edit_appointment_response_model.dart';
import 'package:uyr_doctor/src/features/appointment/doctor/domain/models/search_doctor_list_response_model.dart';
import 'package:uyr_doctor/src/features/dashboard/patient_list/domain/models/delete_patient_response_model.dart';
import 'package:uyr_doctor/src/shared/domain/models/emergency_policy_response_model.dart';
import 'package:uyr_doctor/src/shared/object_box_service.dart';

import 'abstract_get_search_doctor_list_api.dart';

class getSearchDoctorListImplApi extends AbstractGetSearchDoctorListApi {
  ApiService apiService;

  getSearchDoctorListImplApi(this.apiService);

  @override
  Future<BookingPatientDropdownDataResponse>
  getBookingPatientDropdownData() async {
    try {
      final token = sl<ObjectBoxService>().getToken();

      if (token == null || token.isEmpty) {
        throw ServerException("No token found", 401);
      }

      final result = await apiService.get(
        getBookingListDropdownDetail(),
        options: Options(headers: {
          'Authorization': 'Bearer $token',
        }),
      );

      if (result.data == null) {
        throw ServerException("Unknown Error", result.statusCode);
      }

      return BookingPatientDropdownDataResponse.fromJson(result.data);
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(e.toString(), null);
    }
  }

  @override
  Future<CreateAppointmentResponseModel> postBookingRequestData(
      CreateAppointmentRequestModel requestModel,
      XFile? file,) async {
    try {
      final token = sl<ObjectBoxService>().getToken();

      if (token == null || token.isEmpty) {
        throw ServerException("No token found", 401);
      }

      // Create FormData map
      final Map<String, dynamic> formMap = {
        "formData": jsonEncode(requestModel.toFormData()), // your JSON data
      };

      // Add file if exists
      if (file != null && file.path.isNotEmpty) {
        final multipartFile = await MultipartFile.fromFile(
          file.path,
          filename: file.name,
        );
        formMap["recommendationfile"] = multipartFile;
      }

      final formData = FormData.fromMap(formMap);

      final response = await apiService.post(
        PostBookingRequestApi(), // endpoint
        data: formData,
        options: Options(
          headers: {
            'Authorization': 'Bearer $token', // pass token here
          },
        ),
      );

      if (response.data == null) {
        throw ServerException("Unknown Error", response.statusCode);
      }

      return CreateAppointmentResponseModel.fromJson(response.data);
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(e.toString(), null);
    }
  }

  @override
  Future<SearchDoctorListResponseModel> getSearchDoctorList({
    required int pageNo,
    required String role,
    required int patientId,
    required int bookingRequestId,
    required String appointmentBookingType,
    required int? typeSpecialist,
    String? distance,
    String? price,
    String? filterTypeSpecialist,
    String? searchQuery,
  }) async {
    try {
      final token = sl<ObjectBoxService>().getToken();

      if (token == null || token.isEmpty) {
        throw ServerException("No token found", 401);
      }

      final String endpoint =
      role == 'nurse' ? getSearchNurseApi() : getSearchDoctorApi();

      final Map<String, dynamic> queryParams = {
        'page': pageNo,
        'doctor_suggest_id': bookingRequestId,
        'patient_id': patientId,
        'appointment_booking_type': appointmentBookingType,
        'type_specialist': filterTypeSpecialist ?? typeSpecialist,
        'keyword': searchQuery
      };

      if (distance != null && distance.isNotEmpty) {
        queryParams['distance'] = distance;
      }
      if (price != null && price.isNotEmpty) {
        queryParams['fees_amount'] = price;
      }

      final result = await apiService.get(
        endpoint,
        queryParams: queryParams,
        options: Options(headers: {
          'Authorization': 'Bearer $token',
        }),
      );

      if (result.data == null) {
        throw ServerException("Unknown Error", result.statusCode);
      }

      return SearchDoctorListResponseModel.fromJson(result.data);
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(e.toString(), null);
    }
  }

  @override
  Future<DeletePatientResponseModel> isFavoriteDoctor({required int doctorId,
    required int patientId,
    required String action}) async {
    try {
      final token = sl<ObjectBoxService>().getToken();

      if (token == null || token.isEmpty) {
        throw ServerException("No token found", 401);
      }
      // delete API endpoint
      final result = await apiService.get(
        deleteFavoriteDoctor(doctorId, patientId, action),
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
  Future<BookAppointmentResponse> bookAppointment({
    required int doctorId,
    required bool isFromNurse,
  }) async {
    try {
      final token = sl<ObjectBoxService>().getToken();

      if (token == null || token.isEmpty) {
        throw ServerException("No token found", 401);
      }

      // ✅ choose endpoint based on role
      final endpoint = isFromNurse
          ? BookAppointmentNurse(doctorId) // nurse booking endpoint
          : BookAppointmentDoctor(doctorId); // doctor booking endpoint

      final result = await apiService.get(
        endpoint,
        options: Options(headers: {
          'Authorization': 'Bearer $token',
        }),
      );

      if (result.data == null) {
        throw ServerException("Unknown Error", result.statusCode);
      }

      return BookAppointmentResponse.fromJson(result.data);
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(e.toString(), null);
    }
  }

  @override
  Future<GetEditAppointmentResponseData> getEditAppointmentData(
      {required int appointmentId}) async {
    try {
      final token = sl<ObjectBoxService>().getToken();

      if (token == null || token.isEmpty) {
        throw ServerException("No token found", 401);
      }
      final result = await apiService.get(
        getEditappointmentData(appointmentId),
        options: Options(headers: {
          'Authorization': 'Bearer $token',
        }),
      );

      if (result.data == null) {
        throw ServerException("Unknown Error", result.statusCode);
      }

      return GetEditAppointmentResponseData.fromJson(result.data);
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(e.toString(), null);
    }
  }

  @override
  Future<EmergencyPolicyResponseModel> getEmergencyBookingPolicy() async {
    try {
      final String endpoint =
      getEmergencyPolicyApi(); // Example: from network_constant.dart

      final result = await apiService.get(
        endpoint,
      );

      if (result.data == null) {
        throw ServerException("Unknown Error", result.statusCode);
      }

      return EmergencyPolicyResponseModel.fromJson(result.data);
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(e.toString(), null);
    }
  }
}