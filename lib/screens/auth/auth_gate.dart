import 'package:flutter/material.dart';
import '../../state/auth_state.dart';
import '../../screens/app_root.dart';
import 'splash_screen.dart';
import 'login_screen.dart';
import 'complete_profile_screen.dart';
import 'pending_approval_screen.dart';
import 'disabled_account_screen.dart';

/// Root widget that reacts to AuthState changes and shows the correct screen.
/// No Navigator.push is used for auth transitions —
/// the widget tree is rebuilt automatically when status changes.
class AuthGate extends StatefulWidget {
  const AuthGate({super.key});

  @override
  State<AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends State<AuthGate> {
  final _authState = AuthState();

  @override
  void initState() {
    super.initState();
    _authState.addListener(_onAuthChanged);
  }

  @override
  void dispose() {
    _authState.removeListener(_onAuthChanged);
    super.dispose();
  }

  void _onAuthChanged() {
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 350),
      child: _buildForStatus(_authState.status),
    );
  }

  Widget _buildForStatus(AuthStatus status) {
    switch (status) {
      case AuthStatus.loading:
        return const SplashScreen(key: ValueKey('splash'));
      case AuthStatus.unauthenticated:
        return const LoginScreen(key: ValueKey('login'));
      case AuthStatus.incompleteProfile:
        return const CompleteProfileScreen(key: ValueKey('complete'));
      case AuthStatus.pendingApproval:
        return const PendingApprovalScreen(key: ValueKey('pending'));
      case AuthStatus.active:
        return const AppRoot(key: ValueKey('app'));
      case AuthStatus.disabled:
        return const DisabledAccountScreen(key: ValueKey('disabled'));
    }
  }
}
