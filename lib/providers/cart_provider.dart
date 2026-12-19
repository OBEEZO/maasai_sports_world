import 'package:flutter/material.dart';
import '../models/cart_model.dart';
import '../services/cart_service.dart';

class CartProvider extends ChangeNotifier {
  final CartService _cartService = CartService();

  CartModel? _cart;
  bool _isLoading = false;
  String? _errorMessage;
  double _discount = 0;
  String? _appliedCoupon;

  // Getters
  CartModel? get cart => _cart;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  double get discount => _discount;
  String? get appliedCoupon => _appliedCoupon;
  
  int get itemCount => _cart?.itemCount ?? 0;
  double get subtotal => _cart?.subtotal ?? 0.0;
  double get shippingCost => subtotal >= 100 ? 0.0 : 4.99;
  double get taxAmount => subtotal * 0.20;
  double get total => subtotal + shippingCost + taxAmount - _discount;
  
  List<CartItemModel> get items => _cart?.items ?? [];
  bool get isEmpty => items.isEmpty;

  // Load Cart
  Future<void> loadCart() async {
    _isLoading = true;
    notifyListeners();

    try {
      _cart = await _cartService.getCart();
    } catch (e) {
      _errorMessage = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }

  // Add to Cart
  Future<bool> addToCart({
    required int productId,
    int quantity = 1,
    int? variantId,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final result = await _cartService.addToCart(
        productId: productId,
        quantity: quantity,
        variantId: variantId,
      );

      if (result['success'] == true) {
        await loadCart();
        return true;
      } else {
        _errorMessage = result['message'] ?? 'Failed to add to cart';
        _isLoading = false;
        notifyListeners();
        return false;
      }
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Update Quantity
  Future<bool> updateQuantity(int itemId, int quantity) async {
    if (quantity < 1) return false;

    try {
      final result = await _cartService.updateCartItem(
        itemId: itemId,
        quantity: quantity,
      );

      if (result['success'] == true) {
        await loadCart();
        return true;
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  // Remove Item
  Future<bool> removeItem(int itemId) async {
    _isLoading = true;
    notifyListeners();

    try {
      final result = await _cartService.removeFromCart(itemId);
      
      if (result['success'] == true) {
        await loadCart();
        return true;
      }
      
      _isLoading = false;
      notifyListeners();
      return false;
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Clear Cart
  Future<bool> clearCart() async {
    try {
      final result = await _cartService.clearCart();
      if (result['success'] == true) {
        _cart = null;
        _discount = 0;
        _appliedCoupon = null;
        notifyListeners();
        return true;
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  // Apply Coupon
  Future<bool> applyCoupon(String code) async {
    _isLoading = true;
    notifyListeners();

    try {
      final result = await _cartService.applyCoupon(code);
      
      if (result['success'] == true) {
        _discount = double.tryParse(result['discount'].toString()) ?? 0.0;
        _appliedCoupon = code;
        _isLoading = false;
        notifyListeners();
        return true;
      } else {
        _errorMessage = result['message'];
        _isLoading = false;
        notifyListeners();
        return false;
      }
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Remove Coupon
  void removeCoupon() {
    _discount = 0;
    _appliedCoupon = null;
    notifyListeners();
  }

  // Clear Error
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}