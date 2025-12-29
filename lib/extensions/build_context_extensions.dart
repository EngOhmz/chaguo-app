import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../theme/app_theme.dart';

extension BuildContextExtensions on BuildContext {
  /// Get theme colors
  ColorScheme get colors => Theme.of(this).colorScheme;
  TextTheme get textTheme => Theme.of(this).textTheme;

  /// Show snackbar
  void showSnackBar(String message, {Color? backgroundColor}) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: backgroundColor ?? AppTheme.primaryColor,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  /// Show error snackbar
  void showError(String message) {
    showSnackBar(message, backgroundColor: AppTheme.errorColor);
  }

  /// Show success snackbar
  void showSuccess(String message) {
    showSnackBar(message, backgroundColor: AppTheme.verifiedColor);
  }

  /// Show warning snackbar
  void showWarning(String message) {
    showSnackBar(message, backgroundColor: AppTheme.warningColor);
  }

  /// Get screen size
  Size get screenSize => MediaQuery.of(this).size;
  double get screenWidth => screenSize.width;
  double get screenHeight => screenSize.height;

  /// Check if screen is mobile
  bool get isMobile => screenWidth < 600;

  /// Check if screen is tablet
  bool get isTablet => screenWidth >= 600 && screenWidth < 1200;

  /// Check if screen is desktop
  bool get isDesktop => screenWidth >= 1200;

  /// Navigate with go_router
  void goTo(String location) => go(location);
  void pushTo(String location) => push(location);
  void popRoute() => pop();
}



