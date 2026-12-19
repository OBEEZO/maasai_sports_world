import '../config/api_config.dart';
import '../constants/app_constants.dart';
import '../models/order_model.dart';

class OrderService {
  final _dio = ApiConfig.getDio();

  // Get Orders
  Future<List<OrderModel>> getOrders() async {
    try {
      final response = await _dio.get(AppConstants.ordersEndpoint);

      if (response.statusCode == 200) {
        return (response.data['data'] as List? ?? [])
            .map((json) => OrderModel.fromJson(json))
            .toList();
      }
      return [];
    } catch (e) {
      return [];
    }
  }

  // Get Single Order
  Future<OrderModel?> getOrder(int id) async {
    try {
      final response = await _dio.get('${AppConstants.ordersEndpoint}/$id');

      if (response.statusCode == 200 && response.data['data'] != null) {
        return OrderModel.fromJson(response.data['data']);
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  // Create Order / Checkout
  Future<Map<String, dynamic>> createOrder({
    required String firstName,
    required String lastName,
    required String email,
    required String phone,
    required String addressLine1,
    String? addressLine2,
    required String city,
    String? state,
    required String postalCode,
    required String country,
  }) async {
    try {
      final response = await _dio.post(
        AppConstants.checkoutEndpoint,
        data: {
          'first_name': firstName,
          'last_name': lastName,
          'email': email,
          'phone': phone,
          'address_line1': addressLine1,
          'address_line2': addressLine2,
          'city': city,
          'state': state,
          'postal_code': postalCode,
          'country': country,
          'payment_method': 'paypal',
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return {
          'success': true,
          'order_id': response.data['order_id'],
          'order_number': response.data['order_number'],
          'paypal_url': response.data['paypal_url'] ?? response.data['redirect_url'],
          'total': response.data['total'],
        };
      }
      
      return {'success': false, 'message': 'Order creation failed'};
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }

  // Verify Payment
  Future<Map<String, dynamic>> verifyPayment({
    required int orderId,
    required String token,
  }) async {
    try {
      final response = await _dio.post(
        '${AppConstants.checkoutEndpoint}/verify',
        data: {
          'order_id': orderId,
          'token': token,
        },
      );

      if (response.statusCode == 200) {
        return {'success': true, 'order': response.data['order']};
      }
      
      return {'success': false, 'message': 'Payment verification failed'};
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }
}