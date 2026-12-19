import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../config/api_config.dart';
import '../constants/app_constants.dart';
import '../models/user_model.dart';

class AuthService {
  final _dio = ApiConfig.getDio();
  final _storage = const FlutterSecureStorage();

  // Login
  Future<Map<String, dynamic>> login(String email, String password) async {
    try {
      final response = await _dio.post(
        AppConstants.loginEndpoint,
        data: {
          'email': email,
          'password': password,
          'device_name': 'mobile_app',
        },
      );

      if (response.statusCode == 200) {
        final data = response.data;
        final token = data['token'] ?? data['access_token'];
        
        if (token != null) {
          await _storage.write(key: AppConstants.tokenKey, value: token);
        }
        
        if (data['user'] != null) {
          final user = UserModel.fromJson(data['user']);
          await _saveUser(user);
          return {'success': true, 'user': user, 'token': token};
        }
      }
      
      return {'success': false, 'message': 'Login failed'};
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }

  // Register
  Future<Map<String, dynamic>> register({
    required String name,
    required String email,
    required String password,
    required String passwordConfirmation,
  }) async {
    try {
      final response = await _dio.post(
        AppConstants.registerEndpoint,
        data: {
          'name': name,
          'email': email,
          'password': password,
          'password_confirmation': passwordConfirmation,
          'device_name': 'mobile_app',
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = response.data;
        final token = data['token'] ?? data['access_token'];
        
        if (token != null) {
          await _storage.write(key: AppConstants.tokenKey, value: token);
        }
        
        if (data['user'] != null) {
          final user = UserModel.fromJson(data['user']);
          await _saveUser(user);
          return {'success': true, 'user': user, 'token': token};
        }
      }
      
      return {'success': false, 'message': 'Registration failed'};
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }

  // Logout
  Future<bool> logout() async {
    try {
      await _dio.post(AppConstants.logoutEndpoint);
    } catch (_) {}
    
    await _storage.delete(key: AppConstants.tokenKey);
    await _storage.delete(key: AppConstants.userKey);
    
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(AppConstants.userKey);
    
    return true;
  }

  // Get Current User
  Future<UserModel?> getCurrentUser() async {
    try {
      final response = await _dio.get(AppConstants.profileEndpoint);
      if (response.statusCode == 200 && response.data['user'] != null) {
        final user = UserModel.fromJson(response.data['user']);
        await _saveUser(user);
        return user;
      }
    } catch (_) {}
    
    return await _getSavedUser();
  }

  // Check if Logged In
  Future<bool> isLoggedIn() async {
    final token = await _storage.read(key: AppConstants.tokenKey);
    return token != null && token.isNotEmpty;
  }

  // Save User
  Future<void> _saveUser(UserModel user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(AppConstants.userKey, _userToJson(user));
  }

  // Get Saved User
  Future<UserModel?> _getSavedUser() async {
    final prefs = await SharedPreferences.getInstance();
    final userJson = prefs.getString(AppConstants.userKey);
    if (userJson != null) {
      try {
        return UserModel.fromJson(_jsonFromUser(userJson));
      } catch (_) {}
    }
    return null;
  }

  String _userToJson(UserModel user) {
    return '{"id":${user.id},"name":"${user.name}","email":"${user.email}",'
        '"phone":"${user.phone ?? ''}","address_line1":"${user.addressLine1 ?? ''}",'
        '"address_line2":"${user.addressLine2 ?? ''}","city":"${user.city ?? ''}",'
        '"state":"${user.state ?? ''}","postal_code":"${user.postalCode ?? ''}",'
        '"country":"${user.country ?? ''}"}';
  }

  Map<String, dynamic> _jsonFromUser(String json) {
    // Simple JSON parsing
    final map = <String, dynamic>{};
    final cleaned = json.replaceAll('{', '').replaceAll('}', '');
    final pairs = cleaned.split(',');
    
    for (final pair in pairs) {
      final parts = pair.split(':');
      if (parts.length >= 2) {
        final key = parts[0].replaceAll('"', '').trim();
        final value = parts.sublist(1).join(':').replaceAll('"', '').trim();
        map[key] = value.isEmpty ? null : value;
      }
    }
    
    return map;
  }

  // Update Profile
  Future<Map<String, dynamic>> updateProfile({
    required String name,
    required String email,
    String? phone,
    String? addressLine1,
    String? addressLine2,
    String? city,
    String? state,
    String? postalCode,
    String? country,
  }) async {
    try {
      final response = await _dio.put(
        AppConstants.profileEndpoint,
        data: {
          'name': name,
          'email': email,
          'phone': phone,
          'address_line1': addressLine1,
          'address_line2': addressLine2,
          'city': city,
          'state': state,
          'postal_code': postalCode,
          'country': country,
        },
      );

      if (response.statusCode == 200) {
        if (response.data['user'] != null) {
          final user = UserModel.fromJson(response.data['user']);
          await _saveUser(user);
          return {'success': true, 'user': user};
        }
      }
      
      return {'success': false, 'message': 'Update failed'};
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }
}