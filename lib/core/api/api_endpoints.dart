class ApiEndpoints {
  const ApiEndpoints._();

  // Auth
  static const String authRequestCode = 'auth/request-code';
  static const String authVerify = 'auth/verify';
  static const String authLogout = 'auth/logout';
  static const String authRefresh = 'auth/refresh';
  static const String authMe = 'auth/me';
  static const String authOnboarding = 'auth/onboarding';

  // Roles
  static const String roles = 'roles';

  // Locations
  static const String locationCities = 'locations/cities';

  // Notifications
  static const String notifications = 'notifications';
  static const String notificationsReadAll = 'notifications/read-all';
  static const String notificationsAll = 'notifications/all';
  static String notificationById(String id) => 'notifications/$id';

  // Orders
  static const String orders = 'orders';
  static String ordersStream(String orderId) => 'orders/$orderId/stream';
}
