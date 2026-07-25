import 'package:flutter/material.dart';
import '../widgets/floating_bottom_navigation.dart';
import 'home_screen.dart';
import 'placeholder_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const HomeScreen(),
    const PlaceholderScreen(title: 'Calendario'),
    const PlaceholderScreen(title: 'Nuova voce'),
    const PlaceholderScreen(title: 'Storico'),
    const PlaceholderScreen(title: 'Guida'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          _screens[_currentIndex],
          FloatingBottomNavigation(
            currentIndex: _currentIndex,
            onTap: (index) {
              setState(() {
                _currentIndex = index;
              });
            },
          ),
        ],
      ),
    );
  }
}
