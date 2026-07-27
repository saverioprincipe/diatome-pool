import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'history_screen.dart';
import 'calendar_screen.dart';
import 'notifications_screen.dart';
import 'settings_screen.dart';
import 'guides_hub_screen.dart';
import 'profile/user_profile_screen.dart';
import '../widgets/app_menu_sheet.dart';
import '../widgets/profile/logout_confirmation_sheet.dart';
import '../state/pool_app_state.dart';
import '../state/auth_state.dart';
import '../theme/app_theme.dart';

class AppRoot extends StatefulWidget {
  const AppRoot({super.key});

  @override
  State<AppRoot> createState() => _AppRootState();
}

class _AppRootState extends State<AppRoot> {
  int _currentIndex = 0;

  late final List<Widget> _screens;
  late PoolAppState _state;
  final _authState = AuthState();

  @override
  void initState() {
    super.initState();
    _state = PoolAppState();
    _state.addListener(_onStateChanged);
    _authState.addListener(_onStateChanged);
    _screens = [
      HomeScreen(
        onNavigate: _navigate,
        onOpenNotifications: _openNotifications,
        onOpenMenu: _openMenu,
      ),
      const CalendarScreen(),
      const HistoryScreen(),
      NotificationsScreen(onBackToHome: _backToHome),
    ];
  }

  @override
  void dispose() {
    _state.removeListener(_onStateChanged);
    _authState.removeListener(_onStateChanged);
    super.dispose();
  }

  void _onStateChanged() {
    if (mounted) {
      setState(() {});
    }
  }

  void _navigate(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  void _openNotifications() {
    setState(() {
      _currentIndex = 3;
    });
  }

  void _backToHome() {
    setState(() {
      _currentIndex = 0;
    });
  }

  void _openMenu() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => AppMenuSheet(
        currentUser: _authState.currentUser,
        onSettingsTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const SettingsScreen()),
          );
        },
        onGuidesTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const GuidesHubScreen()),
          );
        },
        onProfileTap: _openProfile,
        onLogoutTap: () => showLogoutConfirmation(context),
      ),
    );
  }

  void _openProfile() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const UserProfileScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: _FloatingBottomBar(
        currentIndex: _currentIndex,
        onTap: _navigate,
        unreadNotificationsCount: _state.unreadActiveNotificationsCount,
      ),
    );
  }
}

class _FloatingBottomBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;
  final int unreadNotificationsCount;

  const _FloatingBottomBar({
    required this.currentIndex,
    required this.onTap,
    required this.unreadNotificationsCount,
  });

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.background,
      child: SafeArea(
        top: false,
        minimum: const EdgeInsets.fromLTRB(18, 7, 18, 10),
        child: Align(
          alignment: Alignment.center,
          heightFactor: 1,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 440),
            child: Container(
              height: 78,
              decoration: BoxDecoration(
                color: const Color(0xFCFFFFFF),
                borderRadius: BorderRadius.circular(27),
                border: Border.all(color: const Color(0x99FFFFFF)),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x16071A46),
                    blurRadius: 24,
                    offset: Offset(0, 10),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _NavItem(
                    icon: Icons.home_rounded,
                    label: 'Home',
                    active: currentIndex == 0,
                    onTap: () => onTap(0),
                  ),
                  _NavItem(
                    icon: Icons.calendar_month_outlined,
                    label: 'Calendario',
                    active: currentIndex == 1,
                    onTap: () => onTap(1),
                  ),
                  _NavItem(
                    icon: Icons.history_rounded,
                    label: 'Storico',
                    active: currentIndex == 2,
                    onTap: () => onTap(2),
                  ),
                  _NavNotificationItem(
                    icon: Icons.notifications_none_rounded,
                    label: 'Notifiche',
                    active: currentIndex == 3,
                    badge: unreadNotificationsCount,
                    onTap: () => onTap(3),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool active;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = active ? AppColors.blue : AppColors.secondary;
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 2),
        child: GestureDetector(
          onTap: onTap,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: color, size: 27),
              const SizedBox(height: 4),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  label,
                  style: TextStyle(
                    color: color,
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavNotificationItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool active;
  final int badge;
  final VoidCallback onTap;

  const _NavNotificationItem({
    required this.icon,
    required this.label,
    required this.active,
    required this.badge,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = active ? AppColors.blue : AppColors.secondary;
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 2),
        child: GestureDetector(
          onTap: onTap,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Stack(
                children: [
                  Icon(icon, color: color, size: 27),
                  if (badge > 0)
                    Positioned(
                      right: 0,
                      top: 0,
                      child: Container(
                        padding: const EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          color: AppColors.blue,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          badge > 99 ? '99+' : badge.toString(),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 8,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 4),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  label,
                  style: TextStyle(
                    color: color,
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
