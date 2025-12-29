import 'package:go_router/go_router.dart';
import '../models/user_model.dart';
import '../screens/auth/login_screen.dart';
import '../screens/auth/register_screen.dart';
import '../screens/auth/role_selection_screen.dart';
import '../screens/parent/parent_dashboard.dart';
import '../screens/parent/child_profile_screen.dart';
import '../screens/parent/add_child_screen.dart';
import '../screens/school/school_dashboard.dart';
import '../screens/school/student_search_screen.dart';
import '../screens/school/student_detail_screen.dart';
import '../screens/admin/admin_dashboard.dart';
import '../screens/admin/school_verification_screen.dart';
import '../screens/admin/commission_management_screen.dart';
import '../screens/settings/settings_screen.dart';
import '../screens/notifications/notifications_screen.dart';
import '../screens/splash_screen.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/splash',
    routes: [
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/role-selection',
        builder: (context, state) => const RoleSelectionScreen(),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) {
          final role = state.uri.queryParameters['role'];
          UserRole? userRole;
          if (role == 'parent') userRole = UserRole.parent;
          if (role == 'school') userRole = UserRole.school;
          if (role == 'admin') userRole = UserRole.admin;
          return LoginScreen(role: userRole);
        },
      ),
      GoRoute(
        path: '/register',
        builder: (context, state) {
          final role = state.uri.queryParameters['role'];
          UserRole? userRole;
          if (role == 'parent') userRole = UserRole.parent;
          if (role == 'school') userRole = UserRole.school;
          if (role == 'admin') userRole = UserRole.admin;
          return RegisterScreen(role: userRole);
        },
      ),
      // Parent Routes
      GoRoute(
        path: '/parent/dashboard',
        builder: (context, state) => const ParentDashboard(),
      ),
      GoRoute(
        path: '/parent/add-child',
        builder: (context, state) => const AddChildScreen(),
      ),
      GoRoute(
        path: '/parent/child/:id',
        builder: (context, state) {
          final childId = state.pathParameters['id']!;
          return ChildProfileScreen(childId: childId);
        },
      ),
      // School Routes
      GoRoute(
        path: '/school/dashboard',
        builder: (context, state) => const SchoolDashboard(),
      ),
      GoRoute(
        path: '/school/search',
        builder: (context, state) => const StudentSearchScreen(),
      ),
      GoRoute(
        path: '/school/student/:id',
        builder: (context, state) {
          final studentId = state.pathParameters['id']!;
          return StudentDetailScreen(studentId: studentId);
        },
      ),
      // Admin Routes
      GoRoute(
        path: '/admin/dashboard',
        builder: (context, state) => const AdminDashboard(),
      ),
      GoRoute(
        path: '/admin/verification',
        builder: (context, state) => const SchoolVerificationScreen(),
      ),
      GoRoute(
        path: '/admin/commissions',
        builder: (context, state) => const CommissionManagementScreen(),
      ),
      // Settings
      GoRoute(
        path: '/settings',
        builder: (context, state) => const SettingsScreen(),
      ),
      // Notifications
      GoRoute(
        path: '/notifications',
        builder: (context, state) => const NotificationsScreen(),
      ),
    ],
  );
}

