import 'package:flutter/material.dart';
import '../models/intervention_record.dart';
import '../theme/app_theme.dart';

class HistoryFilterSheet extends StatefulWidget {
  final InterventionType? initialType;
  final String? initialOperator;
  final List<String> availableOperators;
  final Function(InterventionType?, String?, bool) onApplyFilters;

  const HistoryFilterSheet({
    super.key,
    required this.initialType,
    required this.initialOperator,
    required this.availableOperators,
    required this.onApplyFilters,
  });

  @override
  State<HistoryFilterSheet> createState() => _HistoryFilterSheetState();
}

class _HistoryFilterSheetState extends State<HistoryFilterSheet> {
  late InterventionType? selectedType;
  late String? selectedOperator;
  late bool onlyWithNotes;

  @override
  void initState() {
    super.initState();
    selectedType = widget.initialType;
    selectedOperator = widget.initialOperator;
    onlyWithNotes = false;
  }

  void _apply() {
    widget.onApplyFilters(selectedType, selectedOperator, onlyWithNotes);
    Navigator.pop(context);
  }

  void _clearFilters() {
    setState(() {
      selectedType = null;
      selectedOperator = null;
      onlyWithNotes = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            18,
            20,
            18,
            20 + MediaQuery.of(context).viewInsets.bottom,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Filtri avanzati',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: AppColors.navy,
                        ),
                  ),
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: AppColors.background,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(
                        Icons.close_rounded,
                        color: AppColors.navy,
                        size: 18,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Tipologia
              Text(
                'Tipologia attività',
                style: TextStyle(
                  color: AppColors.navy,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 10,
                children: [
                  _FilterChip(
                    label: 'Controlli acqua',
                    selected: selectedType == InterventionType.waterControl,
                    onTap: () => setState(() {
                      selectedType = selectedType == InterventionType.waterControl
                          ? null
                          : InterventionType.waterControl;
                    }),
                  ),
                  _FilterChip(
                    label: 'Manutenzioni',
                    selected: selectedType == InterventionType.maintenance,
                    onTap: () => setState(() {
                      selectedType = selectedType == InterventionType.maintenance
                          ? null
                          : InterventionType.maintenance;
                    }),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Operatore
              Text(
                'Operatore',
                style: TextStyle(
                  color: AppColors.navy,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: widget.availableOperators.map((op) {
                  return _OperatorButton(
                    label: op,
                    selected: selectedOperator == op,
                    onTap: () => setState(() {
                      selectedOperator = selectedOperator == op ? null : op;
                    }),
                  );
                }).toList(),
              ),
              const SizedBox(height: 20),

              // Note
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                decoration: BoxDecoration(
                  color: AppColors.softBlue,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: AppColors.border,
                    width: 0.5,
                  ),
                ),
                child: Row(
                  children: [
                    Checkbox(
                      value: onlyWithNotes,
                      onChanged: (value) {
                        setState(() {
                          onlyWithNotes = value ?? false;
                        });
                      },
                      fillColor: WidgetStateProperty.all(
                        onlyWithNotes ? AppColors.blue : Colors.transparent,
                      ),
                      side: BorderSide(
                        color: AppColors.secondary,
                        width: 1.5,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Solo attività con note',
                        style: TextStyle(
                          color: AppColors.navy,
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Buttons
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _clearFilters,
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(
                          color: AppColors.border,
                          width: 1,
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 13),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        'Azzera',
                        style: TextStyle(
                          color: AppColors.secondary,
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _apply,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.blue,
                        padding: const EdgeInsets.symmetric(vertical: 13),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 0,
                      ),
                      child: const Text(
                        'Applica',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _FilterChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? Colors.white : AppColors.background,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: selected ? AppColors.blue : AppColors.border,
            width: selected ? 1.5 : 0.5,
          ),
          boxShadow: selected
              ? [
                  BoxShadow(
                    color: AppColors.blue.withValues(alpha: 0.15),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ]
              : [],
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? AppColors.blue : AppColors.secondary,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

class _OperatorButton extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _OperatorButton({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? AppColors.blue : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: selected ? AppColors.blue : AppColors.border,
            width: 1,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? Colors.white : AppColors.navy,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
