import 'dart:async';
import 'package:flutter/foundation.dart';
import '../auth/auth_repository.dart';
import '../models/app_user.dart';

enum AuthStatus {
  loading,
  unauthenticated,
  incompleteProfile,
  pendingApproval,
  active,
  disabled,
}

/// Manages authentication state for the entire application.
/// Singleton — access via AuthState().
/// Call initialize(repository) once at app startup.
class AuthState extends ChangeNotifier {
  static final AuthState _instance = AuthState._internal();

  factory AuthState() => _instance;

  AuthState._internal();

  AuthRepository? _repository;
  StreamSubscription<AppUser?>? _subscription;

  AuthStatus _status = AuthStatus.loading;
  AppUser? _currentUser;
  String? _errorMessage;
  bool _isBusy = false;
  bool _passwordResetRequested = false;

  AuthStatus get status => _status;
  AppUser? get currentUser => _currentUser;
  String? get errorMessage => _errorMessage;
  bool get isBusy => _isBusy;
  bool get passwordResetRequested => _passwordResetRequested;

  bool get isAuthenticated => _currentUser != null;

  /// Initializes the auth state with the given repository.
  /// Safe to call multiple times (replaces the previous subscription).
  void initialize(AuthRepository repository) {
    _subscription?.cancel();
    _repository = repository;
    _status = AuthStatus.loading;
    notifyListeners();

    // Brief delay so the splash screen can animate in before transitioning.
    Future.delayed(const Duration(milliseconds: 700), () {
      _applyUser(_repository!.currentUser);
      _subscription = _repository!.authStateChanges.listen(_applyUser);
    });
  }

  void _applyUser(AppUser? user) {
    _currentUser = user;
    _isBusy = false;

    if (user == null) {
      _status = AuthStatus.unauthenticated;
    } else if (!user.profileCompleted) {
      _status = AuthStatus.incompleteProfile;
    } else if (user.accountStatus == AccountStatus.pendingApproval) {
      _status = AuthStatus.pendingApproval;
    } else if (user.accountStatus == AccountStatus.disabled) {
      _status = AuthStatus.disabled;
    } else {
      _status = AuthStatus.active;
    }
    notifyListeners();
  }

  Future<void> signIn(String email, String password) async {
    if (_repository == null) return;
    _isBusy = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final result = await _repository!.signIn(
        email: email,
        password: password,
      );
      if (!result.success) {
        _errorMessage = result.errorMessage;
        _isBusy = false;
        notifyListeners();
      }
      // On success, _applyUser is called by the stream listener.
    } catch (_) {
      _errorMessage = 'Si è verificato un errore. Riprova più tardi.';
      _isBusy = false;
      notifyListeners();
    }
  }

  Future<void> signOut() async {
    if (_repository == null) return;
    await _repository!.signOut();
    _passwordResetRequested = false;
  }

  Future<String?> signUp({
    required String email,
    required String password,
    required String firstName,
    String? lastName,
  }) async {
    if (_repository == null) return 'Repository non inizializzato.';
    _isBusy = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final result = await _repository!.signUp(
        email: email,
        password: password,
        firstName: firstName,
        lastName: lastName,
      );
      if (!result.success) {
        _errorMessage = result.errorMessage;
        _isBusy = false;
        notifyListeners();
        return result.errorMessage;
      }
      // On success, _applyUser is called by the stream listener.
      return null;
    } catch (_) {
      _errorMessage = 'Si è verificato un errore. Riprova più tardi.';
      _isBusy = false;
      notifyListeners();
      return _errorMessage;
    }
  }

  Future<String?> requestPasswordReset(String email) async {
    if (_repository == null) return null;
    await _repository!.requestPasswordReset(email: email);
    _passwordResetRequested = true;
    notifyListeners();
    return null;
  }

  Future<String?> completeProfile(String firstName, String? lastName) async {
    if (_repository == null) return 'Repository non inizializzato.';
    _isBusy = true;
    notifyListeners();

    try {
      final result = await _repository!.completeProfile(
        firstName: firstName,
        lastName: lastName,
      );
      if (!result.success) return result.errorMessage;
      return null;
    } finally {
      _isBusy = false;
      notifyListeners();
    }
  }

  Future<String?> updateProfile(String firstName, String? lastName) async {
    if (_repository == null) return 'Repository non inizializzato.';
    _isBusy = true;
    notifyListeners();

    try {
      final result = await _repository!.updateProfile(
        firstName: firstName,
        lastName: lastName,
      );
      if (!result.success) return result.errorMessage;
      return null;
    } finally {
      _isBusy = false;
      notifyListeners();
    }
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  /// Resets the state for testing purposes.
  void resetForTesting() {
    _subscription?.cancel();
    _subscription = null;
    _repository = null;
    _status = AuthStatus.loading;
    _currentUser = null;
    _errorMessage = null;
    _isBusy = false;
    _passwordResetRequested = false;
  }
}
