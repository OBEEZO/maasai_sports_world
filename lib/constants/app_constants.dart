class AppConstants {
  // Endpoints
  static const String loginEndpoint = '/login';
  static const String registerEndpoint = '/register';
  static const String logoutEndpoint = '/logout';
  static const String profileEndpoint = '/profile';
  static const String productsEndpoint = '/products';
  static const String categoriesEndpoint = '/categories';
  static const String sportsEndpoint = '/sports';
  static const String collectionsEndpoint = '/collections';
  static const String cartEndpoint = '/cart';
  static const String wishlistEndpoint = '/wishlist';
  static const String ordersEndpoint = '/orders';
  static const String checkoutEndpoint = '/checkout';
  static const String testimonialsEndpoint = '/testimonials';
  static const String blogEndpoint = '/blog';
  static const String faqEndpoint = '/faqs';
  static const String newsletterEndpoint = '/newsletter/subscribe';
  static const String contactEndpoint = '/contact';

  // Storage Keys
  static const String tokenKey = 'auth_token';
  static const String userKey = 'user_data';
  static const String cartKey = 'cart_data';
  static const String firstLaunchKey = 'first_launch';
  static const String languageKey = 'selected_language';
  static const String currencyKey = 'selected_currency';

  // App Info
  static const String appName = 'Maasai Sports World';
  static const String appVersion = '1.0.0';
  static const String appTagline = 'Handcrafted Sports Accessories from Kenya';

  // Contact
  static const String supportEmail = 'info@maasaifootballworld.com';
  static const String supportPhone = '+44 7462 916531';
  static const String whatsappNumber = '+447462916531';

  // Social Media
  static const String facebookUrl =
      'https://www.facebook.com/p/Maasai-Football-World-100031485380110/';
  static const String instagramUrl =
      'https://www.instagram.com/maasaifootballworld/';
  static const String twitterUrl = 'https://twitter.com/';
  static const String youtubeUrl = 'https://youtube.com/';

  // ✅ ADDED: Play Store URL
  static const String playStoreUrl =
      'https://play.google.com/store/apps/details?id=com.maasaisportsworld.app';

  // Timeouts
  static const Duration apiTimeout = Duration(seconds: 30);
  static const Duration splashDuration = Duration(seconds: 3);

  // Pagination
  static const int pageSize = 20;

  // Sports List
  static const List<Map<String, dynamic>> sports = [
    {'name': 'Football', 'icon': 'sports_soccer', 'slug': 'football'},
    {'name': 'Rugby', 'icon': 'sports_rugby', 'slug': 'rugby'},
    {'name': 'Running', 'icon': 'directions_run', 'slug': 'running'},
    {'name': 'Cricket', 'icon': 'sports_cricket', 'slug': 'cricket'},
    {'name': 'Basketball', 'icon': 'sports_basketball', 'slug': 'basketball'},
    {'name': 'Tennis', 'icon': 'sports_tennis', 'slug': 'tennis'},
    {'name': 'Athletics', 'icon': 'fitness_center', 'slug': 'athletics'},
    {'name': 'Cycling', 'icon': 'directions_bike', 'slug': 'cycling'},
  ];
}
