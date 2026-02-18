import 'package:dio/dio.dart';

import '../../../main.dart';
import 'dio_network.dart';
import 'error/exceptions.dart';

/// Common API Service Utilizing DioNetwork
class ApiService {
  static final ApiService _instance = ApiService._internal();

  Dio _dio = DioNetwork();

  ApiService._internal();

  factory ApiService({DioNetwork? dio}) {
    _instance._dio = dio ?? sl<DioNetwork>();
    return _instance;
  }

  /// GET Request
  Future<Response> get(
    String endpoint, {
    Map<String, dynamic>? queryParams,
    Options? options,
  }) async {
    try {
      final response = await _dio.get(endpoint,
          queryParameters: queryParams, options: options);
      return response;
    } on DioException catch (e) {
      _handleDioError(e);
    } catch (e) {
      throw ServerException(e.toString(), null);
    }
    throw ServerException("Unknown error", null);
  }

  /// POST Request
  Future<Response> post(
    String endpoint, {
    dynamic data,
    Options? options,
    Map<String, dynamic>? queryParams,
  }) async {
    try {
      print("-----------------------------${data}---------");
        final response = await _dio.post(endpoint, data: data);
      return response;
    } on DioException catch (e) {
      _handleDioError(e);
    } catch (e) {
      throw ServerException(e.toString(), null);
    }
    throw ServerException("Unknown error", null);
  }

  /// PUT Request
  Future<Response> put(
    String endpoint, {
    dynamic data,
    Map<String, dynamic>? queryParams,
  }) async {
    try {
      final response = await _dio.put(endpoint, data: data);
      return response;
    } on DioException catch (e) {
      _handleDioError(e);
    } catch (e) {
      throw ServerException(e.toString(), null);
    }
    throw ServerException("Unknown error", null);
  }

  /// DELETE Request
  Future<Response> delete(String endpoint,
      {dynamic data, Options? options}) async {
    try {
      final response = await _dio.delete(endpoint, data: data);
      return response;
    } on DioException catch (e) {
      _handleDioError(e);
    } catch (e) {
      throw ServerException(e.toString(), null);
    }
    throw ServerException("Unknown error", null);
  }

  void _handleDioError(DioException e) {
    List<String> allMessages = [];

    if (e.response?.data is Map) {
      final data = e.response!.data as Map;

      if (data["message"] is String) {
        allMessages.add(data["message"]);
      }

      if (data["errors"] is Map) {
        final errorsMap = data["errors"] as Map;
        for (var entry in errorsMap.entries) {
          final value = entry.value;
          if (value is List) {
            allMessages.addAll(value.map((e) => e.toString()));
          } else {
            allMessages.add(value.toString());
          }
        }
      }
    }

    if (allMessages.isEmpty && e.message != null) {
      allMessages.add(e.message!);
    }

    // Throwing just the joined string (to fit your current exception signature)
    final errorMessage = allMessages.join("\n");

    if (e.type == DioExceptionType.cancel) {
      throw CancelTokenException(errorMessage, e.response?.statusCode);
    } else {
      throw ServerException(errorMessage, e.response?.statusCode);
    }
  }
}
