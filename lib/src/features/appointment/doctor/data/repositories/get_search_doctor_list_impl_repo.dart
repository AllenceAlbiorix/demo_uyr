import 'package:dartz/dartz.dart';
import 'package:image_picker/image_picker.dart';
import 'package:uyr_doctor/src/core/network/error/exceptions.dart';
import 'package:uyr_doctor/src/core/network/error/failures.dart';
import 'package:uyr_doctor/src/features/appointment/doctor/data/data_sources/remote/get_search_doctor_list_impl_api.dart';
import 'package:uyr_doctor/src/features/appointment/doctor/domain/models/Book_Appointment_Response.dart';
import 'package:uyr_doctor/src/features/appointment/doctor/domain/models/create_appointment_request_model.dart';
import 'package:uyr_doctor/src/features/appointment/doctor/domain/models/create_appointment_response_model.dart';
import 'package:uyr_doctor/src/features/appointment/doctor/domain/models/get_edit_appointment_response_model.dart';
import 'package:uyr_doctor/src/features/appointment/doctor/domain/models/search_doctor_list_response_model.dart';
import 'package:uyr_doctor/src/features/appointment/doctor/domain/repositories/abstract_get_search_doctor_list_repository.dart';
import 'package:uyr_doctor/src/features/dashboard/patient_list/domain/models/delete_patient_response_model.dart';
import 'package:uyr_doctor/src/shared/domain/models/emergency_policy_response_model.dart';

import '../../domain/models/BookingPatientDropdownDataResponse.dart';

class GetSearchDoctorListImplRepo
    extends AbstractGetSearchDoctorListRepository {
  final getSearchDoctorListImplApi getUserPatinetListDropdownApi;

  GetSearchDoctorListImplRepo(this.getUserPatinetListDropdownApi);

  @override
  Future<Either<Failure, BookingPatientDropdownDataResponse>>
  getBookingPatientDropdownData() async {
    try {
      final result =
      await getUserPatinetListDropdownApi.getBookingPatientDropdownData();
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message, e.statusCode));
    } on CancelTokenException catch (e) {
      return Left(CancelTokenFailure(e.message, e.statusCode));
    }
  }

  @override
  Future<Either<Failure, CreateAppointmentResponseModel>>
  postBookingRequestData(CreateAppointmentRequestModel requestModel,XFile? file) async {
    try {
      final result = await getUserPatinetListDropdownApi
          .postBookingRequestData(requestModel,file);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message, e.statusCode));
    } on CancelTokenException catch (e) {
      return Left(CancelTokenFailure(e.message, e.statusCode));
    } catch (e) {
      return Left(ServerFailure(e.toString(), null));
    }
  }

  @override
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
  }) async {
    try {
      final result = await getUserPatinetListDropdownApi.getSearchDoctorList(
        pageNo: pageNo,
        role: role,
        patientId: patientId,
        bookingRequestId: bookingRequestId,
        appointmentBookingType: appointmentBookingType,
        typeSpecialist: typeSpecialist,
        distance: distance,
        price: price,
        filterTypeSpecialist: filterTypeSpecialist,
        searchQuery: searchQuery,
      );
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message, e.statusCode));
    } on CancelTokenException catch (e) {
      return Left(CancelTokenFailure(e.message, e.statusCode));
    } catch (e) {
      return Left(ServerFailure(e.toString(), null));
    }
  }

  @override
  Future<Either<Failure, DeletePatientResponseModel>> isFavoriteDoctor(
      {required int doctorId,
        required int patientId,
        required String action}) async {
    try {
      final result = await getUserPatinetListDropdownApi.isFavoriteDoctor(
          doctorId: doctorId, patientId: patientId, action: action);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message, e.statusCode));
    } on CancelTokenException catch (e) {
      return Left(CancelTokenFailure(e.message, e.statusCode));
    } catch (e) {
      return Left(ServerFailure(e.toString(), null));
    }
  }

  @override
  Future<Either<Failure, BookAppointmentResponse>> bookAppointment({required int doctorId, required bool isFromNurse}) async {
    try {
      final result = await getUserPatinetListDropdownApi.bookAppointment(
          doctorId: doctorId,isFromNurse: isFromNurse);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message, e.statusCode));
    } on CancelTokenException catch (e) {
      return Left(CancelTokenFailure(e.message, e.statusCode));
    } catch (e) {
      return Left(ServerFailure(e.toString(), null));
    }
  }

  @override
  Future<Either<Failure, GetEditAppointmentResponseData>> getEditAppointmentData({required int appointmentId}) async {
    try {
      final result = await getUserPatinetListDropdownApi.getEditAppointmentData(
          appointmentId: appointmentId);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message, e.statusCode));
    } on CancelTokenException catch (e) {
      return Left(CancelTokenFailure(e.message, e.statusCode));
    } catch (e) {
      return Left(ServerFailure(e.toString(), null));
    }
  }

  @override
  Future<Either<Failure, EmergencyPolicyResponseModel>> getEmergencyBookingPolicy() async {
    try {
      final result = await getUserPatinetListDropdownApi.getEmergencyBookingPolicy();
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message, e.statusCode));
    } on CancelTokenException catch (e) {
      return Left(CancelTokenFailure(e.message, e.statusCode));
    } catch (e) {
      return Left(ServerFailure(e.toString(), null));
    }

  }
}