import 'package:dartz/dartz.dart';
import 'package:uyr_doctor/src/core/network/error/exceptions.dart';
import 'package:uyr_doctor/src/core/network/error/failures.dart';
import 'package:uyr_doctor/src/features/dashboard/appointment_list/data/data_sources/remote/get_appointment_list_impl_api.dart';
import 'package:uyr_doctor/src/features/dashboard/appointment_list/domain/models/appointment_list_response_model.dart';
import 'package:uyr_doctor/src/features/dashboard/appointment_list/domain/models/latest_appointment_response_model.dart';
import 'package:uyr_doctor/src/features/dashboard/appointment_list/domain/repositories/abstract_get_appointment_list_repository.dart';

class GetAppointmentListImplRepo extends AbstractGetAppointmentListRepository {
  final GetAppointmentListImplApi getAppointmentListApi;

  GetAppointmentListImplRepo(this.getAppointmentListApi);

  @override
  Future<Either<Failure, AppointmentListResponseModel>> getAppointmentList(
      {required int pageNo, required String role,required String status}) async {
    try {
      final result = await getAppointmentListApi.getAppointmentList(
          pageNo: pageNo, role: role,status: status);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message, e.statusCode));
    } on CancelTokenException catch (e) {
      return Left(CancelTokenFailure(e.message, e.statusCode));
    }
  }

  @override
  Future<Either<Failure, LatestAppointmentResponseModel>> getLatestAppointData() async {
    try {
      final result = await getAppointmentListApi.getLatestAppointmentData();
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message, e.statusCode));
    } on CancelTokenException catch (e) {
      return Left(CancelTokenFailure(e.message, e.statusCode));
    }
  }
}
