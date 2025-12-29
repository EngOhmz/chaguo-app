# ScholarLinks

A modern, professional mobile marketplace platform that reverses the traditional school-marketing model. Instead of schools marketing themselves, parents market their talented and high-performing children, and schools compete to recruit them.

## 🎯 Overview

ScholarLinks connects exceptional students (academic excellence and/or special talents) with verified schools seeking high-value students. The platform provides a structured, trusted system that matches student excellence with school demand.

## ✨ Key Features

### For Parents
- **Child Profile Management**: Create and manage multiple child profiles
- **Profile Types**: Choose between Basic or Premium Assessed profiles
- **Assessment Services**: Purchase Talent Assessment, Academic Assessment, and Professional CV creation
- **School Interest Tracking**: View and manage school interest in your children
- **Professional Presentation**: Showcase your child's strengths professionally

### For Schools
- **Student Discovery**: Search and filter students by grade, performance, and talents
- **Verified Accounts**: Secure registration with document verification
- **Interest Requests**: Express interest in students through the platform
- **Quality Students**: Access pre-qualified, high-value students
- **Reduced Marketing Costs**: Find students without traditional marketing expenses

### For Admins
- **School Verification**: Review and verify school registrations
- **Communication Mediation**: Manage all parent-school communications
- **Commission Management**: Track and manage 15% commission on successful placements
- **Platform Oversight**: Monitor and manage platform operations

## 🏗️ Architecture

### Technology Stack
- **Framework**: Flutter 3.9+
- **State Management**: Provider
- **Navigation**: GoRouter
- **HTTP Client**: Dio
- **Local Storage**: SharedPreferences, Flutter Secure Storage
- **UI**: Material Design 3 with Google Fonts

### Project Structure
```
lib/
├── constants/          # App-wide constants
├── models/             # Data models (User, Child, School, Commission)
├── providers/          # State management providers
├── routes/             # Navigation configuration
├── screens/            # UI screens
│   ├── admin/          # Admin dashboard screens
│   ├── auth/           # Authentication screens
│   ├── parent/         # Parent dashboard screens
│   └── school/         # School dashboard screens
├── services/           # API and business logic services
├── theme/              # App theme and styling
├── utils/              # Utility functions
└── widgets/            # Reusable UI components
```

## 🚀 Getting Started

### Prerequisites
- Flutter SDK 3.9.0 or higher
- Dart SDK 3.9.0 or higher
- Android Studio / VS Code with Flutter extensions
- iOS development tools (for iOS builds)

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd student_marketplace
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

### Building for Production

**Android:**
```bash
flutter build apk --release
# or
flutter build appbundle --release
```

**iOS:**
```bash
flutter build ios --release
```

## 📱 User Roles

### Parent Role
- Register and manage child profiles
- Choose profile type (Basic/Premium)
- Purchase assessment services
- View school interest and offers
- Manage profile visibility

### School Role
- Register as verified institution
- Upload verification documents
- Search and filter students
- Express interest in students
- View student profiles (anonymized)

### Admin Role
- Verify school registrations
- Mediate communications
- Manage commissions
- Platform oversight and analytics

## 💰 Business Model

- **Commission Rate**: 15% of annual tuition fee
- **Payment Trigger**: When school confirms admission offer AND parent accepts
- **Revenue Stream**: Commission on successful student placements

## 🎨 Design System

### Color Palette
- **Primary**: Professional Blue (#2563EB)
- **Secondary**: Success Green (#10B981)
- **Accent**: Accent Orange (#F59E0B)
- **Error**: Red (#EF4444)

### Typography
- **Font Family**: Inter (Google Fonts)
- **Headings**: Bold, 18-32px
- **Body**: Regular, 14-16px

### Components
- Material Design 3 components
- Custom badges and indicators
- Responsive card layouts
- Mobile-first design approach

## 🔐 Security Features

- Secure authentication with token-based auth
- Encrypted local storage for sensitive data
- Role-based access control
- Document verification system
- Audit logs for critical operations

## 📋 Key Workflows

### Student Profile Creation
1. Parent registers account
2. Creates child profile with basic information
3. Optionally upgrades to Premium with assessments
4. Profile becomes visible to verified schools

### School Interest Process
1. School searches and finds student
2. School expresses interest (goes to admin)
3. Admin mediates communication
4. School makes offer through platform
5. Parent accepts/rejects offer
6. Commission calculated and invoiced

### School Verification
1. School registers account
2. Uploads registration and accreditation documents
3. Admin reviews documents
4. Admin approves/rejects verification
5. Verified schools can contact parents

## 🛠️ Development

### Adding New Features
1. Create models in `lib/models/`
2. Add services in `lib/services/`
3. Create providers in `lib/providers/`
4. Build screens in `lib/screens/`
5. Update routing in `lib/routes/app_router.dart`

### Code Style
- Follow Flutter/Dart style guidelines
- Use meaningful variable names
- Add comments for complex logic
- Keep widgets small and focused

## 📝 TODO / Future Enhancements

- [ ] Backend API integration
- [ ] Real-time notifications
- [ ] Payment gateway integration
- [ ] File upload functionality
- [ ] Push notifications
- [ ] Analytics dashboard
- [ ] Multi-language support
- [ ] Advanced search filters
- [ ] Messaging system
- [ ] Document viewer

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Submit a pull request

## 📄 License

This project is proprietary software. All rights reserved.

## 📞 Support

For support, email support@scholarlinks.com or create an issue in the repository.

---

**Built with ❤️ using Flutter**
