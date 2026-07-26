import 'package:flutter/material.dart';
import '../state/pool_app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/month_calendar.dart';
import '../widgets/scheduled_task_card.dart';
import 'scheduled_task_detail_screen.dart';
import 'schedule_task_screen.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  late DateTime _selectedDate;
  late DateTime _displayMonth;

  @override
  void initState() {
    super.initState();
    _selectedDate = DateTime.now();
    _displayMonth = DateTime(_selectedDate.year, _selectedDate.month, 1);
  }

  @override
  Widget build(BuildContext context) {
    final state = PoolAppState();
    final tasksForDay = state.getTasksForDate(_selectedDate);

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
                        _buildMonthSelector(),
                        const SizedBox(height: 20),
                        MonthCalendar(
                          selectedDate: _selectedDate,
                          displayMonth: _displayMonth,
                          onDateSelected: (date) {
                            setState(() => _selectedDate = date);
                          },
                          hasTasksCallback: (year, month, day) {
                            return state.hasTasksForDate(
                              DateTime(year, month, day),
                            );
                          },
                        ),
                        const SizedBox(height: 24),
                        Text(
                          'Interventi del ${_selectedDate.day}/${_selectedDate.month}/${_selectedDate.year}',
                          style:
                              Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: AppColors.navy,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 12),
                        if (tasksForDay.isEmpty)
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(14),
                              border:
                                  Border.all(color: AppColors.border, width: 1),
                            ),
                            child: Center(
                              child: Text(
                                'Nessun intervento programmato',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(
                                      color: AppColors.secondary,
                                    ),
                              ),
                            ),
                          )
                        else
                          Column(
                            children: tasksForDay
                                .map(
                                  (task) => Padding(
                                    padding:
                                        const EdgeInsets.only(bottom: 12),
                                    child: ScheduledTaskCard(
                                      task: task,
                                      onTap: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (_) =>
                                                ScheduledTaskDetailScreen(
                                                  scheduledTaskId: task.id,
                                                ),
                                          ),
                                        ).then((_) {
                                          setState(() {});
                                        });
                                      },
                                    ),
                                  ),
                                )
                                .toList(),
                          ),
                        const SizedBox(height: 24),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
              child: _buildScheduleButton(),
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
          Text(
            'Calendario',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: AppColors.navy,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMonthSelector() {
    final monthName = _getMonthName(_displayMonth.month);
    final year = _displayMonth.year;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        GestureDetector(
          onTap: () {
            setState(() {
              _displayMonth = DateTime(_displayMonth.year, _displayMonth.month - 1, 1);
            });
          },
          child: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.border, width: 1),
            ),
            child: const Center(
              child: Icon(
                Icons.chevron_left,
                color: AppColors.navy,
                size: 20,
              ),
            ),
          ),
        ),
        Text(
          '$monthName $year',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            color: AppColors.navy,
            fontWeight: FontWeight.w600,
          ),
        ),
        GestureDetector(
          onTap: () {
            setState(() {
              _displayMonth = DateTime(_displayMonth.year, _displayMonth.month + 1, 1);
            });
          },
          child: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.border, width: 1),
            ),
            child: const Center(
              child: Icon(
                Icons.chevron_right,
                color: AppColors.navy,
                size: 20,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildScheduleButton() {
    return SizedBox(
      width: double.infinity,
      height: 60,
      child: Container(
        decoration: BoxDecoration(
          gradient: const LinearGradient(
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
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const ScheduleTaskScreen(),
                ),
              ).then((_) {
                setState(() {});
              });
            },
            borderRadius: BorderRadius.circular(16),
            child: Center(
              child: Text(
                'Programma intervento',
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

  String _getMonthName(int month) {
    const months = [
      'Gennaio',
      'Febbraio',
      'Marzo',
      'Aprile',
      'Maggio',
      'Giugno',
      'Luglio',
      'Agosto',
      'Settembre',
      'Ottobre',
      'Novembre',
      'Dicembre'
    ];
    return months[month - 1];
  }
}
