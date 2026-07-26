import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'metric_card.dart';

class StatusCard extends StatelessWidget {
  final double ph;
  final double chlorine;
  final int salt;
  final DateTime? lastUpdateTime;

  const StatusCard({
    super.key,
    required this.ph,
    required this.chlorine,
    required this.salt,
    this.lastUpdateTime,
  });

  @override
  Widget build(BuildContext context) {
    final updateText = lastUpdateTime != null
        ? 'Ultimo aggiornamento: ${lastUpdateTime!.day}/${lastUpdateTime!.month} '
            '${lastUpdateTime!.hour.toString().padLeft(2, '0')}:${lastUpdateTime!.minute.toString().padLeft(2, '0')}'
        : 'Ultimo aggiornamento: oggi, 08:30';

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(18, 18, 18, 16),
      decoration: BoxDecoration(
        color: const Color(0xFCFFFFFF),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: const Color(0xAAFFFFFF)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x18071A46),
            blurRadius: 30,
            offset: Offset(0, 14),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              const _SectionIcon(icon: Icons.waves_rounded, size: 44),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Stato piscina',
                      style: TextStyle(
                        color: AppColors.navy,
                        fontSize: 19,
                        fontWeight: FontWeight.w700,
                        letterSpacing: -0.2,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      updateText,
                      style: const TextStyle(
                        color: AppColors.secondary,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: MetricCard(
                  icon: Icons.text_fields_rounded,
                  label: 'pH',
                  value: ph.toStringAsFixed(1),
                  range: '7,2 – 7,6',
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: MetricCard(
                  icon: Icons.water_drop_outlined,
                  label: 'Cloro',
                  value: chlorine.toStringAsFixed(1),
                  unit: 'ppm',
                  range: '1,0 – 2,0',
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: MetricCard(
                  icon: Icons.bubble_chart_outlined,
                  label: 'Sale',
                  value: '$salt',
                  unit: 'ppm',
                  range: '2.700 – 4.000',
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          _TankRow(onInfoTap: () => _showTankInfo(context)),
        ],
      ),
    );
  }

  void _showTankInfo(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (context) {
        return const SafeArea(
          top: false,
          child: Padding(
            padding: EdgeInsets.fromLTRB(24, 4, 24, 28),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Tanica pH−',
                  style: TextStyle(
                    color: AppColors.navy,
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 12),
                Text(
                  'Controlla soltanto che la tanica non sia terminata. '
                  'Sostituiscila quando è vuota.',
                  style: TextStyle(
                    color: AppColors.secondary,
                    fontSize: 15,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _TankRow extends StatelessWidget {
  const _TankRow({required this.onInfoTap});

  final VoidCallback onInfoTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          const _SectionIcon(icon: Icons.science_outlined, size: 38),
          const SizedBox(width: 11),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Tanica pH−',
                  style: TextStyle(
                    color: AppColors.navy,
                    fontSize: 14.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                const Text(
                  'Ultimo controllo: OK',
                  style: TextStyle(
                    color: AppColors.secondary,
                    fontSize: 11.5,
                  ),
                ),
                const SizedBox(height: 2),
                GestureDetector(
                  onTap: onInfoTap,
                  child: const Text(
                    'Per saperne di più',
                    style: TextStyle(
                      color: AppColors.blue,
                      fontSize: 10.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
            decoration: BoxDecoration(
              color: AppColors.softGreen,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              'OK',
              style: TextStyle(
                color: AppColors.success,
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionIcon extends StatelessWidget {
  const _SectionIcon({required this.icon, required this.size});

  final IconData icon;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: const BoxDecoration(
        color: AppColors.softBlue,
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: AppColors.blue, size: size * 0.52),
    );
  }
}
