import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../models/user_model.dart';

class AuthService {
  static const _storage = FlutterSecureStorage();
  static const String _userKey = 'current_user';
  static const String _tokenKey = 'auth_token';

  Future<User?> getCurrentUser() async {
    try {
      final userJson = await _storage.read(key: _userKey);
      if (userJson == null) return null;
      // In a real app, you'd parse JSON here
      // For now, returning null as we'll use mock data
      return null;
    } catch (e) {
      return null;
    }
  }

  Future<bool> login(String email, String password, UserRole role) async {
    try {
      // Mock authentication - in real app, call API
      await Future.delayed(const Duration(seconds: 1));
      
      // Mock user based on role
      final user = User(
        id: 'user_${DateTime.now().millisecondsSinceEpoch}',
        email: email,
        name: email.split('@')[0],
        role: role,
        createdAt: DateTime.now(),
        isVerified: role == UserRole.admin || role == UserRole.school,
      );

      await _storage.write(key: _userKey, value: user.id);
      await _storage.write(key: _tokenKey, value: 'mock_token_${user.id}');
      
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> register({
    required String email,
    required String password,
    required String name,
    required UserRole role,
    String? phone,
  }) async {
    try {
      // Mock registration - in real app, call API
      await Future.delayed(const Duration(seconds: 1));
      
      final user = User(
        id: 'user_${DateTime.now().millisecondsSinceEpoch}',
        email: email,
        name: name,
        role: role,
        phone: phone,
        createdAt: DateTime.now(),
        isVerified: role == UserRole.admin,
      );

      await _storage.write(key: _userKey, value: user.id);
      await _storage.write(key: _tokenKey, value: 'mock_token_${user.id}');
      
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<void> logout() async {
    await _storage.delete(key: _userKey);
    await _storage.delete(key: _tokenKey);
  }

  Future<String?> getToken() async {
    return await _storage.read(key: _tokenKey);
  }
}

