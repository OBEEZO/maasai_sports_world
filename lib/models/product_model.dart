class ProductModel {
  final int id;
  final String sku;
  final String name;
  final String slug;
  final String? shortDescription;
  final String? description;
  final double price;
  final double? salePrice;
  final bool isOnSale;
  final int stockQuantity;
  final bool isInStock;
  final String? featuredImage;
  final List<String> images;
  final String? category;
  final String? collection;
  final bool isFeatured;
  final bool isBestSeller;
  final bool isNewArrival;
  final double rating;
  final int reviewCount;

  ProductModel({
    required this.id,
    required this.sku,
    required this.name,
    required this.slug,
    this.shortDescription,
    this.description,
    required this.price,
    this.salePrice,
    required this.isOnSale,
    required this.stockQuantity,
    required this.isInStock,
    this.featuredImage,
    required this.images,
    this.category,
    this.collection,
    required this.isFeatured,
    required this.isBestSeller,
    required this.isNewArrival,
    required this.rating,
    required this.reviewCount,
  });

  double get currentPrice => isOnSale && salePrice != null ? salePrice! : price;

  int get discountPercentage {
    if (isOnSale && salePrice != null && price > 0) {
      return ((price - salePrice!) / price * 100).round();
    }
    return 0;
  }

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: _safeInt(json['id']),
      sku: _safeString(json['sku']),
      name: _safeString(json['name'], 'Untitled Product'),
      slug: _safeString(json['slug']),
      shortDescription: _safeStringOrNull(json['short_description']),
      description: _safeStringOrNull(json['description']),
      price: _safeDouble(json['price']),
      salePrice:
          json['sale_price'] == null ? null : _safeDouble(json['sale_price']),
      isOnSale: _safeBool(json['is_on_sale']),
      stockQuantity: _safeInt(json['stock_quantity']),
      isInStock: _safeBool(json['is_in_stock']),
      featuredImage: _safeStringOrNull(json['featured_image']),
      images: _safeStringList(json['images']),
      category: _safeStringOrNull(json['category']),
      collection: _safeStringOrNull(json['collection']),
      isFeatured: _safeBool(json['is_featured']),
      isBestSeller: _safeBool(json['is_best_seller']),
      isNewArrival: _safeBool(json['is_new_arrival']),
      rating: _safeDouble(json['rating']),
      reviewCount: _safeInt(json['review_count']),
    );
  }

  static int _safeInt(dynamic v) {
    if (v == null) return 0;
    if (v is int) return v;
    if (v is double) return v.toInt();
    if (v is String) return int.tryParse(v) ?? 0;
    return 0;
  }

  static double _safeDouble(dynamic v) {
    if (v == null) return 0.0;
    if (v is double) return v;
    if (v is int) return v.toDouble();
    if (v is String) return double.tryParse(v) ?? 0.0;
    return 0.0;
  }

  static bool _safeBool(dynamic v) {
    if (v == null) return false;
    if (v is bool) return v;
    if (v is int) return v == 1;
    if (v is String) return v == '1' || v.toLowerCase() == 'true';
    return false;
  }

  static String _safeString(dynamic v, [String fallback = '']) {
    if (v == null) return fallback;
    return v.toString();
  }

  static String? _safeStringOrNull(dynamic v) {
    if (v == null) return null;
    final s = v.toString();
    return s.isEmpty ? null : s;
  }

  static List<String> _safeStringList(dynamic v) {
    if (v is List) {
      return v.map((e) => e.toString()).toList();
    }
    return [];
  }
}
