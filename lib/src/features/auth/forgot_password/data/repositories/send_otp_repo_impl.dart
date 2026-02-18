import 'package:dartz/dartz.dart';
import 'package:uyr_doctor/src/core/network/error/exceptions.dart';
import 'package:uyr_doctor/src/core/network/error/failures.dart';
import 'package:uyr_doctor/src/features/auth/forgot_password/data/data_sources/remote/send_otp_impl_api.dart';
import 'package:uyr_doctor/src/features/auth/forgot_password/domain/models/send_otp_response.dart';
import 'package:uyr_doctor/src/features/auth/forgot_password/domain/repositories/abstract_send_otp_repository.dart';

class SendOtpRepoImpl extends AbstractSendOtpRepository {
  final SendOtpImplApi sendOtpApi;

  SendOtpRepoImpl(this.sendOtpApi);


  @override
  Future<Either<Failure, SendOtpResponse>> sendOtp(String email) async {
    try {
      final result = await sendOtpApi.sendOtp(email);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message, e.statusCode));
    } on CancelTokenException catch (e) {
      return Left(CancelTokenFailure(e.message, e.statusCode));
    }
  }
}