import '../config/api_config.dart';
import '../constants/app_constants.dart';
import '../models/cart_model.dart';

class CartService {
  final _dio = ApiConfig.getDio();

  // Get Cart
  Future<CartModel?> getCart() async {
    try {
      final response = await _dio.get(AppConstants.cartEndpoint);

      if (response.statusCode == 200 && response.data['data'] != null) {
        return CartModel.fromJson(response.data['data']);
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  // Add to Cart
  Future<Map<String, dynamic>> addToCart({
    required int productId,
    int quantity = 1,
    int? variantId,
  }) async {
    try {
      final response = await _dio.post(
        '${AppConstants.cartEndpoint}/add',
        data: {
          'product_id': productId,
          'quantity': quantity,
          if (variantId != null) 'variant_id': variantId,
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return {
          'success': true,
          'message': 'Added to cart',
          'cart_count': response.data['cart_count'] ?? 0,
        };
      }
      
      return {'success': false, 'message': 'Failed to add to cart'};
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }

  // Update Cart Item
  Future<Map<String, dynamic>> updateCartItem({
    required int itemId,
    required int quantity,
  }) async {
    try {
      final response = await _dio.put(
        '${AppConstants.cartEndpoint}/update',
        data: {
          'item_id': itemId,
          'quantity': quantity,
        },
      );

      if (response.statusCode == 200) {
        return {'success': true, 'message': 'Cart updated'};
      }
      
      return {'success': false, 'message': 'Failed to update cart'};
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }

  // Remove from Cart
  Future<Map<String, dynamic>> removeFromCart(int itemId) async {
    try {
      final response = await _dio.delete(
        '${AppConstants.cartEndpoint}/remove/$itemId',
      );

      if (response.statusCode == 200) {
        return {'success': true, 'message': 'Removed from cart'};
      }
      
      return {'success': false, 'message': 'Failed to remove item'};
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }

  // Clear Cart
  Future<Map<String, dynamic>> clearCart() async {
    try {
      final response = await _dio.delete(
        '${AppConstants.cartEndpoint}/clear',
      );

      if (response.statusCode == 200) {
        return {'success': true, 'message': 'Cart cleared'};
      }
      
      return {'success': false, 'message': 'Failed to clear cart'};
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }

  // Apply Coupon
  Future<Map<String, dynamic>> applyCoupon(String code) async {
    try {
      final response = await _dio.post(
        '${AppConstants.cartEndpoint}/apply-coupon',
        data: {'code': code},
      );

      if (response.statusCode == 200) {
        return {
          'success': true,
          'message': response.data['message'] ?? 'Coupon applied',
          'discount': response.data['discount'] ?? 0,
        };
      }
      
      return {'success': false, 'message': 'Invalid coupon code'};
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }
}