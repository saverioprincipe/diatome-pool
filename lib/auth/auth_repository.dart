import '../models/app_user.dart';

/// Abstract authentication repository.
/// Replace InMemoryAuthRepository with FirebaseAuthRepository
/// when Firebase Authentication is integrated.
abstract class AuthRepository {
  /// Emits the current user whenever auth state changes.
  Stream<AppUser?> get authStateChanges;

  /// Returns the currently authenticated user, or null.
  AppUser? get currentUser;

  /// Signs in with email and password.
  Future<AuthResult> signIn({required String email, required String password});

  /// Signs out the current user.
  Future<void> signOut();

  /// Signs up a new user with email, password, and profile information.
  Future<AuthResult> signUp({
    required String email,
    required String password,
    required String firstName,
    String? lastName,
  });

  /// Requests a password reset for the given email.
  Future<void> requestPasswordReset({required String email});

  /// Completes the user profile after first sign-in.
  Future<AuthResult> completeProfile({
    required String firstName,
    String? lastName,
  });

  /// Updates the user profile.
  Future<AuthResult> updateProfile({
    required String firstName,
    String? lastName,
  });
}

/// Result of an authentication operation.
class AuthResult {
  final bool success;
  final AppUser? user;
  final String? errorMessage;

  const AuthResult.ok({this.user}) : success = true, errorMessage = null;

  const AuthResult.fail(this.errorMessage) : success = false, user = null;
}
