import 'package:flutter/material.dart';
import '../models/scheduled_task.dart';
import '../state/pool_app_state.dart';
import '../theme/app_theme.dart';
import 'schedule_task_screen.dart';

class ScheduledTaskDetailScreen extends StatefulWidget {
  final ScheduledTask task;

  const ScheduledTaskDetailScreen({super.key, required this.task});

  @override
  State<ScheduledTaskDetailScreen> createState() =>
      _ScheduledTaskDetailScreenState();
}

class _ScheduledTaskDetailScreenState extends State<ScheduledTaskDetailScreen> {
  late ScheduledTask _currentTask;

  @override
  void initState() {
    super.initState();
    _currentTask = widget.task;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            _buildCustomHeader(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 440),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildTaskInfo(),
                        const SizedBox(height: 24),
                        _buildActionButtons(),
                        const SizedBox(height: 24),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCustomHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      color: AppColors.background,
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.border, width: 1),
              ),
              child: Center(
                child: Icon(
                  Icons.arrow_back,
                  color: AppColors.navy,
                  size: 20,
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              'Dettagli intervento',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: AppColors.navy,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTaskInfo() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildInfoRow('Attività', _currentTask.title),
          const Divider(color: AppColors.border, height: 16),
          _buildInfoRow(
            'Data prevista',
            '${_currentTask.scheduledDate.day}/${_currentTask.scheduledDate.month}/${_currentTask.scheduledDate.year}',
          ),
          const Divider(color: AppColors.border, height: 16),
          _buildInfoRow('Stato', _getStatusLabel(_currentTask.status)),
          const Divider(color: AppColors.border, height: 16),
          _buildInfoRow(
            'Ricorrenza',
            _getRecurrenceLabel(_currentTask.recurrence),
          ),
          if (_currentTask.assignedOperator != null) ...[
            const Divider(color: AppColors.border, height: 16),
            _buildInfoRow('Operatore', _currentTask.assignedOperator!),
          ],
          if (_currentTask.notes != null && _currentTask.notes!.isNotEmpty) ...[
            const Divider(color: AppColors.border, height: 16),
            _buildInfoRow('Note', _currentTask.notes!, multiline: true),
          ],
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value, {bool multiline = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: AppColors.secondary,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: AppColors.navy,
            fontWeight: FontWeight.w600,
            height: multiline ? 1.5 : null,
          ),
          maxLines: multiline ? null : 1,
        ),
      ],
    );
  }

  Widget _buildActionButtons() {
    return Column(
      children: [
        if (_currentTask.status == TaskStatus.scheduled)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: SizedBox(
              width: double.infinity,
              height: 56,
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.success,
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.success.withValues(alpha: 0.2),
                      blurRadius: 12,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: _markComplete,
                    borderRadius: BorderRadius.circular(14),
                    child: Center(
                      child: Text(
                        'Segna come completata',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: SizedBox(
            width: double.infinity,
            height: 56,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.border, width: 1),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.04),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: _editTask,
                  borderRadius: BorderRadius.circular(14),
                  child: Center(
                    child: Text(
                      'Modifica intervento',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: AppColors.blue,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        SizedBox(
          width: double.infinity,
          height: 56,
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: const Color(0xFFDC2626), width: 1),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.04),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: _deleteTask,
                borderRadius: BorderRadius.circular(14),
                child: Center(
                  child: Text(
                    'Elimina intervento',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: const Color(0xFFDC2626),
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  void _markComplete() {
    final state = PoolAppState();
    state.completeScheduledTask(_currentTask.id);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Intervento completato'),
        duration: Duration(seconds: 2),
      ),
    );

    Navigator.pop(context);
  }

  void _editTask() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => ScheduleTaskScreen(taskToEdit: _currentTask),
      ),
    ).then((_) {
      if (mounted) {
        Navigator.pop(context);
      }
    });
  }

  void _deleteTask() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Conferma eliminazione'),
        content: const Text('Sei sicuro di voler eliminare questo intervento?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Annulla'),
          ),
          TextButton(
            onPressed: () {
              final state = PoolAppState();
              state.deleteScheduledTask(_currentTask.id);
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text('Elimina', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  String _getStatusLabel(TaskStatus status) {
    switch (status) {
      case TaskStatus.scheduled:
        return 'Programmata';
      case TaskStatus.completed:
        return 'Completata';
      case TaskStatus.overdue:
        return 'In ritardo';
    }
  }

  String _getRecurrenceLabel(RecurrenceType recurrence) {
    switch (recurrence) {
      case RecurrenceType.none:
        return 'Nessuna';
      case RecurrenceType.weekly:
        return 'Settimanale';
      case RecurrenceType.biweekly:
        return 'Bisettimanale';
      case RecurrenceType.monthly:
        return 'Mensile';
      case RecurrenceType.custom:
        final days = _currentTask.customDaysInterval ?? 0;
        return 'Personalizzata (ogni $days giorni)';
    }
  }
}
