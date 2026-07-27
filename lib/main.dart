import 'package:flutter/material.dart';

import 'auth/in_memory_auth_repository.dart';
import 'screens/auth/auth_gate.dart';
import 'state/auth_state.dart';
import 'theme/app_theme.dart';

void main() {
  // Initialize auth with in-memory repository.
  // Replace InMemoryAuthRepository with FirebaseAuthRepository
  // when Firebase Authentication is integrated.
  AuthState().initialize(InMemoryAuthRepository());
  runApp(const DiatomeApp());
}

class DiatomeApp extends StatelessWidget {
  const DiatomeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'DIATOMÉ',
      theme: AppTheme.light,
      home: const AuthGate(),
    );
  }
}
