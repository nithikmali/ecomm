// lib/config/routes/route_config.dart

class RouteConfig {
  // Auth routes
  static const String splash = '/splash';
  static const String login = '/login';

  // User routes
  static const String home = '/home';
  static const String cart = '/cart';
  static const String product = '/product';
  static const String productDetail = '/product/:id';

  // Admin routes
  static const String adminDashboard = '/admin/dashboard';
  static const String adminProducts = '/admin/products';
  static const String adminUsers = '/admin/users';

  // Helper methods
  static String getProductDetailPath(String id) => '/product/$id';

  static bool isAdminRoute(String path) => path.startsWith('/admin');
  static bool isUserRoute(String path) =>
      path.startsWith('/home') ||
          path.startsWith('/cart') ||
          path.startsWith('/product');
}