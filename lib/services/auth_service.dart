import 'package:appwrite/appwrite.dart';
import 'package:appwrite/models.dart' as models;
import 'package:appwrite/enums.dart';
import 'appwrite_service.dart';

/// Authentication service handling user login and session management
class AuthService {
  final AppwriteService _appwrite = AppwriteService();

  /// Get current user session
  Future<models.User?> getCurrentUser() async {
    try {
      return await _appwrite.account.get();
    } catch (e) {
      return null;
    }
  }

  /// Check if user is logged in
  Future<bool> isLoggedIn() async {
    final user = await getCurrentUser();
    return user != null;
  }

  /// Create account with email and password
  Future<models.User> createAccount({
    required String email,
    required String password,
    required String name,
  }) async {
    try {
      final userId = ID.unique();
      await _appwrite.account.create(
        userId: userId,
        email: email,
        password: password,
        name: name,
      );
      
      // Auto-login after registration
      await login(email: email, password: password);
      
      return await _appwrite.account.get();
    } catch (e) {
      rethrow;
    }
  }

  /// Login with email and password
  Future<models.Session> login({
    required String email,
    required String password,
  }) async {
    try {
      return await _appwrite.account.createEmailPasswordSession(
        email: email,
        password: password,
      );
    } catch (e) {
      rethrow;
    }
  }

  /// Login with OAuth provider
  Future<void> loginWithOAuth(OAuthProvider provider) async {
    try {
      await _appwrite.account.createOAuth2Session(
        provider: provider,
      );
    } catch (e) {
      rethrow;
    }
  }

  /// Logout
  Future<void> logout() async {
    try {
      await _appwrite.account.deleteSession(sessionId: 'current');
    } catch (e) {
      rethrow;
    }
  }

  /// Send password recovery email
  Future<void> sendPasswordRecovery(String email) async {
    try {
      await _appwrite.account.createRecovery(
        email: email,
        url: 'https://your-app.com/reset-password', // TODO: Update with actual URL
      );
    } catch (e) {
      rethrow;
    }
  }

  /// Complete password recovery
  Future<void> completePasswordRecovery({
    required String userId,
    required String secret,
    required String password,
  }) async {
    try {
      await _appwrite.account.updateRecovery(
        userId: userId,
        secret: secret,
        password: password,
      );
    } catch (e) {
      rethrow;
    }
  }
}
