import 'package:dartz/dartz.dart';
import 'package:uyr_doctor/src/core/network/error/failures.dart';
import 'package:uyr_doctor/src/shared/domain/models/get_user_detail_response.dart';

abstract class AbstractGetUserRepository {
  Future<Either<Failure, GetUserDetailResponse>> getUserDetail();
}
