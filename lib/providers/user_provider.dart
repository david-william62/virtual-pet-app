import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/models/user_model.dart';
import '../services/auth_service.dart';
import '../services/database_service.dart';

/// Provider for authentication service
final authServiceProvider = Provider((ref) => AuthService());

/// Provider for database service
final databaseServiceProvider = Provider((ref) => DatabaseService());

/// Provider for current authenticated user
final currentUserProvider = StateNotifierProvider<UserNotifier, AsyncValue<UserModel?>>((ref) {
  return UserNotifier(ref);
});

/// User state notifier
class UserNotifier extends StateNotifier<AsyncValue<UserModel?>> {
  final Ref _ref;
  final AuthService _authService = AuthService();
  final DatabaseService _databaseService = DatabaseService();

  UserNotifier(this._ref) : super(const AsyncValue.loading()) {
    _loadCurrentUser();
  }

  /// Load current user
  Future<void> _loadCurrentUser() async {
    try {
      final appwriteUser = await _authService.getCurrentUser();
      if (appwriteUser == null) {
        state = const AsyncValue.data(null);
        return;
      }

      final user = await _databaseService.getUser(appwriteUser.$id);
      state = AsyncValue.data(user);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  /// Create new user after registration
  Future<void> createUser(UserModel user) async {
    try {
      final createdUser = await _databaseService.createUser(user);
      state = AsyncValue.data(createdUser);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  /// Add currency
  Future<void> addCurrency(int amount) async {
    final currentUser = state.value;
    if (currentUser == null) return;

    final updatedUser = currentUser.addCurrency(amount);
    state = AsyncValue.data(updatedUser);

    try {
      await _databaseService.updateUser(updatedUser);
    } catch (e) {
      // Handle error
    }
  }

  /// Spend currency
  Future<bool> spendCurrency(int amount) async {
    final currentUser = state.value;
    if (currentUser == null) return false;

    if (currentUser.currency < amount) {
      return false; // Not enough currency
    }

    try {
      final updatedUser = currentUser.spendCurrency(amount);
      state = AsyncValue.data(updatedUser);
      await _databaseService.updateUser(updatedUser);
      return true;
    } catch (e) {
      return false;
    }
  }

  /// Logout
  Future<void> logout() async {
    await _authService.logout();
    state = const AsyncValue.data(null);
  }
}
