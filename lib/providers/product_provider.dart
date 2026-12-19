import 'package:flutter/material.dart';
import '../constants/app_constants.dart';
import '../models/product_model.dart';
import '../models/category_model.dart';
import '../services/product_service.dart';

class ProductProvider extends ChangeNotifier {
  final ProductService _productService = ProductService();

  // Featured Products
  List<ProductModel> _featuredProducts = [];
  List<ProductModel> get featuredProducts => _featuredProducts;

  // Best Sellers
  List<ProductModel> _bestSellers = [];
  List<ProductModel> get bestSellers => _bestSellers;

  // New Arrivals
  List<ProductModel> _newArrivals = [];
  List<ProductModel> get newArrivals => _newArrivals;

  // All Products
  List<ProductModel> _products = [];
  List<ProductModel> get products => _products;

  // Categories
  List<CategoryModel> _categories = [];
  List<CategoryModel> get categories => _categories;

  // Sports
  List<Map<String, dynamic>> _sports = [];
  List<Map<String, dynamic>> get sports => _sports;

  // Pagination
  int _currentPage = 1;
  int _lastPage = 1;
  bool _hasMore = true;
  int get currentPage => _currentPage;
  bool get hasMore => _hasMore;

  // Loading states
  bool _isLoadingFeatured = false;
  bool _isLoadingProducts = false;
  bool _isLoadingCategories = false;
  bool get isLoadingFeatured => _isLoadingFeatured;
  bool get isLoadingProducts => _isLoadingProducts;
  bool get isLoadingCategories => _isLoadingCategories;

  // Search
  String? _searchQuery;
  String? get searchQuery => _searchQuery;

  // Home data loading
  Future<void> loadHomeData() async {
    await Future.wait([
      loadFeaturedProducts(),
      loadBestSellers(),
      loadNewArrivals(),
      loadCategories(),
    ]);
  }

  // Load Featured Products
  Future<void> loadFeaturedProducts() async {
    print('🔥 loadFeaturedProducts START');
    _isLoadingFeatured = true;
    notifyListeners();

    try {
      _featuredProducts = await _productService.getFeaturedProducts();
      print('🔥 loadFeaturedProducts GOT ${_featuredProducts.length} items');
    } catch (e, stack) {
      print('🔥🔥🔥 loadFeaturedProducts ERROR: $e');
      print('🔥🔥🔥 STACK: $stack');
      _featuredProducts = [];
    }

    _isLoadingFeatured = false;
    notifyListeners();
    print('🔥 loadFeaturedProducts DONE');
  }

  // Load Best Sellers
  Future<void> loadBestSellers() async {
    print('🔥 loadBestSellers START');
    try {
      _bestSellers = await _productService.getBestSellers();
      print('🔥 loadBestSellers GOT ${_bestSellers.length} items');
      notifyListeners();
    } catch (e) {
      print('🔥 loadBestSellers ERROR: $e');
      _bestSellers = [];
    }
  }

  // Load New Arrivals
  Future<void> loadNewArrivals() async {
    print('🔥 loadNewArrivals START');
    try {
      _newArrivals = await _productService.getNewArrivals();
      print('🔥 loadNewArrivals GOT ${_newArrivals.length} items');
      notifyListeners();
    } catch (e) {
      print('🔥 loadNewArrivals ERROR: $e');
      _newArrivals = [];
    }
  }

  // Load Categories
  Future<void> loadCategories() async {
    print('🔥 loadCategories START');
    _isLoadingCategories = true;
    notifyListeners();

    try {
      _categories = await _productService.getCategories();
      print('🔥 loadCategories GOT ${_categories.length} items');
    } catch (e) {
      print('🔥 loadCategories ERROR: $e');
      _categories = [];
    }

    _isLoadingCategories = false;
    notifyListeners();
  }

  // Load Products (with filters)
  Future<void> loadProducts({
    bool refresh = false,
    String? category,
    String? collection,
    String? sport,
    String? search,
    String? sort,
  }) async {
    if (refresh) {
      _currentPage = 1;
      _hasMore = true;
      _products = [];
    }

    if (!_hasMore) return;

    _isLoadingProducts = true;
    _searchQuery = search;
    notifyListeners();

    try {
      final result = await _productService.getProducts(
        page: _currentPage,
        category: category,
        collection: collection,
        sport: sport,
        search: search,
        sort: sort,
      );

      if (result['success'] == true) {
        final List<ProductModel> newProducts = result['products'];

        if (refresh) {
          _products = newProducts;
        } else {
          _products.addAll(newProducts);
        }

        _currentPage = result['current_page'] ?? 1;
        _lastPage = result['last_page'] ?? 1;
        _hasMore = _currentPage < _lastPage;
      }
    } catch (e) {
      print('🔥 loadProducts ERROR: $e');
    }

    _isLoadingProducts = false;
    notifyListeners();
  }

  // Load More Products
  Future<void> loadMoreProducts({
    String? category,
    String? collection,
    String? sport,
    String? search,
    String? sort,
  }) async {
    if (_hasMore && !_isLoadingProducts) {
      _currentPage++;
      await loadProducts(
        category: category,
        collection: collection,
        sport: sport,
        search: search,
        sort: sort,
      );
    }
  }

  // Search Products
  Future<List<ProductModel>> searchProducts(String query) async {
    return await _productService.searchProducts(query);
  }

  // Get Single Product
  Future<ProductModel?> getProduct(int id) async {
    return await _productService.getProduct(id);
  }

  // Load Sports (with static fallback so the menu always renders)
  Future<void> loadSports() async {
    print('🏃 loadSports CALLED');
    try {
      final fromApi = await _productService.getSports();
      print('🏃 loadSports GOT ${fromApi.length} from API');

      // Fallback to static list if the API returns nothing
      _sports = fromApi.isNotEmpty ? fromApi : AppConstants.sports;
    } catch (e) {
      print('🏃 loadSports ERROR: $e — using static fallback');
      _sports = AppConstants.sports;
    }

    print('🏃 loadSports FINAL: ${_sports.length} sports');
    notifyListeners();
  }
}
