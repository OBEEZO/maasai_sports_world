import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../constants/app_constants.dart';

class ApiConfig {
  // 🔑 Single source of truth
  static const String baseUrl = 'https://maasaifootballworld.com/api/v1';
  static const String websiteUrl = 'https://maasaifootballworld.com';

  static Dio? _dioInstance;

  static Dio getDio() {
    if (_dioInstance != null) return _dioInstance!;

    _dioInstance = Dio(BaseOptions(
      baseUrl: baseUrl, // ✅ uses ApiConfig.baseUrl
      connectTimeout: AppConstants.apiTimeout, // ✅ reuse the constant
      receiveTimeout: AppConstants.apiTimeout,
      sendTimeout: AppConstants.apiTimeout,
      responseType: ResponseType.json,
      validateStatus: (status) => status != null && status < 500,
      headers: {
        'Accept': 'application/json, text/plain, */*',
        'Accept-Language': 'en-US,en;q=0.9',
        'Content-Type': 'application/json',
        'User-Agent':
            'Mozilla/5.0 (Linux; Android 13; SM-A135F) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Mobile Safari/537.36',
        'Referer': 'https://maasaifootballworld.com/',
        'Origin': 'https://maasaifootballworld.com',
        'Sec-Fetch-Dest': 'empty',
        'Sec-Fetch-Mode': 'cors',
        'Sec-Fetch-Site': 'same-origin',
      },
    ));

    _dioInstance!.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          try {
            const storage = FlutterSecureStorage();
            final token = await storage.read(key: AppConstants.tokenKey);
            if (token != null && token.isNotEmpty) {
              options.headers['Authorization'] = 'Bearer $token';
            }
          } catch (_) {}
          handler.next(options);
        },
        onError: (error, handler) async {
          // ✅ made async
          if (error.response?.statusCode == 401) {
            const storage = FlutterSecureStorage();
            await storage.delete(key: AppConstants.tokenKey); // ✅ awaited
          }
          handler.next(error);
        },
      ),
    );

    return _dioInstance!;
  }

  static void reset() {
    _dioInstance = null;
  }
}
