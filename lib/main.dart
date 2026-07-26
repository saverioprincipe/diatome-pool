import 'package:flutter/material.dart';

import 'screens/app_root.dart';
import 'theme/app_theme.dart';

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
      theme: AppTheme.light,
      home: const AppRoot(),
    );
  }
}
