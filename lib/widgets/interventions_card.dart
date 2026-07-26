import 'package:flutter/material.dart';

import '../state/pool_app_state.dart';
import '../theme/app_theme.dart';
import '../screens/scheduled_task_detail_screen.dart';

class InterventionsCard extends StatelessWidget {
  const InterventionsCard({super.key});

  @override
  Widget build(BuildContext context) {
    final state = PoolAppState();
    final upcomingTasks = state.getUpcomingTasks();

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
            ],
          ),
          const SizedBox(height: 8),
          if (upcomingTasks.isEmpty)
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFFDFEFF),
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: const Color(0x88E5ECF4)),
              ),
              child: Center(
                child: Text(
                  'Nessun intervento programmato',
                  style: TextStyle(
                    color: AppColors.secondary,
                    fontSize: 14.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            )
          else
            Container(
              decoration: BoxDecoration(
                color: const Color(0xFFFDFEFF),
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: const Color(0x88E5ECF4)),
              ),
              child: Column(
                children: List.generate(upcomingTasks.length, (index) {
                  final task = upcomingTasks[index];
                  return Column(
                    children: [
                      _TaskRow(
                        task: task,
                      ),
                      if (index != upcomingTasks.length - 1)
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

class _TaskRow extends StatelessWidget {
  const _TaskRow({
    required this.task,
  });

  final dynamic task;

  String _getTimeUntilText(DateTime scheduledDate) {
    final now = DateTime.now();
    final todayStart = DateTime(now.year, now.month, now.day);
    final taskDate = DateTime(
      scheduledDate.year,
      scheduledDate.month,
      scheduledDate.day,
    );

    if (taskDate == todayStart) {
      return 'Oggi';
    }

    final difference = taskDate.difference(todayStart).inDays;
    if (difference == 1) {
      return 'Domani';
    }
    if (difference > 1 && difference <= 7) {
      return 'Tra $difference giorni';
    }
    if (difference > 7) {
      return 'Tra ${(difference / 7).ceil()} settimane';
    }
    return 'In passato';
  }

  IconData _getIconForType(dynamic type) {
    final typeString = type.toString();
    if (typeString.contains('phChlorineControl') || typeString.contains('saltControl')) {
      return Icons.water_drop_outlined;
    }
    if (typeString.contains('antialgaTreatment')) {
      return Icons.eco_outlined;
    }
    if (typeString.contains('Cleaning') || typeString.contains('poolCleaning')) {
      if (typeString.contains('pool')) {
        return Icons.pool_outlined;
      }
      return Icons.filter_alt_outlined;
    }
    if (typeString.contains('Tank') || typeString.contains('phTank')) {
      return Icons.storage_outlined;
    }
    return Icons.list_alt_outlined;
  }

  @override
  Widget build(BuildContext context) {
    final timeUntilText = _getTimeUntilText(task.scheduledDate);

    return Semantics(
      label: 'Apri dettaglio ${task.title}',
      button: true,
      enabled: true,
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ScheduledTaskDetailScreen(
              scheduledTaskId: task.id,
            ),
          ),
        );
      },
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => ScheduledTaskDetailScreen(
                  scheduledTaskId: task.id,
                ),
              ),
            );
          },
          borderRadius: BorderRadius.circular(16),
          child: Padding(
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
                  child: Icon(
                    _getIconForType(task.type),
                    color: AppColors.blue,
                    size: 18,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    task.title,
                    style: const TextStyle(
                      color: AppColors.navy,
                      fontSize: 14.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Text(
                  timeUntilText,
                  style: const TextStyle(
                    color: AppColors.secondary,
                    fontSize: 12.5,
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    color: AppColors.softBlue,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.chevron_right_rounded,
                    color: AppColors.blue,
                    size: 16,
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
