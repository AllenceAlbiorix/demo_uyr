import 'package:dartz/dartz.dart';
import 'package:uyr_doctor/src/core/network/error/exceptions.dart';
import 'package:uyr_doctor/src/core/network/error/failures.dart';
import 'package:uyr_doctor/src/features/add_patient/data/data_sources/remote/add_patient_impl_api.dart';
import 'package:uyr_doctor/src/features/add_patient/domain/models/add_patient_request_model.dart';
import 'package:uyr_doctor/src/features/add_patient/domain/models/add_patient_response_model.dart';
import 'package:uyr_doctor/src/features/add_patient/domain/models/get_patient_detail_response.dart';

import '../../domain/repositories/abstract_add_patient_repository.dart';

class AddPatientImplRepo extends AbstractAddPatientRepository {
  final AddPatientImplApi addPatientApi;

  AddPatientImplRepo(this.addPatientApi);

  @override
  Future<Either<Failure, AddPatientResponseModel>> addPatient(
      AddPatientRequestModel requestModel) async {
    try {
      final result = await addPatientApi.addPatient(requestModel);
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
  Future<Either<Failure, GetPatientDetailResponse>> getPatientDetail(int patientId) async {
    try {
      final result = await addPatientApi.getPatient(patientId);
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
  Future<Either<Failure, AddPatientResponseModel>> updatePatient(int patientId, AddPatientRequestModel requestModel) async {
    try {
      final result = await addPatientApi.updatePatient(patientId,requestModel);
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
