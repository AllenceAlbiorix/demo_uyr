import 'package:dio/dio.dart';
import 'package:uyr_doctor/src/core/helper/helper.dart';
import 'package:uyr_doctor/src/core/network/error/exceptions.dart';
import 'package:uyr_doctor/src/core/network/web_service.dart';
import 'package:uyr_doctor/src/core/utils/constant/network_constant.dart';
import 'package:uyr_doctor/src/features/auth/forgot_password/data/data_sources/remote/abstract_send_otp_api.dart';
import 'package:uyr_doctor/src/features/auth/forgot_password/domain/models/send_otp_response.dart';

class SendOtpImplApi extends AbstractSendOtpApi {
  ApiService apiService;

  SendOtpImplApi(this.apiService);

  @override
  Future<SendOtpResponse> sendOtp(String email) async {
    try {
      final result = await apiService.post(
          sendOtpApi(),
        data: {"email": email},
        options: Options(headers: Helper.getHeaders()),
      );

      if (result.data == null) {
        throw ServerException("Unknown Error", result.statusCode);
      }

      return SendOtpResponse.fromJson(result.data);
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(e.toString(), null);
    }
  }
}
