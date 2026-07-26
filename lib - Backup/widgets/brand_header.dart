import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class BrandHeader extends StatelessWidget {
  final VoidCallback? onSettingsTap;

  const BrandHeader({super.key, this.onSettingsTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'DIATOMÉ',
                style: Theme.of(context).textTheme.displayLarge,
              ),
              const SizedBox(height: 2),
              Text(
                'Care, beautifully organized.',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
          GestureDetector(
            onTap: onSettingsTap,
            child: Container(
              padding: const EdgeInsets.all(8),
              child: Icon(
                Icons.settings_outlined,
                color: AppTheme.dark,
                size: 24,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
