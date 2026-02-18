import 'package:dartz/dartz.dart';
import 'package:image_picker/image_picker.dart';
import 'package:uyr_doctor/src/core/network/error/failures.dart';
import 'package:uyr_doctor/src/features/appointment/doctor/domain/models/Book_Appointment_Response.dart';
import 'package:uyr_doctor/src/features/appointment/doctor/domain/models/BookingPatientDropdownDataResponse.dart';
import 'package:uyr_doctor/src/features/appointment/doctor/domain/models/create_appointment_request_model.dart';
import 'package:uyr_doctor/src/features/appointment/doctor/domain/models/create_appointment_response_model.dart';
import 'package:uyr_doctor/src/features/appointment/doctor/domain/models/get_edit_appointment_response_model.dart';
import 'package:uyr_doctor/src/features/appointment/doctor/domain/models/search_doctor_list_response_model.dart';
import 'package:uyr_doctor/src/features/dashboard/patient_list/domain/models/delete_patient_response_model.dart';

import '../../../../../shared/domain/models/emergency_policy_response_model.dart';

abstract class AbstractGetSearchDoctorListRepository {
  Future<Either<Failure, BookingPatientDropdownDataResponse>>
  getBookingPatientDropdownData();

  Future<Either<Failure, CreateAppointmentResponseModel>>
  postBookingRequestData(CreateAppointmentRequestModel requestModel, XFile? selectedFile);

  Future<Either<Failure, SearchDoctorListResponseModel>> getSearchDoctorDetail({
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
  });

  Future<Either<Failure, DeletePatientResponseModel>> isFavoriteDoctor(
      {required int doctorId, required int patientId, required String action});

  Future<Either<Failure, BookAppointmentResponse>> bookAppointment(
      {required int doctorId, required bool isFromNurse});

  Future<Either<Failure, GetEditAppointmentResponseData>> getEditAppointmentData(
      {required int appointmentId});

  Future<Either<Failure, EmergencyPolicyResponseModel>> getEmergencyBookingPolicy();
}