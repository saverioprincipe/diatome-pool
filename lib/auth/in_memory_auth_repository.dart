import 'dart:async';
import '../models/app_user.dart';
import 'auth_repository.dart';

/// In-memory authentication repository for development and testing.
/// Accepts any valid email + password (min 6 chars).
/// No passwords are stored — only the resulting AppUser is kept.
/// Replace this class with FirebaseAuthRepository when ready.
class InMemoryAuthRepository implements AuthRepository {
  final _controller = StreamController<AppUser?>.broadcast();
  final Map<String, AppUser> _users = {};

  AppUser? _currentUser;

  @override
  Stream<AppUser?> get authStateChanges => _controller.stream;

  @override
  AppUser? get currentUser => _currentUser;

  @override
  Future<AuthResult> signIn({
    required String email,
    required String password,
  }) async {
    final trimmedEmail = email.trim().toLowerCase();

    if (!_isValidEmail(trimmedEmail)) {
      return const AuthResult.fail('Indirizzo email non valido.');
    }
    if (password.length < 6) {
      return const AuthResult.fail(
        'La password deve contenere almeno 6 caratteri.',
      );
    }

    // Retrieve or create the user (password is NOT stored)
    AppUser user;
    if (_users.containsKey(trimmedEmail)) {
      user = _users[trimmedEmail]!.copyWith(lastSignInAt: DateTime.now());
    } else {
      // First registered user becomes administrator; subsequent users are members
      final role = _users.isEmpty ? UserRole.administrator : UserRole.member;
      user = AppUser(
        id: _generateId(trimmedEmail),
        email: trimmedEmail,
        firstName: '',
        role: role,
        accountStatus: AccountStatus.active,
        profileCompleted: false,
        createdAt: DateTime.now(),
        lastSignInAt: DateTime.now(),
      );
    }

    _users[trimmedEmail] = user;
    _currentUser = user;
    _controller.add(user);

    return AuthResult.ok(user: user);
  }

  @override
  Future<void> signOut() async {
    _currentUser = null;
    _controller.add(null);
  }

  @override
  Future<AuthResult> signUp({
    required String email,
    required String password,
    required String firstName,
    String? lastName,
  }) async {
    final trimmedEmail = email.trim().toLowerCase();

    if (!_isValidEmail(trimmedEmail)) {
      return const AuthResult.fail('Indirizzo email non valido.');
    }
    if (password.length < 6) {
      return const AuthResult.fail(
        'La password deve contenere almeno 6 caratteri.',
      );
    }
    if (firstName.trim().isEmpty) {
      return const AuthResult.fail('Il nome è obbligatorio.');
    }

    // Check if email already exists
    if (_users.containsKey(trimmedEmail)) {
      return const AuthResult.fail('Esiste già un account con questa email.');
    }

    // Create new member account with pendingApproval status
    final newUser = AppUser(
      id: _generateId(trimmedEmail),
      email: trimmedEmail,
      firstName: firstName.trim(),
      lastName: lastName?.trim().isEmpty == true ? null : lastName?.trim(),
      role: UserRole.member,
      accountStatus: AccountStatus.pendingApproval,
      profileCompleted: true,
      createdAt: DateTime.now(),
      lastSignInAt: DateTime.now(),
    );

    _users[trimmedEmail] = newUser;
    _currentUser = newUser;
    _controller.add(newUser);

    return AuthResult.ok(user: newUser);
  }

  @override
  Future<void> requestPasswordReset({required String email}) async {
    // Records the request in memory; no actual email is sent.
    // When Firebase is integrated this will call sendPasswordResetEmail.
  }

  @override
  Future<AuthResult> completeProfile({
    required String firstName,
    String? lastName,
  }) async {
    if (_currentUser == null) {
      return const AuthResult.fail('Nessun utente autenticato.');
    }
    final updated = _currentUser!.copyWith(
      firstName: firstName.trim(),
      lastName: lastName?.trim().isEmpty == true ? null : lastName?.trim(),
      profileCompleted: true,
    );
    _users[updated.email] = updated;
    _currentUser = updated;
    _controller.add(updated);
    return AuthResult.ok(user: updated);
  }

  @override
  Future<AuthResult> updateProfile({
    required String firstName,
    String? lastName,
  }) async {
    if (_currentUser == null) {
      return const AuthResult.fail('Nessun utente autenticato.');
    }
    final updated = _currentUser!.copyWith(
      firstName: firstName.trim(),
      lastName: lastName?.trim().isEmpty == true ? null : lastName?.trim(),
    );
    _users[updated.email] = updated;
    _currentUser = updated;
    _controller.add(updated);
    return AuthResult.ok(user: updated);
  }

  // Used in tests to pre-populate a user with a specific status.
  void seedUserForTesting(AppUser user) {
    _users[user.email.toLowerCase()] = user;
  }

  static bool _isValidEmail(String email) {
    return RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email);
  }

  static String _generateId(String email) {
    return 'user_${email.replaceAll(RegExp(r'[^a-z0-9]'), '_')}';
  }
}
