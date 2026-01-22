class Routes {
  Routes._();

  static const String login = '/login';
  static const String register = '/register';
  static const String restaurants = '/restaurants';
  static const String restaurantDetails = ':id';
  static const String menu = '/menu';
  static const String cart = '/cart';
  static const String checkout = '/cart/checkout';
  static const String orderSuccess = '/order-success';
  static const String orders = '/orders';
  static const String orderTracking = '/orders/:id/track';
  static const String orderReview = '/orders/:id/review';
  static const String profile = '/profile';
}
