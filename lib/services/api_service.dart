import 'package:dio/dio.dart';
import '../config/api_config.dart';

class ApiException implements Exception {
  final String message;
  final int? statusCode;
  ApiException(this.message, {this.statusCode});

  @override
  String toString() => message;
}

class ApiService {
  final Dio _dio = ApiConfig.getDio();

  Future<Response> get(
    String endpoint, {
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      print('🌐 GET ${ApiConfig.baseUrl}$endpoint  params=$queryParameters');

      final response = await _dio.get(
        endpoint,
        queryParameters: queryParameters,
      );

      // 🔑 Log the ACTUAL URL Dio hit, not a manually reconstructed one
      print('✅ ${response.statusCode}  ${response.requestOptions.uri}');

      final data = response.data;
      if (data is Map && data['data'] is List) {
        print('   Items: ${(data['data'] as List).length}');
      } else if (data is List) {
        print('   Items: ${data.length}');
      } else {
        print('   Body type: ${data.runtimeType}');
      }

      return response;
    } on DioException catch (e) {
      _logError('GET', endpoint, e);
      throw ApiException(
        _handleError(e),
        statusCode: e.response?.statusCode,
      );
    }
  }

  Future<Response> post(
    String endpoint, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      print('🌐 POST ${ApiConfig.baseUrl}$endpoint');
      final response = await _dio.post(
        endpoint,
        data: data,
        queryParameters: queryParameters,
      );
      print('✅ POST ${response.statusCode}  ${response.requestOptions.uri}');
      return response;
    } on DioException catch (e) {
      _logError('POST', endpoint, e);
      throw ApiException(
        _handleError(e),
        statusCode: e.response?.statusCode,
      );
    }
  }

  Future<Response> put(String endpoint, {dynamic data}) async {
    try {
      final response = await _dio.put(endpoint, data: data);
      return response;
    } on DioException catch (e) {
      throw ApiException(
        _handleError(e),
        statusCode: e.response?.statusCode,
      );
    }
  }

  Future<Response> delete(String endpoint) async {
    try {
      final response = await _dio.delete(endpoint);
      return response;
    } on DioException catch (e) {
      throw ApiException(
        _handleError(e),
        statusCode: e.response?.statusCode,
      );
    }
  }

  void _logError(String method, String endpoint, DioException e) {
    print('❌ $method $endpoint failed');
    print('   Type:    ${e.type}');
    print('   Message: ${e.message}');
    print('   Status:  ${e.response?.statusCode}');
    print('   URL:     ${e.requestOptions.uri}');
    print('   Body:    ${e.response?.data}');
  }

  String _handleError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return 'Connection timeout. Please check your internet.';
      case DioExceptionType.badResponse:
        final statusCode = error.response?.statusCode;
        final data = error.response?.data;
        if (data is Map && data.containsKey('message')) {
          return data['message'].toString();
        }
        switch (statusCode) {
          case 400:
            return 'Bad request.';
          case 401:
            return 'Unauthorized.';
          case 403:
            return 'Access denied.';
          case 404:
            return 'Not found.';
          case 422:
            return 'Validation error.';
          case 500:
            return 'Server error.';
          default:
            return 'Error $statusCode';
        }
      case DioExceptionType.cancel:
        return 'Request cancelled.';
      case DioExceptionType.unknown:
        return 'No internet connection: ${error.message}';
      default:
        return 'Error: ${error.message}';
    }
  }
}
