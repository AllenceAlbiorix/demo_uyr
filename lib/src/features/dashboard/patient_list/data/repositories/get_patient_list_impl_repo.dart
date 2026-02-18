import 'package:dartz/dartz.dart';
import 'package:uyr_doctor/src/core/network/error/exceptions.dart';
import 'package:uyr_doctor/src/core/network/error/failures.dart';
import 'package:uyr_doctor/src/features/dashboard/patient_list/data/data_sources/remote/get_patient_list_impl_api.dart';
import 'package:uyr_doctor/src/features/dashboard/patient_list/domain/models/delete_patient_response_model.dart';
import 'package:uyr_doctor/src/features/dashboard/patient_list/domain/models/doctor_appointment_list_detail_response.dart';
import 'package:uyr_doctor/src/features/dashboard/patient_list/domain/models/get_patient_list_response_model.dart';
import 'package:uyr_doctor/src/features/dashboard/patient_list/domain/repositories/abstract_get_patient_list_repository.dart';

import '../../domain/models/doctor_appointment_list_response_model.dart';

class getPatientListImplRepo extends AbstractGetPatientListRepository {
  final GetPatientListImplApi getUserPatinetListApi;

  getPatientListImplRepo(this.getUserPatinetListApi);

/*  @override
  Future<Either<Failure, GetUserDetailResponse>> getUserDetail() async {
    try {
      final result = await getUserDetailApi.getUserDetail();
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message, e.statusCode));
    } on CancelTokenException catch (e) {
      return Left(CancelTokenFailure(e.message, e.statusCode));
    }
  }*/

  @override
  Future<Either<Failure, GetPatientListResponse>> getPatientDetail(
      {required int pageNo,String ? keyword}) async {
    try {
      final result =
          await getUserPatinetListApi.getPatientListDetail(pageNo: pageNo,keyword: keyword);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message, e.statusCode));
    } on CancelTokenException catch (e) {
      return Left(CancelTokenFailure(e.message, e.statusCode));
    }
  }

  @override
  Future<Either<Failure, DoctorAppointmentListResponseModel>>
      getDoctorAppointmentList({required int patientId}) async {
    try {
      final result = await getUserPatinetListApi.getDoctorAppointmentList(
          patientId: patientId);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message, e.statusCode));
    } on CancelTokenException catch (e) {
      return Left(CancelTokenFailure(e.message, e.statusCode));
    }
  }

  @override
  Future<Either<Failure, DoctorAppointmentListDetailResponseModel>>
      getDoctorAppointmentListDetail(
          {required int appointmentId, required String bookingFor}) async {
    try {
      final result = await getUserPatinetListApi.getDoctorAppointmentListDetail(
          appointmentId: appointmentId, bookingFor: bookingFor);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message, e.statusCode));
    } on CancelTokenException catch (e) {
      return Left(CancelTokenFailure(e.message, e.statusCode));
    }
  }

  @override
  Future<Either<Failure, DeletePatientResponseModel>> deletePatient(
      {int? patientId}) async {
    try {
      final result =
          await getUserPatinetListApi.deletePatient(patientId: patientId);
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
