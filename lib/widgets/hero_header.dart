import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class HeroHeader extends StatelessWidget {
  final VoidCallback? onMenuTap;
  final VoidCallback? onNotificationsTap;
  final int unreadNotificationsCount;

  const HeroHeader({
    super.key,
    this.onMenuTap,
    this.onNotificationsTap,
    this.unreadNotificationsCount = 0,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 300,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            'assets/images/pool_hero.png',
            fit: BoxFit.cover,
            alignment: const Alignment(0.56, 0),
          ),
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xF4FFFFFF),
                  Color(0xB8FFFFFF),
                  Color(0x2AFFFFFF),
                  Color(0x00FFFFFF),
                ],
                stops: [0, 0.22, 0.58, 1],
              ),
            ),
          ),
          SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
              child: Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _RoundIconButton(
                        icon: Icons.menu_rounded,
                        semanticLabel: 'Apri menu',
                        onTap: onMenuTap ?? () {},
                      ),
                      const Expanded(
                        child: Padding(
                          padding: EdgeInsets.only(top: 10),
                          child: Text(
                            'Buongiorno, Saverio',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: AppColors.secondary,
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              letterSpacing: 0.1,
                            ),
                          ),
                        ),
                      ),
                      _RoundIconButton(
                        icon: Icons.notifications_none_rounded,
                        semanticLabel: unreadNotificationsCount > 0
                            ? 'Apri notifiche, $unreadNotificationsCount avviso${unreadNotificationsCount > 1 ? 'i' : ''} da leggere'
                            : 'Apri notifiche',
                        badge: unreadNotificationsCount,
                        onTap: onNotificationsTap ?? () {},
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Image.asset(
                    'assets/brand/diatome_logo_navy.png',
                    width: 196,
                    height: 52,
                    fit: BoxFit.contain,
                    filterQuality: FilterQuality.high,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _RoundIconButton extends StatelessWidget {
  const _RoundIconButton({
    required this.icon,
    required this.semanticLabel,
    required this.onTap,
    this.badge = 0,
  });

  final IconData icon;
  final String semanticLabel;
  final VoidCallback onTap;
  final int badge;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: semanticLabel,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(30),
          onTap: onTap,
          child: Ink(
            width: 56,
            height: 56,
            decoration: const BoxDecoration(
              color: Color(0xF7FFFFFF),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Color(0x13071A46),
                  blurRadius: 18,
                  offset: Offset(0, 8),
                ),
              ],
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Icon(icon, color: AppColors.navy, size: 28),
                if (badge > 0)
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Container(
                      constraints: const BoxConstraints(
                        minWidth: 20,
                        minHeight: 20,
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 4,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.blue,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Center(
                        child: Text(
                          badge > 9 ? '9+' : badge.toString(),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 9,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
