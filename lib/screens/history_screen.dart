import 'package:flutter/material.dart';
import '../models/intervention_record.dart';
import '../state/pool_app_state.dart';
import '../theme/app_theme.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = PoolAppState();
    
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: BackButton(color: AppColors.navy),
        title: Text(
          'Storico',
          style: Theme.of(context).textTheme.titleLarge,
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 440),
          child: state.interventionHistory.isEmpty
              ? Center(
                  child: Text(
                    'Nessun intervento registrato',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                  itemCount: state.interventionHistory.length,
                  itemBuilder: (context, index) {
                    final record = state.interventionHistory[index];
                    return _buildHistoryItem(context, record);
                  },
                ),
        ),
      ),
    );
  }

  Widget _buildHistoryItem(BuildContext context, InterventionRecord record) {
    final isWaterControl = record.type == InterventionType.waterControl;
    
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        isWaterControl ? 'Controllo acqua' : 'Manutenzione',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${record.timestamp.day}/${record.timestamp.month}/${record.timestamp.year} '
                        '${record.timestamp.hour.toString().padLeft(2, '0')}:${record.timestamp.minute.toString().padLeft(2, '0')}',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                Text(
                  record.operator,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.secondary,
                  ),
                ),
              ],
            ),
            if (record.waterReading != null) ...[
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildReadingValue('pH', record.waterReading!.ph.toStringAsFixed(1)),
                  _buildReadingValue('Cloro', '${record.waterReading!.chlorine.toStringAsFixed(1)} mg/L'),
                  _buildReadingValue('Sale', '${record.waterReading!.salt} ppm'),
                ],
              ),
            ],
            if (record.maintenanceTasks.isNotEmpty) ...[
              const SizedBox(height: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: record.maintenanceTasks.map((task) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Text(
                      '• ${_getTaskName(task)}',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  );
                }).toList(),
              ),
            ],
            if (record.notes != null && record.notes!.isNotEmpty) ...[
              const SizedBox(height: 10),
              Text(
                'Note: ${record.notes}',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildReadingValue(String label, String value) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              color: AppColors.secondary,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppColors.navy,
            ),
          ),
        ],
      ),
    );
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
}
