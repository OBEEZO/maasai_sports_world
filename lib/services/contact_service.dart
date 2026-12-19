import '../config/api_config.dart';
import '../constants/app_constants.dart';

class ContactService {
  final _dio = ApiConfig.getDio();

  // Send Contact Message
  Future<Map<String, dynamic>> sendMessage({
    required String name,
    required String email,
    String? phone,
    required String subject,
    required String message,
  }) async {
    try {
      final response = await _dio.post(
        AppConstants.contactEndpoint,
        data: {
          'name': name,
          'email': email,
          'phone': phone,
          'subject': subject,
          'message': message,
        },
      );

      if (response.statusCode == 200) {
        return {'success': true, 'message': 'Message sent successfully'};
      }
      
      return {'success': false, 'message': 'Failed to send message'};
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }

  // Subscribe to Newsletter
  Future<Map<String, dynamic>> subscribeNewsletter(String email) async {
    try {
      final response = await _dio.post(
        AppConstants.newsletterEndpoint,
        data: {'email': email},
      );

      if (response.statusCode == 200) {
        return {'success': true, 'message': 'Subscribed successfully'};
      }
      
      return {'success': false, 'message': 'Failed to subscribe'};
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }
}