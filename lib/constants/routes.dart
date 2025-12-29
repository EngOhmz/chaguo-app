class AppRoutes {
  // Auth Routes
  static const String splash = '/splash';
  static const String roleSelection = '/role-selection';
  static const String login = '/login';
  static const String register = '/register';

  // Parent Routes
  static const String parentDashboard = '/parent/dashboard';
  static const String addChild = '/parent/add-child';
  static String childProfile(String id) => '/parent/child/$id';

  // School Routes
  static const String schoolDashboard = '/school/dashboard';
  static const String studentSearch = '/school/search';
  static String studentDetail(String id) => '/school/student/$id';

  // Admin Routes
  static const String adminDashboard = '/admin/dashboard';
  static const String schoolVerification = '/admin/verification';
  static const String commissionManagement = '/admin/commissions';

  // Common Routes
  static const String settings = '/settings';
  static const String notifications = '/notifications';
}

