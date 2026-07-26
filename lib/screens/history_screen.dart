import 'package:flutter/material.dart';
import '../models/intervention_record.dart';
import '../state/pool_app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/history_summary_card.dart';
import '../widgets/history_record_card.dart';
import '../widgets/history_filter_sheet.dart';
import 'intervention_record_detail_screen.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  late PoolAppState _state;
  InterventionType? _selectedType;
  String? _selectedOperator;
  bool _onlyWithNotes = false;
  int _primaryFilterIndex = 0; // 0: Tutti, 1: Water, 2: Maintenance

  @override
  void initState() {
    super.initState();
    _state = PoolAppState();
    _state.addListener(_onStateChanged);
  }

  @override
  void dispose() {
    _state.removeListener(_onStateChanged);
    super.dispose();
  }

  void _onStateChanged() {
    if (mounted) {
      setState(() {});
    }
  }

  List<InterventionRecord> _getFilteredRecords() {
    final baseRecords = _state.getRecordsLast90Days();

    var filtered = baseRecords.where((record) {
      // Primary filter
      if (_primaryFilterIndex == 1 &&
          record.type != InterventionType.waterControl) {
        return false;
      }
      if (_primaryFilterIndex == 2 &&
          record.type != InterventionType.maintenance) {
        return false;
      }

      // Advanced filters
      if (_selectedType != null && record.type != _selectedType) return false;
      if (_selectedOperator != null && record.operator != _selectedOperator) {
        return false;
      }
      if (_onlyWithNotes &&
          (record.notes == null || record.notes!.isEmpty)) {
        return false;
      }

      return true;
    }).toList();

    return filtered;
  }

  Map<String, List<InterventionRecord>> _groupByDate(
    List<InterventionRecord> records,
  ) {
    final grouped = <String, List<InterventionRecord>>{};

    for (final record in records) {
      final today = DateTime.now();
      final yesterday = today.subtract(const Duration(days: 1));

      String groupKey;
      if (record.timestamp.year == today.year &&
          record.timestamp.month == today.month &&
          record.timestamp.day == today.day) {
        groupKey = 'Oggi';
      } else if (record.timestamp.year == yesterday.year &&
          record.timestamp.month == yesterday.month &&
          record.timestamp.day == yesterday.day) {
        groupKey = 'Ieri';
      } else {
        groupKey =
            '${record.timestamp.day} ${_getMonthName(record.timestamp.month)} ${record.timestamp.year}';
      }

      if (!grouped.containsKey(groupKey)) {
        grouped[groupKey] = [];
      }
      grouped[groupKey]!.add(record);
    }

    return grouped;
  }

  String _getMonthName(int month) {
    const months = [
      'gennaio',
      'febbraio',
      'marzo',
      'aprile',
      'maggio',
      'giugno',
      'luglio',
      'agosto',
      'settembre',
      'ottobre',
      'novembre',
      'dicembre'
    ];
    return months[month - 1];
  }

  void _showFilterSheet() {
    final operators = _state.getAllOperators();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => HistoryFilterSheet(
        initialType: _selectedType,
        initialOperator: _selectedOperator,
        availableOperators: operators,
        onApplyFilters: (type, operator, withNotes) {
          setState(() {
            _selectedType = type;
            _selectedOperator = operator;
            _onlyWithNotes = withNotes;
          });
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 16, 18, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Storico',
                            style: Theme.of(context)
                                .textTheme
                                .headlineSmall
                                ?.copyWith(
                                  color: AppColors.navy,
                                  fontWeight: FontWeight.w700,
                                ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Attività degli ultimi 3 mesi',
                            style: TextStyle(
                              color: AppColors.secondary,
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                      GestureDetector(
                        onTap: _showFilterSheet,
                        child: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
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
                          child: const Icon(
                            Icons.tune_rounded,
                            color: AppColors.blue,
                            size: 20,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Primary filters
            SizedBox(
              height: 36,
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                scrollDirection: Axis.horizontal,
                children: [
                  _PrimaryFilterButton(
                    label: 'Tutti',
                    isSelected: _primaryFilterIndex == 0,
                    onTap: () => setState(() => _primaryFilterIndex = 0),
                  ),
                  const SizedBox(width: 10),
                  _PrimaryFilterButton(
                    label: 'Controlli acqua',
                    isSelected: _primaryFilterIndex == 1,
                    onTap: () => setState(() => _primaryFilterIndex = 1),
                  ),
                  const SizedBox(width: 10),
                  _PrimaryFilterButton(
                    label: 'Manutenzioni',
                    isSelected: _primaryFilterIndex == 2,
                    onTap: () => setState(() => _primaryFilterIndex = 2),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Summary card
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              child: HistorySummaryCard(
                waterControlsCount: _state.getWaterControlsLast30Days(),
                maintenancesCount: _state.getMaintenancesLast30Days(),
                lastActivityDate: _state.getLastActivityDate(),
              ),
            ),
            const SizedBox(height: 16),

            // Content
            Expanded(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 440),
                child: _buildContent(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContent() {
    final records = _getFilteredRecords();

    if (records.isEmpty) {
      return _buildEmptyState();
    }

    final grouped = _groupByDate(records);
    final groupedKeys = grouped.keys.toList();

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 0),
      itemCount: groupedKeys.length * 2 - 1, // Groups + dividers
      itemBuilder: (context, index) {
        final isGroup = index.isEven;
        final groupIndex = index ~/ 2;

        if (isGroup) {
          final groupKey = groupedKeys[groupIndex];
          final groupRecords = grouped[groupKey]!;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Group header
              Padding(
                padding: const EdgeInsets.only(top: 4, bottom: 10),
                child: Text(
                  groupKey,
                  style: TextStyle(
                    color: AppColors.navy,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.3,
                  ),
                ),
              ),
              // Group records
              ...groupRecords.map((record) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: HistoryRecordCard(
                    record: record,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              InterventionRecordDetailScreen(
                            record: record,
                          ),
                        ),
                      );
                    },
                  ),
                );
              }),
            ],
          );
        } else {
          // Spacer between groups
          return const SizedBox(height: 8);
        }
      },
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: AppColors.softBlue,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Icon(
                Icons.history_rounded,
                color: AppColors.blue,
                size: 32,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Nessuna attività registrata',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: AppColors.navy,
                    fontWeight: FontWeight.w600,
                  ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 6),
            Text(
              'Gli interventi salvati compariranno qui',
              style: TextStyle(
                color: AppColors.secondary,
                fontSize: 13,
                fontWeight: FontWeight.w400,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // Navigate to new intervention screen
                // For now, just show a snackbar
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Apri nuovo intervento'),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.blue,
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 11),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 0,
              ),
              child: const Text(
                'Nuovo intervento',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PrimaryFilterButton extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _PrimaryFilterButton({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          gradient: isSelected
              ? LinearGradient(
                  colors: [AppColors.sky, AppColors.blue],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
              : null,
          color: isSelected ? null : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: isSelected
              ? null
              : Border.all(color: AppColors.border, width: 0.5),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: AppColors.blue.withValues(alpha: 0.2),
                    blurRadius: 10,
                    offset: const Offset(0, 3),
                  ),
                ]
              : [
                  BoxShadow(
                    color: AppColors.navy.withValues(alpha: 0.03),
                    blurRadius: 4,
                    offset: const Offset(0, 1),
                  ),
                ],
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : AppColors.secondary,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
