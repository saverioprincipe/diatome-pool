import 'package:flutter/material.dart';
import '../models/scheduled_task.dart';
import '../state/pool_app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/detail_header_widget.dart';
import '../widgets/task_info_card_widget.dart';
import '../widgets/notes_card_widget.dart';
import '../widgets/guide_card_widget.dart';
import 'schedule_task_screen.dart';

class ScheduledTaskDetailScreen extends StatefulWidget {
  final String scheduledTaskId;

  const ScheduledTaskDetailScreen({
    super.key,
    required this.scheduledTaskId,
  });

  @override
  State<ScheduledTaskDetailScreen> createState() =>
      _ScheduledTaskDetailScreenState();
}

class _ScheduledTaskDetailScreenState extends State<ScheduledTaskDetailScreen> {
  late PoolAppState _state;
  late String _taskId;
  ScheduledTask? _currentTask;

  @override
  void initState() {
    super.initState();
    _state = PoolAppState();
    _taskId = widget.scheduledTaskId;
    _state.addListener(_refresh);
    _loadTask();
  }

  void _loadTask() {
    _currentTask = _state.getScheduledTaskById(_taskId);
    setState(() {});
  }

  void _refresh() {
    if (mounted) {
      _loadTask();
    }
  }

  @override
  void dispose() {
    _state.removeListener(_refresh);
    super.dispose();
  }

  void _handleMarkComplete() {
    if (_currentTask == null) return;

    _state.completeScheduledTask(_taskId);
    if (mounted) {
      setState(() {});
      // Navigate back after a brief delay
      Future.delayed(const Duration(milliseconds: 300), () {
        if (mounted) {
          Navigator.pop(context);
        }
      });
    }
  }

  void _handleEdit() {
    if (_currentTask == null) return;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ScheduleTaskScreen(taskToEdit: _currentTask!),
      ),
    ).then((_) {
      if (mounted) {
        _loadTask();
      }
    });
  }

  void _handleDelete() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text(
          'Eliminare intervento?',
          style: TextStyle(
            color: AppColors.navy,
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
        content: Text(
          'L\'intervento "${_currentTask?.title}" verrà eliminato permanentemente.',
          style: const TextStyle(
            color: AppColors.secondary,
            fontSize: 13,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'Annulla',
              style: TextStyle(
                color: AppColors.secondary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          TextButton(
            onPressed: () {
              _state.deleteScheduledTask(_taskId);
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text(
              'Elimina',
              style: TextStyle(
                color: Color(0xFFE63946),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_currentTask == null) {
      return Scaffold(
        backgroundColor: AppColors.background,
        body: Column(
          children: [
            DetailHeaderWidget(
              onBackPressed: () => Navigator.pop(context),
            ),
            Expanded(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.info_outline_rounded,
                      color: AppColors.secondary.withValues(alpha: 0.5),
                      size: 48,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Intervento non trovato',
                      style: TextStyle(
                        color: AppColors.secondary.withValues(alpha: 0.8),
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          DetailHeaderWidget(
            onBackPressed: () => Navigator.pop(context),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 440),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Main info card
                      TaskInfoCardWidget(task: _currentTask!),
                      const SizedBox(height: 20),

                      // Notes card
                      NotesCardWidget(notes: _currentTask!.notes),
                      const SizedBox(height: 20),

                      // Guide card
                      GuideCardWidget(taskType: _currentTask!.type),
                      const SizedBox(height: 20),

                      // Related history (non-interactive for now)
                      _buildRelatedHistoryCard(),
                      const SizedBox(height: 32),

                      // Action buttons
                      _buildActionButtons(),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRelatedHistoryCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFFF0F4FA),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 12,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Cronologia collegata',
            style: const TextStyle(
              color: AppColors.navy,
              fontSize: 15,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Nessun intervento precedente',
            style: TextStyle(
              color: AppColors.secondary.withValues(alpha: 0.7),
              fontSize: 13,
              fontStyle: FontStyle.italic,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons() {
    return Column(
      children: [
        if (_currentTask!.status != TaskStatus.completed)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: SizedBox(
              width: double.infinity,
              height: 52,
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: _handleMarkComplete,
                  borderRadius: BorderRadius.circular(16),
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [AppColors.sky, AppColors.blue],
                      ),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Center(
                      child: Text(
                        'Segna come completato',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        Row(
          children: [
            Expanded(
              child: SizedBox(
                height: 48,
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: _handleEdit,
                    borderRadius: BorderRadius.circular(14),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(
                          color: AppColors.blue,
                          width: 1.5,
                        ),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Center(
                        child: Text(
                          'Modifica',
                          style: TextStyle(
                            color: AppColors.blue,
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            GestureDetector(
              onTap: _handleDelete,
              child: Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(
                    color: const Color(0xFFE5ECF4),
                    width: 1,
                  ),
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.delete_outline_rounded,
                  color: Color(0xFFE63946),
                  size: 20,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
