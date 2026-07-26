import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class UpcomingInterventionsCard extends StatelessWidget {
  final VoidCallback? onCalendarTap;

  const UpcomingInterventionsCard({super.key, this.onCalendarTap});

  @override
  Widget build(BuildContext context) {
    final interventions = [
      ('Pulizia prefiltro', 'Domani'),
      ('Pulizia filtro', 'Tra 7 giorni'),
      ('Antialga', 'Tra 3 giorni'),
      ('Pulizia piscina', 'Tra 7 giorni'),
    ];

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.black.withValues(alpha: 0.05),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 12,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Prossimi interventi',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 10),
          ...List.generate(
            interventions.length,
            (index) {
              final (name, date) = interventions[index];
              return Padding(
                padding: EdgeInsets.only(
                  bottom: index < interventions.length - 1 ? 8 : 0,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        name,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                    Text(
                      date,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              );
            },
          ),
          const SizedBox(height: 10),
          GestureDetector(
            onTap: onCalendarTap,
            child: Text(
              'Vedi calendario',
              style: Theme.of(context).textTheme.bodySmall!.copyWith(
                color: AppTheme.aqua,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
