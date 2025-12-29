# ScholarLinks Setup Guide

## Quick Start

### 1. Install Dependencies
```bash
flutter pub get
```

### 2. Configure API Endpoint
Update `lib/constants/app_constants.dart` with your backend API URL:
```dart
static const String baseUrl = 'https://your-api-url.com';
```

### 3. Run the App
```bash
flutter run
```

## Testing Different User Roles

### Parent Account
- Email: `parent@test.com`
- Password: `password123`
- Role: Parent

### School Account
- Email: `school@test.com`
- Password: `password123`
- Role: School

### Admin Account
- Email: `admin@test.com`
- Password: `password123`
- Role: Admin

## Mock Data

The app currently uses mock data for demonstration. To connect to a real backend:

1. Update `lib/services/auth_service.dart` to call your authentication API
2. Create API service methods in `lib/services/api_service.dart`
3. Replace mock data in screens with API calls
4. Implement proper error handling

## Key Configuration Files

- `lib/constants/app_constants.dart` - App configuration
- `lib/theme/app_theme.dart` - Theme customization
- `lib/routes/app_router.dart` - Navigation routes
- `pubspec.yaml` - Dependencies

## Platform-Specific Setup

### Android
- Minimum SDK: 21
- Target SDK: Latest
- Update `android/app/build.gradle.kts` if needed

### iOS
- Minimum iOS: 12.0
- Update `ios/Runner/Info.plist` for permissions

## Environment Variables

For production, consider using:
- `flutter_dotenv` for environment variables
- Separate API endpoints for dev/staging/prod
- Secure storage for API keys

## Troubleshooting

### Dependencies Issues
```bash
flutter clean
flutter pub get
```

### Build Issues
```bash
flutter doctor
flutter pub upgrade
```

### Navigation Issues
- Check route definitions in `lib/routes/app_router.dart`
- Verify all screen imports are correct


