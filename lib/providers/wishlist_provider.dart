import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../services/wishlist_service.dart';

class WishlistProvider extends ChangeNotifier {
  final WishlistService _wishlistService = WishlistService();

  List<ProductModel> _items = [];
  bool _isLoading = false;
  final Set<int> _wishlistIds = {};

  List<ProductModel> get items => _items;
  bool get isLoading => _isLoading;
  int get count => _items.length;

  bool isInWishlist(int productId) => _wishlistIds.contains(productId);

  // Load Wishlist
  Future<void> loadWishlist() async {
    _isLoading = true;
    notifyListeners();

    try {
      _items = await _wishlistService.getWishlist();
      _wishlistIds.clear();
      for (final item in _items) {
        _wishlistIds.add(item.id);
      }
    } catch (e) {
      _items = [];
    }

    _isLoading = false;
    notifyListeners();
  }

  // Add to Wishlist
  Future<bool> addToWishlist(int productId) async {
    try {
      final result = await _wishlistService.addToWishlist(productId);
      
      if (result['success'] == true) {
        _wishlistIds.add(productId);
        await loadWishlist();
        return true;
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  // Remove from Wishlist
  Future<bool> removeFromWishlist(int productId) async {
    try {
      final result = await _wishlistService.removeFromWishlist(productId);
      
      if (result['success'] == true) {
        _wishlistIds.remove(productId);
        _items.removeWhere((item) => item.id == productId);
        notifyListeners();
        return true;
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  // Toggle Wishlist
  Future<bool> toggleWishlist(int productId) async {
    if (isInWishlist(productId)) {
      return await removeFromWishlist(productId);
    } else {
      return await addToWishlist(productId);
    }
  }
}