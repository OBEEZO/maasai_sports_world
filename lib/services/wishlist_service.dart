import '../config/api_config.dart';
import '../constants/app_constants.dart';
import '../models/product_model.dart';

class WishlistService {
  final _dio = ApiConfig.getDio();

  // Get Wishlist
  Future<List<ProductModel>> getWishlist() async {
    try {
      final response = await _dio.get(AppConstants.wishlistEndpoint);

      if (response.statusCode == 200) {
        return (response.data['data'] as List? ?? [])
            .map((json) => ProductModel.fromJson(json))
            .toList();
      }
      return [];
    } catch (e) {
      return [];
    }
  }

  // Add to Wishlist
  Future<Map<String, dynamic>> addToWishlist(int productId) async {
    try {
      final response = await _dio.post(
        '${AppConstants.wishlistEndpoint}/add',
        data: {'product_id': productId},
      );

      if (response.statusCode == 200) {
        return {'success': true, 'message': 'Added to wishlist'};
      }
      
      return {'success': false, 'message': 'Failed to add to wishlist'};
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }

  // Remove from Wishlist
  Future<Map<String, dynamic>> removeFromWishlist(int productId) async {
    try {
      final response = await _dio.delete(
        '${AppConstants.wishlistEndpoint}/remove/$productId',
      );

      if (response.statusCode == 200) {
        return {'success': true, 'message': 'Removed from wishlist'};
      }
      
      return {'success': false, 'message': 'Failed to remove from wishlist'};
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }
}