import 'package:flutter/material.dart';
import '../models/scheduled_task.dart';
import '../state/pool_app_state.dart';
import '../theme/app_theme.dart';

class ScheduleTaskScreen extends StatefulWidget {
  final ScheduledTask? taskToEdit;

  const ScheduleTaskScreen({super.key, this.taskToEdit});

  @override
  State<ScheduleTaskScreen> createState() => _ScheduleTaskScreenState();
}

class _ScheduleTaskScreenState extends State<ScheduleTaskScreen> {
  late TaskType _selectedType;
  late DateTime _selectedDate;
  String? _selectedOperator;
  String _notes = '';
  late RecurrenceType _selectedRecurrence;
  int _customDayInterval = 7;
  late TextEditingController _notesController;

  final List<String> _operators = [
    'Pietro',
    'Maria Carmen',
    'Angelo',
    'Saverio',
    'Laura',
    'Tecnico',
  ];

  final List<(TaskType, String)> _taskTypes = [
    (TaskType.phChlorineControl, 'Controllo pH e cloro'),
    (TaskType.saltControl, 'Controllo sale'),
    (TaskType.antialgaTreatment, 'Trattamento antialga'),
    (TaskType.prefilterCleaning, 'Pulizia prefiltro'),
    (TaskType.filterCleaning, 'Pulizia filtro'),
    (TaskType.poolCleaning, 'Pulizia piscina'),
    (TaskType.phTankControl, 'Controllo tanica pH−'),
    (TaskType.phTankReplacement, 'Sostituzione tanica pH−'),
    (TaskType.other, 'Altro'),
  ];

