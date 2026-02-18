import 'package:dartz/dartz.dart';
import 'package:uyr_doctor/src/core/network/error/exceptions.dart';
import 'package:uyr_doctor/src/core/network/error/failures.dart';
import 'package:uyr_doctor/src/features/auth/otp_verification/data/data_sources/remote/verify_otp_impl_api.dart';
import 'package:uyr_doctor/src/features/auth/otp_verification/domain/models/verify_otp_response_model.dart';

import '../../domain/repositories/abstract_verify_otp_repository.dart';

class VerifyOtpRepoImpl extends AbstractVerifyOtpRepository {
  final VerifyOtpImplApi verifyOtpApi;

  VerifyOtpRepoImpl(this.verifyOtpApi);

  @override
  Future<Either<Failure, VerifyOtpResponseModel>> verifyOtp(
      String resetPasswordKey, String otp) async {
    try {
      final result = await verifyOtpApi.verifyOtp(resetPasswordKey,otp);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message, e.statusCode));
    } on CancelTokenException catch (e) {
      return Left(CancelTokenFailure(e.message, e.statusCode));
    }
  }
}
