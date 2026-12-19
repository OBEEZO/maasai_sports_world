import 'product_model.dart';

class CartItemModel {
  final int id;
  final ProductModel product;
  final int quantity;
  final double price;
  final Map<String, dynamic>? attributes;

  CartItemModel({
    required this.id,
    required this.product,
    required this.quantity,
    required this.price,
    this.attributes,
  });

  double get total => price * quantity;

  factory CartItemModel.fromJson(Map<String, dynamic> json) {
    return CartItemModel(
      id: json['id'] ?? 0,
      product: ProductModel.fromJson(json['product']),
      quantity: json['quantity'] ?? 1,
      price: double.tryParse(json['price'].toString()) ?? 0.0,
      attributes: json['attributes'],
    );
  }
}

class CartModel {
  final int id;
  final List<CartItemModel> items;
  final double subtotal;

  CartModel({
    required this.id,
    required this.items,
    required this.subtotal,
  });

  int get itemCount => items.fold(0, (sum, item) => sum + item.quantity);

  factory CartModel.fromJson(Map<String, dynamic> json) {
    return CartModel(
      id: json['id'] ?? 0,
      items: (json['items'] as List? ?? [])
          .map((item) => CartItemModel.fromJson(item))
          .toList(),
      subtotal: double.tryParse(json['subtotal'].toString()) ?? 0.0,
    );
  }
}