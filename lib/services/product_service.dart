import 'package:dio/dio.dart';

import '../config/api_config.dart';
import '../constants/app_constants.dart';
import '../models/product_model.dart';
import '../models/category_model.dart';

class ProductService {
  final Dio _dio = ApiConfig.getDio();

  // Get Products
  Future<Map<String, dynamic>> getProducts({
    int page = 1,
    int perPage = 20,
    String? category,
    String? collection,
    String? sport,
    String? search,
    String? sort,
    double? minPrice,
    double? maxPrice,
  }) async {
    try {
      final queryParams = <String, dynamic>{
        'page': page,
        'per_page': perPage,
      };

      if (category != null) queryParams['category'] = category;
      if (collection != null) queryParams['collection'] = collection;
      if (sport != null) queryParams['sport'] = sport;
      if (search != null && search.isNotEmpty) queryParams['search'] = search;
      if (sort != null) queryParams['sort'] = sort;
      if (minPrice != null) queryParams['min_price'] = minPrice;
      if (maxPrice != null) queryParams['max_price'] = maxPrice;

      final response = await _dio.get(
        AppConstants.productsEndpoint,
        queryParameters: queryParams,
      );

      if (response.statusCode == 200) {
        final data = response.data;

        // Handle both { data: [...] } and plain [...] responses
        final List<dynamic> rawList = _extractList(data);

        final products = <ProductModel>[];
        for (final item in rawList) {
          if (item is Map) {
            try {
              products.add(
                ProductModel.fromJson(Map<String, dynamic>.from(item)),
              );
            } catch (_) {
              // skip malformed product
            }
          }
        }

        return {
          'success': true,
          'products': products,
          'current_page': data is Map ? (data['current_page'] ?? 1) : 1,
          'last_page': data is Map ? (data['last_page'] ?? 1) : 1,
          'total': data is Map
              ? (data['total'] ?? products.length)
              : products.length,
        };
      }

      return {'success': false, 'message': 'Failed to load products'};
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }

  // Get Featured Products
  Future<List<ProductModel>> getFeaturedProducts() async {
    print('🌐 CALLING getFeaturedProducts');
    try {
      final response =
          await _dio.get('${AppConstants.productsEndpoint}/featured');
      print('🌐 STATUS: ${response.statusCode}');
      print('🌐 DATA TYPE: ${response.data.runtimeType}');
      print('🌐 DATA: ${response.data}');
      final products = _extractProducts(response);
      print('🌐 PARSED: ${products.length} products');
      return products;
    } catch (e, stack) {
      print('🌐🌐🌐 ERROR: $e');
      print('🌐🌐🌐 STACK: $stack');
      return [];
    }
  }

  // Get Best Sellers
  Future<List<ProductModel>> getBestSellers() async {
    try {
      final response =
          await _dio.get('${AppConstants.productsEndpoint}/best-sellers');
      return _extractProducts(response);
    } catch (_) {
      return [];
    }
  }

  // Get New Arrivals
  Future<List<ProductModel>> getNewArrivals() async {
    try {
      final response =
          await _dio.get('${AppConstants.productsEndpoint}/new-arrivals');
      return _extractProducts(response);
    } catch (_) {
      return [];
    }
  }

  // Safely extract a list from various response shapes
  List<dynamic> _extractList(dynamic raw) {
    if (raw is Map) {
      final data = raw['data'];
      if (data is List) return data;
      return const [];
    }
    if (raw is List) return raw;
    return const [];
  }

  List<ProductModel> _extractProducts(Response response) {
    try {
      final list = _extractList(response.data);
      final products = <ProductModel>[];

      for (final item in list) {
        if (item is Map) {
          try {
            products.add(
              ProductModel.fromJson(Map<String, dynamic>.from(item)),
            );
          } catch (_) {
            // skip malformed product
          }
        }
      }
      return products;
    } catch (_) {
      return [];
    }
  }

  // Get Single Product
  Future<ProductModel?> getProduct(int id) async {
    try {
      final response = await _dio.get('${AppConstants.productsEndpoint}/$id');

      if (response.statusCode == 200 &&
          response.data is Map &&
          response.data['data'] != null) {
        return ProductModel.fromJson(
          Map<String, dynamic>.from(response.data['data']),
        );
      }
      return null;
    } catch (_) {
      return null;
    }
  }

  // Get Product by Slug
  Future<ProductModel?> getProductBySlug(String slug) async {
    try {
      final response = await _dio.get(
        '${AppConstants.productsEndpoint}/slug/$slug',
      );

      if (response.statusCode == 200 &&
          response.data is Map &&
          response.data['data'] != null) {
        return ProductModel.fromJson(
          Map<String, dynamic>.from(response.data['data']),
        );
      }
      return null;
    } catch (_) {
      return null;
    }
  }

  // Get Categories
  Future<List<CategoryModel>> getCategories() async {
    try {
      final response = await _dio.get(AppConstants.categoriesEndpoint);

      if (response.statusCode == 200) {
        final list = _extractList(response.data);
        final categories = <CategoryModel>[];

        for (final item in list) {
          if (item is Map) {
            try {
              categories.add(
                CategoryModel.fromJson(Map<String, dynamic>.from(item)),
              );
            } catch (_) {
              // skip malformed category
            }
          }
        }
        return categories;
      }
      return [];
    } catch (_) {
      return [];
    }
  }

  // Get Sports
  Future<List<Map<String, dynamic>>> getSports() async {
    try {
      final response = await _dio.get(AppConstants.sportsEndpoint);

      if (response.statusCode == 200) {
        final list = _extractList(response.data);
        return list
            .whereType<Map>()
            .map((e) => Map<String, dynamic>.from(e))
            .toList();
      }
      return [];
    } catch (_) {
      return [];
    }
  }

  // Search Products
  Future<List<ProductModel>> searchProducts(String query) async {
    try {
      final response = await _dio.get(
        AppConstants.productsEndpoint,
        queryParameters: {'search': query, 'per_page': 20},
      );

      if (response.statusCode == 200) {
        return _extractProducts(response);
      }
      return [];
    } catch (_) {
      return [];
    }
  }
}