  @override
  void initState() {
    super.initState();
    if (widget.taskToEdit != null) {
      _selectedType = widget.taskToEdit!.type;
      _selectedDate = widget.taskToEdit!.scheduledDate;
      _selectedOperator = widget.taskToEdit!.assignedOperator;
      _notes = widget.taskToEdit!.notes ?? '';
      _selectedRecurrence = widget.taskToEdit!.recurrence;
      _customDayInterval = widget.taskToEdit!.customDaysInterval ?? 7;
    } else {
      _selectedType = TaskType.phChlorineControl;
      _selectedDate = DateTime.now();
      _selectedOperator = null;
      _selectedRecurrence = RecurrenceType.none;
    }
    _notesController = TextEditingController(text: _notes);
  }

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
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
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 16,
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 440),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildTypeSelector(),
                        const SizedBox(height: 20),
                        _buildDatePicker(),
                        const SizedBox(height: 20),
                        _buildOperatorSelector(),
                        const SizedBox(height: 20),
                        _buildRecurrenceSelector(),
                        if (_selectedRecurrence == RecurrenceType.custom) ...[
                          const SizedBox(height: 12),
                          _buildCustomIntervalInput(),
                        ],
                        const SizedBox(height: 20),
                        _buildNotesField(),
                        const SizedBox(height: 24),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
              child: _buildSaveButton(),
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
                child: Icon(Icons.arrow_back, color: AppColors.navy, size: 20),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              widget.taskToEdit != null
                  ? 'Modifica intervento'
                  : 'Programma intervento',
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

  Widget _buildTypeSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Tipo di attività',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: AppColors.navy,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),
        Container(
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
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: DropdownButton<TaskType>(
              isExpanded: true,
              value: _selectedType,
              underline: const SizedBox(),
              items: _taskTypes.map((type) {
                return DropdownMenuItem(value: type.$1, child: Text(type.$2));
              }).toList(),
              onChanged: (value) {
                if (value != null) setState(() => _selectedType = value);
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDatePicker() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Data prevista',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: AppColors.navy,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),
        GestureDetector(
          onTap: () async {
            final picked = await showDatePicker(
              context: context,
              initialDate: _selectedDate,
              firstDate: DateTime.now(),
              lastDate: DateTime.now().add(const Duration(days: 365)),
            );
            if (picked != null) {
              setState(() => _selectedDate = picked);
            }
          },
          child: Container(
            padding: const EdgeInsets.all(14),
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
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${_selectedDate.day}/${_selectedDate.month}/${_selectedDate.year}',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.navy,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Icon(Icons.calendar_today, color: AppColors.sky, size: 20),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildOperatorSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Operatore (facoltativo)',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: AppColors.navy,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: _operators.map((operator) {
            final isSelected = operator == _selectedOperator;
            return GestureDetector(
              onTap: () {
                setState(
                  () => _selectedOperator = isSelected ? null : operator,
                );
              },
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  gradient: isSelected
                      ? LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [AppColors.sky, AppColors.blue],
                        )
                      : null,
                  color: !isSelected ? Colors.white : null,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: isSelected ? Colors.transparent : AppColors.border,
                    width: 1,
                  ),
                  boxShadow: isSelected
                      ? [
                          BoxShadow(
                            color: AppColors.blue.withValues(alpha: 0.15),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ]
                      : [],
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (isSelected)
                      Container(
                        width: 16,
                        height: 16,
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: const Center(
                          child: Icon(
                            Icons.check,
                            size: 12,
                            color: AppColors.blue,
                          ),
                        ),
                      ),
                    if (isSelected) const SizedBox(width: 6),
                    Text(
                      operator,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: isSelected ? Colors.white : AppColors.secondary,
                        fontWeight: isSelected
                            ? FontWeight.w600
                            : FontWeight.normal,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildRecurrenceSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Ricorrenza',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: AppColors.navy,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            _buildRecurrenceChip(RecurrenceType.none, 'Nessuna'),
            _buildRecurrenceChip(RecurrenceType.weekly, 'Settimanale'),
            _buildRecurrenceChip(RecurrenceType.biweekly, 'Bisettimanale'),
            _buildRecurrenceChip(RecurrenceType.monthly, 'Mensile'),
            _buildRecurrenceChip(RecurrenceType.custom, 'Personalizzata'),
          ],
        ),
      ],
    );
  }

  Widget _buildRecurrenceChip(RecurrenceType type, String label) {
    final isSelected = _selectedRecurrence == type;
    return GestureDetector(
      onTap: () => setState(() => _selectedRecurrence = type),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.sky : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? AppColors.sky : AppColors.border,
            width: 1,
          ),
        ),
        child: Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: isSelected ? Colors.white : AppColors.secondary,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
      ),
    );
  }

  Widget _buildCustomIntervalInput() {
    return Container(
      padding: const EdgeInsets.all(14),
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
      child: Row(
        children: [
          Text(
            'Ogni',
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: AppColors.navy),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: TextField(
              keyboardType: TextInputType.number,
              onChanged: (value) {
                setState(() => _customDayInterval = int.tryParse(value) ?? 7);
              },
              controller: TextEditingController(
                text: _customDayInterval.toString(),
              ),
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 8,
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            'giorni',
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: AppColors.navy),
          ),
        ],
      ),
    );
  }

  Widget _buildNotesField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Note (facoltative)',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: AppColors.navy,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        Container(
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
          child: TextField(
            controller: _notesController,
            onChanged: (value) => setState(() => _notes = value),
            maxLines: 3,
            decoration: InputDecoration(
              hintText: 'Aggiungi note...',
              hintStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppColors.secondary.withValues(alpha: 0.6),
              ),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.all(14),
            ),
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ),
      ],
    );
  }

  Widget _buildSaveButton() {
    return SizedBox(
      width: double.infinity,
      height: 64,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.sky, AppColors.blue],
          ),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: AppColors.blue.withValues(alpha: 0.2),
              blurRadius: 16,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: _saveTask,
            borderRadius: BorderRadius.circular(16),
            child: Center(
              child: Text(
                'Salva intervento',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _saveTask() {
    final state = PoolAppState();
    final now = DateTime.now();

    // Determine initial status
    final isOverdue = _selectedDate.isBefore(
      DateTime(now.year, now.month, now.day),
    );

    final task = ScheduledTask(
      id:
          widget.taskToEdit?.id ??
          DateTime.now().millisecondsSinceEpoch.toString(),
      title: ScheduledTask.getTaskTypeLabel(_selectedType),
      type: _selectedType,
      scheduledDate: _selectedDate,
      recurrence: _selectedRecurrence,
      customDaysInterval: _selectedRecurrence == RecurrenceType.custom
          ? _customDayInterval
          : null,
      assignedOperator: _selectedOperator,
      notes: _notes.isNotEmpty ? _notes : null,
      status: isOverdue ? TaskStatus.overdue : TaskStatus.scheduled,
    );

    if (widget.taskToEdit != null) {
      state.updateScheduledTask(task);
    } else {
      state.addScheduledTask(task);
    }

    if (mounted) {
      Navigator.pop(context);
    }
  }
}
