import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class InterventionsCard extends StatelessWidget {
  const InterventionsCard({super.key});

  static const _items = [
    _Intervention(Icons.filter_alt_outlined, 'Pulizia prefiltro', 'Domani'),
    _Intervention(Icons.delete_outline_rounded, 'Pulizia filtro', 'Tra 7 giorni'),
    _Intervention(Icons.eco_outlined, 'Antialga', 'Tra 3 giorni'),
    _Intervention(Icons.pool_outlined, 'Pulizia piscina', 'Tra 7 giorni'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 17, 16, 8),
      decoration: BoxDecoration(
        color: const Color(0xFCFFFFFF),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: const Color(0xAAFFFFFF)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x14071A46),
            blurRadius: 26,
            offset: Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: const BoxDecoration(
                  color: AppColors.softBlue,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.calendar_month_outlined,
                  color: AppColors.blue,
                  size: 22,
                ),
              ),
              const SizedBox(width: 11),
              const Expanded(
                child: Text(
                  'Prossimi interventi',
                  style: TextStyle(
                    color: AppColors.navy,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              GestureDetector(
                onTap: () {},
                child: const Text(
                  'Vedi calendario',
                  style: TextStyle(
                    color: AppColors.blue,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Container(
            decoration: BoxDecoration(
              color: const Color(0xFFFDFEFF),
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: const Color(0x88E5ECF4)),
            ),
            child: Column(
              children: List.generate(_items.length, (index) {
                return Column(
                  children: [
                    _InterventionRow(item: _items[index]),
                    if (index != _items.length - 1)
                      const Divider(
                        height: 1,
                        indent: 54,
                        color: AppColors.border,
                      ),
                  ],
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}

class _InterventionRow extends StatelessWidget {
  const _InterventionRow({required this.item});

  final _Intervention item;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(11, 9, 10, 9),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: const BoxDecoration(
              color: AppColors.softBlue,
              shape: BoxShape.circle,
            ),
            child: Icon(item.icon, color: AppColors.blue, size: 18),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              item.label,
              style: const TextStyle(
                color: AppColors.navy,
                fontSize: 14.5,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Text(
            item.when,
            style: const TextStyle(
              color: AppColors.secondary,
              fontSize: 12.5,
            ),
          ),
          const SizedBox(width: 4),
          const Icon(
            Icons.chevron_right_rounded,
            color: AppColors.secondary,
            size: 18,
          ),
        ],
      ),
    );
  }
}

class _Intervention {
  const _Intervention(this.icon, this.label, this.when);

  final IconData icon;
  final String label;
  final String when;
}
