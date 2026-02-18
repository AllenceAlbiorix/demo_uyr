import 'package:uyr_doctor/src/shared/domain/models/get_user_detail_response.dart';

abstract class AbstractGetUserApi {
  // Post signin Api
  Future<GetUserDetailResponse> getUserDetail();
}
