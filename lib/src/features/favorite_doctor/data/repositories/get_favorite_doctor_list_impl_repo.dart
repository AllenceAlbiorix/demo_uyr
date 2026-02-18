import 'package:dartz/dartz.dart';
import 'package:uyr_doctor/src/core/network/error/exceptions.dart';
import 'package:uyr_doctor/src/core/network/error/failures.dart';
import 'package:uyr_doctor/src/features/dashboard/patient_list/domain/models/delete_patient_response_model.dart';
import 'package:uyr_doctor/src/features/favorite_doctor/data/data_sources/get_favorite_doctor_list_impl_api.dart';
import 'package:uyr_doctor/src/features/favorite_doctor/domain/models/confirm_and_pay_request_model.dart';
import 'package:uyr_doctor/src/features/favorite_doctor/domain/models/confirm_and_pay_response_model.dart';
import 'package:uyr_doctor/src/features/favorite_doctor/domain/models/favorite_doctor_response_model.dart';
import 'package:uyr_doctor/src/features/favorite_doctor/domain/models/final_create_appointment_response.dart';
import 'package:uyr_doctor/src/features/favorite_doctor/domain/models/final_get_appointment_response_model.dart';
import 'package:uyr_doctor/src/features/favorite_doctor/domain/models/payment_type_response_model.dart';
import 'package:uyr_doctor/src/features/favorite_doctor/domain/models/time_sloat_response_model.dart';
import 'package:uyr_doctor/src/features/favorite_doctor/domain/repositories/abstract_get_favorite_doctor_list_repository.dart';

class GetFavoriteDoctorListImplRepo
    extends AbstractGetFavoriteDoctorListReository {
  final GetFavoriteDoctorListImplApi getFavoriteDoctorListApi;

  GetFavoriteDoctorListImplRepo(this.getFavoriteDoctorListApi);

  @override
  Future<Either<Failure, FavoriteDoctorResponseModel>> getFavoriteDoctorDetail(
      {required int pageNo, required String role}) async {
    try {
      final result = await getFavoriteDoctorListApi.getFavoriteDoctorList(
          pageNo: pageNo, role: role);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message, e.statusCode));
    } on CancelTokenException catch (e) {
      return Left(CancelTokenFailure(e.message, e.statusCode));
    }
  }

  @override
  Future<Either<Failure, DeletePatientResponseModel>> deleteFavoriteDoctor(
      {required int doctorId,
      required int patientId,
      required String action}) async {
    try {
      final result = await getFavoriteDoctorListApi.deleteFavoriteDoctorItems(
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
  Future<Either<Failure, TimeSlotResponseModel>> timeSloat({required int doctorId,required String date}) async {
    try {
      final result = await getFavoriteDoctorListApi.timeSloatApi(
          doctorId: doctorId,date: date);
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
  Future<Either<Failure, FinalCreateAppointmentResponse>> finalCreateAppointment({required String appointmentDate, required String appointmentTime, required int doctorSuggestedId, required int doctorId, required String appointmentBookingType, required String charges, required String BookingFor}) async {
    try {
      final result = await getFavoriteDoctorListApi.finalCreateAppointment(
          appointmentDate: appointmentDate, appointmentTime: appointmentTime, doctorSuggestedId: doctorSuggestedId, doctorId: doctorId, appointmentBookingType: appointmentBookingType, charges: charges, BookingFor: BookingFor);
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
  Future<Either<Failure, FinalGetAppointmentResponseModel>> getBookingData({required int createAppointmentId}) async {
    try {
      final result = await getFavoriteDoctorListApi.getBookingData(createAppointmentId: createAppointmentId);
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
  Future<Either<Failure, PaymentTypeResponseModel>> paymentType({required String paymentType}) async {
    try {
      final result = await getFavoriteDoctorListApi.paymentType(paymentType: paymentType);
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
  Future<Either<Failure, ConfirmAndPayResponseModel>> confirmAndPay({required ConfirmAndPayRequestModel requestModel}) async {
    try {
      final result = await getFavoriteDoctorListApi.confirmAndPay(requestModel: requestModel);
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
  Future<Either<Failure, int>> doPayment({required String orderId}) async {
    try {
      final result = await getFavoriteDoctorListApi.doPayment(orderId: orderId);
      return Right(result); // return only statusCode
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message, e.statusCode));
    } on CancelTokenException catch (e) {
      return Left(CancelTokenFailure(e.message, e.statusCode));
    } catch (e) {
      return Left(ServerFailure(e.toString(), null));
    }
  }

  @override
  Future<Either<Failure, int>> stripeSuccesss({required String sessionId}) async {
    try {
      final result = await getFavoriteDoctorListApi.stripeSuccesss(sessionId: sessionId);
      return Right(result!); // return only statusCode
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message, e.statusCode));
    } on CancelTokenException catch (e) {
      return Left(CancelTokenFailure(e.message, e.statusCode));
    } catch (e) {
      return Left(ServerFailure(e.toString(), null));
    }
  }
}
