import 'package:flutter/material.dart';
import '../models/scheduled_task.dart';
import '../theme/app_theme.dart';

class TaskInfoCardWidget extends StatelessWidget {
  final ScheduledTask task;

  const TaskInfoCardWidget({super.key, required this.task});

  IconData _getIconForType(TaskType type) {
    switch (type) {
      case TaskType.phChlorineControl:
      case TaskType.saltControl:
        return Icons.water_drop_rounded;
      case TaskType.antialgaTreatment:
        return Icons.eco_rounded;
      case TaskType.prefilterCleaning:
      case TaskType.filterCleaning:
      case TaskType.poolCleaning:
        return Icons.pool_rounded;
      case TaskType.phTankControl:
      case TaskType.phTankReplacement:
        return Icons.storage_rounded;
      case TaskType.other:
        return Icons.list_alt_rounded;
    }
  }

  Color _getStatusColor(TaskStatus status) {
    switch (status) {
      case TaskStatus.scheduled:
        return AppColors.sky;
      case TaskStatus.completed:
        return AppColors.success;
      case TaskStatus.overdue:
        return const Color(0xFFFFB84D);
    }
  }

  String _getStatusLabel(TaskStatus status) {
    switch (status) {
      case TaskStatus.scheduled:
        return 'Programmato';
      case TaskStatus.completed:
        return 'Completato';
      case TaskStatus.overdue:
        return 'In ritardo';
    }
  }

  String _getRecurrenceLabel(RecurrenceType recurrence) {
    switch (recurrence) {
      case RecurrenceType.none:
        return 'Una volta';
      case RecurrenceType.weekly:
        return 'Settimanale';
      case RecurrenceType.biweekly:
        return 'Bisettimanale';
      case RecurrenceType.monthly:
        return 'Mensile';
      case RecurrenceType.custom:
        return 'Personalizzata';
    }
  }

  String _getFormattedDate(DateTime date) {
    const months = [
      'gen',
      'feb',
      'mar',
      'apr',
      'mag',
      'giu',
      'lug',
      'ago',
      'set',
      'ott',
      'nov',
      'dic',
    ];
    return '${date.day} ${months[date.month - 1]} ${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    final statusColor = _getStatusColor(task.status);
    final statusLabel = _getStatusLabel(task.status);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFF0F4FA), width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Icon + Title
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: AppColors.softBlue,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  _getIconForType(task.type),
                  color: AppColors.blue,
                  size: 28,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      task.title,
                      style: const TextStyle(
                        color: AppColors.navy,
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: statusColor.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        statusLabel,
                        style: TextStyle(
                          color: statusColor,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          // Date and Time
          _buildInfoRow('Data prevista', _getFormattedDate(task.scheduledDate)),
          const SizedBox(height: 16),
          // Recurrence
          if (task.recurrence != RecurrenceType.none)
            Column(
              children: [
                _buildInfoRow(
                  'Ricorrenza',
                  _getRecurrenceLabel(task.recurrence),
                ),
                const SizedBox(height: 16),
              ],
            ),
          // Operator
          if (task.assignedOperator != null)
            Column(
              children: [
                _buildInfoRow('Operatore', task.assignedOperator!),
                const SizedBox(height: 16),
              ],
            ),
          // Last update (if completed)
          if (task.completedDate != null)
            _buildInfoRow(
              'Completato il',
              _getFormattedDate(task.completedDate!),
            ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: AppColors.secondary,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          value,
          style: const TextStyle(
            color: AppColors.navy,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
