import 'package:flutter/material.dart';
import '../models/intervention_record.dart';
import '../theme/app_theme.dart';

class HistoryRecordCard extends StatelessWidget {
  final InterventionRecord record;
  final VoidCallback onTap;

  const HistoryRecordCard({
    super.key,
    required this.record,
    required this.onTap,
  });

  Color _getIconColor() {
    return record.type == InterventionType.waterControl
        ? AppColors.blue
        : AppColors.sky;
  }

  IconData _getIconData() {
    return record.type == InterventionType.waterControl
        ? Icons.water_drop_rounded
        : Icons.build_rounded;
  }

  String _getTaskName(MaintenanceTask task) {
    switch (task) {
      case MaintenanceTask.antialgaeTreatment:
        return 'Trattamento antialga';
      case MaintenanceTask.prefilteCleaning:
        return 'Pulizia prefiltro';
      case MaintenanceTask.filterCleaning:
        return 'Pulizia filtro';
      case MaintenanceTask.poolCleaning:
        return 'Pulizia piscina';
      case MaintenanceTask.phMinusTankControl:
        return 'Controllo tanica pH−';
      case MaintenanceTask.phMinusTankReplacement:
        return 'Sostituzione tanica pH−';
      case MaintenanceTask.other:
        return 'Altro';
    }
  }

  String _buildWaterControlSummary() {
    final reading = record.waterReading;
    if (reading == null) return '';

    final values = <String>[];
    values.add('pH ${reading.ph.toStringAsFixed(1)}');
    values.add('Cl ${reading.chlorine.toStringAsFixed(1)}');
    values.add('${reading.salt} ppm');
    return values.join(' • ');
  }

  String _buildMaintenanceSummary() {
    if (record.maintenanceTasks.isEmpty) return '';
    
    final tasks = record.maintenanceTasks
        .take(2)
        .map((t) => _getTaskName(t))
        .toList();
    
    final taskSummary = tasks.join(', ');
    
    if (record.maintenanceTasks.length > 2) {
      return '$taskSummary +${record.maintenanceTasks.length - 2} altre';
    }
    return taskSummary;
  }

  String _buildNotesPreview() {
    if (record.notes == null || record.notes!.isEmpty) return '';
    
    final text = record.notes!;
    if (text.length > 80) {
      return '${text.substring(0, 80)}...';
    }
    return text;
  }

  String _formatTime(DateTime dateTime) {
    return '${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final isWaterControl = record.type == InterventionType.waterControl;
    final title = isWaterControl ? 'Controllo acqua' : 'Manutenzione';
    final summary = isWaterControl
        ? _buildWaterControlSummary()
        : _buildMaintenanceSummary();
    final notesPreview = _buildNotesPreview();

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: AppColors.border,
            width: 0.5,
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.navy.withValues(alpha: 0.03),
              blurRadius: 6,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top row: icon, title, time, chevron
            Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: _getIconColor().withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    _getIconData(),
                    color: _getIconColor(),
                    size: 22,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          color: AppColors.navy,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        _formatTime(record.timestamp),
                        style: TextStyle(
                          color: AppColors.secondary,
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Icon(
                  Icons.chevron_right_rounded,
                  color: AppColors.secondary,
                  size: 20,
                ),
              ],
            ),
            const SizedBox(height: 10),
            // Operator row
            Row(
              children: [
                const SizedBox(width: 44),
                Text(
                  record.operator,
                  style: TextStyle(
                    color: AppColors.secondary,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            // Summary (water values or maintenance tasks)
            if (summary.isNotEmpty) ...[
              const SizedBox(height: 8),
              Row(
                children: [
                  const SizedBox(width: 44),
                  Expanded(
                    child: Text(
                      summary,
                      style: TextStyle(
                        color: AppColors.secondary,
                        fontSize: 11,
                        fontWeight: FontWeight.w400,
                      ),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                  ),
                ],
              ),
            ],
            // Notes preview
            if (notesPreview.isNotEmpty) ...[
              const SizedBox(height: 8),
              Row(
                children: [
                  const SizedBox(width: 44),
                  Expanded(
                    child: Text(
                      notesPreview,
                      style: TextStyle(
                        color: AppColors.secondary,
                        fontSize: 11,
                        fontWeight: FontWeight.w400,
                        fontStyle: FontStyle.italic,
                      ),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
