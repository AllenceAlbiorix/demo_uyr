import 'package:dio/dio.dart';
import 'package:uyr_doctor/src/core/helper/helper.dart';
import 'package:uyr_doctor/src/core/network/error/exceptions.dart';
import 'package:uyr_doctor/src/core/network/web_service.dart';
import 'package:uyr_doctor/src/core/utils/constant/network_constant.dart';
import 'package:uyr_doctor/src/features/auth/otp_verification/data/data_sources/remote/abstract_verify_otp_api.dart';
import 'package:uyr_doctor/src/features/auth/otp_verification/domain/models/verify_otp_response_model.dart';

class VerifyOtpImplApi extends AbstractVerifyOtpApi {
  ApiService apiService;

  VerifyOtpImplApi(this.apiService);

  @override
  Future<VerifyOtpResponseModel> verifyOtp(
      String resetPasswordKey, String otp) async {
    try {
      final result = await apiService.post(
        verifyOtApi(),
        data: {"resetPasswordKey":resetPasswordKey,"otp":otp},
        options: Options(headers: Helper.getHeaders()),
      );

      if (result.data == null) {
        throw ServerException("Unknown Error", result.statusCode);
      }

      return VerifyOtpResponseModel.fromJson(result.data);
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(e.toString(), null);
    }
  }
}
