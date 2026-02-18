import 'package:image_picker/image_picker.dart';
import 'package:uyr_doctor/src/features/appointment/doctor/domain/models/Book_Appointment_Response.dart';
import 'package:uyr_doctor/src/features/appointment/doctor/domain/models/BookingPatientDropdownDataResponse.dart';
import 'package:uyr_doctor/src/features/appointment/doctor/domain/models/create_appointment_request_model.dart';
import 'package:uyr_doctor/src/features/appointment/doctor/domain/models/create_appointment_response_model.dart';
import 'package:uyr_doctor/src/features/appointment/doctor/domain/models/get_edit_appointment_response_model.dart';
import 'package:uyr_doctor/src/features/appointment/doctor/domain/models/search_doctor_list_response_model.dart';
import 'package:uyr_doctor/src/features/dashboard/patient_list/domain/models/delete_patient_response_model.dart';

abstract class AbstractGetSearchDoctorListApi {
  Future<BookingPatientDropdownDataResponse> getBookingPatientDropdownData();

  Future<CreateAppointmentResponseModel> postBookingRequestData(
      CreateAppointmentRequestModel requestModel,XFile? file
      );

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
  });

  Future<DeletePatientResponseModel> isFavoriteDoctor(
      {required int doctorId, required int patientId, required String action});


  Future<BookAppointmentResponse> bookAppointment(
      {required int doctorId, required bool isFromNurse});

  Future<GetEditAppointmentResponseData> getEditAppointmentData(
      {required int appointmentId});
}