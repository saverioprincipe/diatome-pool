import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'screens/main_shell.dart';

void main() {
  runApp(const DiatomeApp());
}

class DiatomeApp extends StatelessWidget {
  const DiatomeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'DIATOMÉ',
      theme: AppTheme.lightTheme(),
      home: const MainShell(),
    );
  }
}
