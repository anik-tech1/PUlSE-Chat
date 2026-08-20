import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:appwrite/appwrite.dart';
import 'package:appwrite/models.dart' as models;
import '../../services/auth/auth_service.dart';
import '../appwrite/appwrite_provider.dart';

class AuthState {
  final models.User? user;
  final bool isLoading;
  final String? error;

  const AuthState({this.user, this.isLoading = false, this.error});

  AuthState copyWith({models.User? user, bool? isLoading, String? error, bool clearError = false}) {
    return AuthState(
      user: user ?? this.user,
      isLoading: isLoading ?? this.isLoading,
      error: clearError ? null : (error ?? this.error),
    );
  }

  bool get isLoggedIn => user != null;
}

class AuthNotifier extends Notifier<AuthState> {
  @override
  AuthState build() {
    _checkSession();
    return const AuthState(isLoading: true);
  }

  AuthService get _authService => ref.read(authServiceProvider);

  void _checkSession() async {
    try {
      final user = await _authService.getCurrentUser();
      state = state.copyWith(user: user, isLoading: false, clearError: true);
    } catch (e) {
      state = state.copyWith(user: null, isLoading: false);
    }
  }

  Future<void> signIn({required String email, required String password}) async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      await _authService.deleteSessions();
    } catch (_) {}
    try {
      await _authService.createEmailPasswordSession(
        email: email,
        password: password,
      );
      final user = await _authService.getCurrentUser();
      state = state.copyWith(user: user, isLoading: false);
    } on AppwriteException catch (e) {
      state = state.copyWith(isLoading: false, error: e.message ?? 'Sign in failed');
      rethrow;
    } catch (e) {
      state = state.copyWith(isLoading: false, error: 'Failed to sign in');
      rethrow;
    }
  }

  Future<void> signUp({
    required String email,
    required String password,
    required String name,
    required String username,
  }) async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      await _authService.deleteSessions();
    } catch (_) {}
    try {
      final user = await _authService.createAccount(
        email: email,
        password: password,
        name: name,
      );

      await _authService.createEmailPasswordSession(
        email: email,
        password: password,
      );

      final profileError = await _createProfile(user.$id, username, name);

      final updatedUser = await _authService.getCurrentUser();
      state = state.copyWith(user: updatedUser, isLoading: false);

      if (profileError != null) {
        // Profile creation failed, user can still use the app
      }
    } on AppwriteException catch (e) {
      state = state.copyWith(isLoading: false, error: e.message ?? 'Sign up failed');
      rethrow;
    } catch (e) {
      state = state.copyWith(isLoading: false, error: 'Failed to create account: $e');
      rethrow;
    }
  }

  Future<String?> _createProfile(String userId, String username, String displayName) async {
    try {
      await _authService.createUserProfile(
        userId: userId,
        username: username,
        displayName: displayName,
      );
      return null;
    } catch (e) {
      return e.toString();
    }
  }

  Future<void> signOut() async {
    try {
      await _authService.deleteSessions();
      state = const AuthState();
    } catch (e) {
      state = state.copyWith(error: 'Failed to sign out');
    }
  }

  Future<void> updateOnlineStatus(String status) async {
    final userId = state.user?.$id;
    if (userId == null) return;
    await _authService.updateOnlineStatus(userId, status);
  }

  Future<void> updatePrivacySetting(String field, bool value) async {
    final userId = state.user?.$id;
    if (userId == null) return;
    await _authService.updatePrivacySetting(userId, field, value);
  }
}

final authProvider = NotifierProvider<AuthNotifier, AuthState>(() {
  return AuthNotifier();
});
