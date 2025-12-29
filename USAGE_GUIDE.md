# ScholarLinks - Usage Guide

## 🚀 Quick Start

### Running the App
```bash
flutter pub get
flutter run
```

### Testing Different Roles
- **Parent**: Use any email/password (mock auth)
- **School**: Use any email/password (mock auth)
- **Admin**: Use any email/password (mock auth)

## 📱 Using New Features

### Image Picker
```dart
// Show image picker dialog
ImagePickerDialog.show(
  context,
  onImageSelected: (File? file) {
    if (file != null) {
      // Handle selected image
      print('Image selected: ${file.path}');
    }
  },
);

// Or use service directly
final file = await ImagePickerService.pickImageFromGallery();
```

### File Picker
```dart
// Pick a PDF file
final pdfFile = await FilePickerService.pickPDF();

// Pick multiple documents
final documents = await FilePickerService.pickDocuments();

// Pick a single file
final file = await FilePickerService.pickFile(
  allowedExtensions: ['pdf', 'doc', 'docx'],
);
```

### Error Handling
```dart
// Show error message
ErrorHandler.showError(context, 'Something went wrong');

// Show success message
ErrorHandler.showSuccess(context, 'Operation successful');

// Handle API errors
try {
  // API call
} catch (e) {
  final message = ErrorHandler.getErrorMessage(e);
  ErrorHandler.showError(context, message);
}
```

### Confirmation Dialogs
```dart
final confirmed = await ConfirmationDialog.show(
  context,
  title: 'Delete Item',
  message: 'Are you sure you want to delete this item?',
  confirmText: 'Delete',
  cancelText: 'Cancel',
  confirmColor: AppTheme.errorColor,
);

if (confirmed == true) {
  // Proceed with deletion
}
```

### Loading Overlay
```dart
// Show loading overlay
LoadingOverlay.show(context, message: 'Loading...');

// Hide loading overlay
LoadingOverlay.hide(context);
```

### Pull to Refresh
```dart
PullToRefreshWrapper(
  onRefresh: () async {
    // Refresh data
    await fetchData();
  },
  child: ListView(
    children: [...],
  ),
)
```

### Search Bar
```dart
SearchBarWidget(
  hintText: 'Search students...',
  onChanged: (value) {
    // Handle search
  },
  onSubmitted: (value) {
    // Handle search submission
  },
)
```

### Formatting Utilities
```dart
// Format currency
FormatUtils.currency(50000); // $50,000
FormatUtils.compactCurrency(50000); // $50.0K

// Format dates
FormatUtils.date(DateTime.now()); // 15/12/2024
FormatUtils.relativeTime(DateTime.now().subtract(Duration(hours: 2))); // 2 hours ago

// Calculate age
FormatUtils.age(DateTime(2015, 5, 15)); // 9

// Format file size
FormatUtils.fileSize(1024 * 1024); // 1.0 MB
```

## 🎨 Widget Usage

### Network Image Widget
```dart
NetworkImageWidget(
  imageUrl: 'https://example.com/image.jpg',
  width: 100,
  height: 100,
  borderRadius: BorderRadius.circular(12),
)
```

### Empty State Widget
```dart
EmptyListWidget(
  icon: Icons.inbox,
  title: 'No Items',
  message: 'There are no items to display',
  actionLabel: 'Add Item',
  onAction: () {
    // Handle action
  },
)
```

### Verification Badge
```dart
VerificationBadge(
  status: SchoolVerificationStatus.verified,
  showLabel: true,
)
```

### Profile Type Badge
```dart
ProfileTypeBadge(
  profileType: ProfileType.premium,
  compact: false,
)
```

## 🔧 Services

### API Service
```dart
final apiService = ApiService();
apiService.initialize('https://api.example.com');

// GET request
final response = await apiService.get('/users');

// POST request
final response = await apiService.post('/users', data: userData);

// File upload
final response = await apiService.uploadFile(
  '/upload',
  filePath,
  fieldName: 'file',
);
```

### Storage Service
```dart
final storage = StorageService();

// Save data
await storage.saveString('key', 'value');
await storage.saveBool('isLoggedIn', true);
await storage.saveJson('user', userData);

// Retrieve data
final value = await storage.getString('key');
final isLoggedIn = await storage.getBool('isLoggedIn');
final user = await storage.getJson('user');
```

### Auth Service
```dart
final authService = AuthService();

// Login
await authService.login(email, password, UserRole.parent);

// Register
await authService.register(
  email: email,
  password: password,
  name: name,
  role: UserRole.parent,
);

// Get current user
final user = await authService.getCurrentUser();

// Logout
await authService.logout();
```

## 📝 Form Validation

### Using Validators
```dart
TextFormField(
  validator: Validators.email,
  // or
  validator: (value) => Validators.required(value, fieldName: 'Email'),
  // or
  validator: (value) => Validators.minLength(value, 8, fieldName: 'Password'),
)
```

## 🧭 Navigation

### Using Route Constants
```dart
import 'package:go_router/go_router.dart';
import '../constants/routes.dart';

// Navigate
context.go(AppRoutes.parentDashboard);
context.push(AppRoutes.addChild);
context.push(AppRoutes.childProfile('child_id'));
```

## 🎯 Best Practices

1. **Always check mounted before using context**
   ```dart
   if (!mounted) return;
   context.go('/route');
   ```

2. **Use ErrorHandler for consistent error messages**
   ```dart
   try {
     // operation
   } catch (e) {
     ErrorHandler.showError(context, ErrorHandler.getErrorMessage(e));
   }
   ```

3. **Use LoadingOverlay for async operations**
   ```dart
   LoadingOverlay.show(context);
   try {
     await performOperation();
   } finally {
     LoadingOverlay.hide(context);
   }
   ```

4. **Use FormatUtils for consistent formatting**
   ```dart
   Text(FormatUtils.currency(amount))
   Text(FormatUtils.relativeTime(date))
   ```

5. **Use PullToRefreshWrapper for lists**
   ```dart
   PullToRefreshWrapper(
     onRefresh: refreshData,
     child: ListView(...),
   )
   ```

## 🔐 Security Notes

- Never store sensitive data in SharedPreferences
- Use FlutterSecureStorage for tokens and passwords
- Always validate user input
- Sanitize file uploads
- Use HTTPS for API calls

## 🐛 Debugging

### Enable Debug Mode
```dart
// In main.dart
void main() {
  // Enable debug mode
  runApp(const ScholarLinksApp());
}
```

### Check Logs
```dart
print('Debug: $variable');
debugPrint('Debug: $variable'); // Better for Flutter
```

## 📚 Additional Resources

- [Flutter Documentation](https://flutter.dev/docs)
- [Material Design 3](https://m3.material.io/)
- [GoRouter Documentation](https://pub.dev/packages/go_router)
- [Provider Documentation](https://pub.dev/packages/provider)



