import 'package:dartz/dartz.dart';
import 'package:uyr_doctor/src/core/network/error/failures.dart';
import 'package:uyr_doctor/src/shared/data/data_sources/remote/get_user_impl_api.dart';
import 'package:uyr_doctor/src/shared/domain/models/get_user_detail_response.dart';
import 'package:uyr_doctor/src/shared/domain/repositories/abstract_get_user_repository.dart';

import '../../../core/network/error/exceptions.dart';

class getUserImplRepo extends AbstractGetUserRepository {
  final GetUserDetailImplApi getUserDetailApi;

  getUserImplRepo(this.getUserDetailApi);

  @override
  Future<Either<Failure, GetUserDetailResponse>> getUserDetail() async {
    try {
      final result = await getUserDetailApi.getUserDetail();
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message, e.statusCode));
    } on CancelTokenException catch (e) {
      return Left(CancelTokenFailure(e.message, e.statusCode));
    }
  }
}
