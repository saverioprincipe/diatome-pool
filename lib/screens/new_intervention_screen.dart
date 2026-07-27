import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../models/intervention_record.dart';
import '../state/pool_app_state.dart';
import '../state/auth_state.dart';
import '../theme/app_theme.dart';
import '../widgets/cupertino_value_picker.dart';
import '../widgets/guide_access_card.dart';
import 'water_control_guide_screen.dart';
import 'maintenance_guide_screen.dart';

class NewInterventionScreen extends StatefulWidget {
  const NewInterventionScreen({super.key});

  @override
  State<NewInterventionScreen> createState() => _NewInterventionScreenState();
}

class _NewInterventionScreenState extends State<NewInterventionScreen> {
  InterventionType? _selectedType;
  String _selectedOperator = 'Saverio';

  // Water control values
  double _ph = 7.4;
  double _chlorine = 1.8;
  int _salt = 3400;
  String _waterNotes = '';

  // Maintenance
  final Set<MaintenanceTask> _selectedTasks = {};
  String _maintenanceNotes = '';

  final List<String> _operators = [
    'Pietro',
    'Maria Carmen',
    'Angelo',
    'Saverio',
    'Laura',
    'Tecnico',
  ];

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
                        if (_selectedType == null) ...[
                          _buildTypeSelection(),
                        ] else ...[
                          _buildOperatorChips(),
                          const SizedBox(height: 24),
                          if (_selectedType == InterventionType.waterControl)
                            _buildWaterControlForm()
                          else
                            _buildMaintenanceForm(),
                          const SizedBox(height: 24),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            ),
            if (_selectedType != null)
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 16,
                ),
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
              'Nuovo intervento',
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

  Widget _buildTypeSelection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Nuovo intervento',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            color: AppColors.navy,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Seleziona il tipo di registrazione',
          style: Theme.of(
            context,
          ).textTheme.bodyMedium?.copyWith(color: AppColors.secondary),
        ),
        const SizedBox(height: 20),
        _buildOperatorChips(),
        const SizedBox(height: 28),
        _buildTypeCard(
          InterventionType.waterControl,
          'Controllo acqua',
          Icons.water_drop_outlined,
          'Registra i parametri attuali della piscina',
        ),
        const SizedBox(height: 12),
        _buildTypeCard(
          InterventionType.maintenance,
          'Manutenzione',
          Icons.construction_outlined,
          'Registra le attività di manutenzione eseguite',
        ),
      ],
    );
  }

  Widget _buildTypeCard(
    InterventionType type,
    String label,
    IconData icon,
    String description,
  ) {
    return GestureDetector(
      onTap: () => setState(() => _selectedType = type),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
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
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: AppColors.sky.withValues(alpha: 0.15),
                shape: BoxShape.circle,
              ),
              child: Center(child: Icon(icon, size: 24, color: AppColors.sky)),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: AppColors.navy,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: Theme.of(
                      context,
                    ).textTheme.bodySmall?.copyWith(color: AppColors.secondary),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOperatorChips() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (_selectedType != null)
          Text(
            'Operatore',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppColors.navy,
              fontWeight: FontWeight.w600,
            ),
          ),
        if (_selectedType != null) const SizedBox(height: 12),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: _operators.map((operator) {
            final isSelected = operator == _selectedOperator;
            return GestureDetector(
              onTap: () => setState(() => _selectedOperator = operator),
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

  Widget _buildWaterControlForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Controllo acqua',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: AppColors.navy,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),
        GuideAccessCard(
          title: 'Guida al controllo',
          subtitle: 'Istruzioni, immagini e valori di riferimento',
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const WaterControlGuideScreen(),
              ),
            );
          },
        ),
        const SizedBox(height: 16),
        _buildWaterParameterCard('pH', _ph, '6,0 - 8,5', () async {
          showCupertinoModalPopup(
            context: context,
            builder: (_) => CupertinoValuePicker(
              label: 'pH',
              initialValue: _ph,
              minValue: 6.0,
              maxValue: 8.5,
              step: 0.1,
              valueFormatter: (v) => v.toStringAsFixed(1),
              onChanged: (value) => setState(() => _ph = value),
            ),
          );
        }, _getPhStatus()),
        const SizedBox(height: 12),
        _buildWaterParameterCard(
          'Cloro libero',
          _chlorine,
          '1,0 - 2,0 mg/L',
          () async {
            showCupertinoModalPopup(
              context: context,
              builder: (_) => CupertinoValuePicker(
                label: 'Cloro libero',
                initialValue: _chlorine,
                minValue: 0.0,
                maxValue: 5.0,
                step: 0.1,
                valueFormatter: (v) => '${v.toStringAsFixed(1)} mg/L',
                onChanged: (value) => setState(() => _chlorine = value),
              ),
            );
          },
          _getChlorineStatus(),
        ),
        const SizedBox(height: 12),
        _buildWaterParameterCard(
          'Sale',
          _salt.toDouble(),
          '2.700 - 4.000 ppm',
          () async {
            showCupertinoModalPopup(
              context: context,
              builder: (_) => CupertinoValuePicker(
                label: 'Sale',
                initialValue: _salt.toDouble(),
                minValue: 2000,
                maxValue: 5000,
                step: 100,
                valueFormatter: (v) => '${v.toInt()} ppm',
                onChanged: (value) => setState(() => _salt = value.toInt()),
              ),
            );
          },
          _getSaltStatus(),
        ),
        const SizedBox(height: 20),
        _buildNotesField(
          'Note',
          'Aggiungi eventuali appunti per questo intervento...',
          _waterNotes,
          (value) => setState(() => _waterNotes = value),
        ),
      ],
    );
  }

  Widget _buildWaterParameterCard(
    String label,
    double value,
    String range,
    VoidCallback onTap,
    Map<String, dynamic> status,
  ) {
    String displayValue = label == 'pH'
        ? value.toStringAsFixed(1).replaceAll('.', ',')
        : label == 'Cloro libero'
        ? value.toStringAsFixed(1).replaceAll('.', ',')
        : value.toInt().toString();

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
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
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: AppColors.sky.withValues(alpha: 0.15),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Icon(
                  Icons.water_drop_outlined,
                  color: AppColors.sky,
                  size: 24,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: Theme.of(
                      context,
                    ).textTheme.bodySmall?.copyWith(color: AppColors.secondary),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Text(
                        displayValue,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: AppColors.navy,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        range,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppColors.secondary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: (status['color'] as Color).withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      status['label'],
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: status['color'],
                        fontSize: 11,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right, color: AppColors.border, size: 20),
          ],
        ),
      ),
    );
  }

  Map<String, dynamic> _getPhStatus() {
    if (_ph < 7.2) {
      return {'label': 'pH basso', 'color': AppColors.blue};
    } else if (_ph > 7.6) {
      return {'label': 'Sistema auto', 'color': AppColors.blue};
    } else {
      return {'label': 'Regolare', 'color': AppColors.success};
    }
  }

  Map<String, dynamic> _getChlorineStatus() {
    final isRegular = _chlorine >= 1.0 && _chlorine <= 2.0;
    return {
      'label': isRegular ? 'Regolare' : 'Fuori intervallo',
      'color': isRegular ? AppColors.success : AppColors.blue,
    };
  }

  Map<String, dynamic> _getSaltStatus() {
    final isRegular = _salt >= 2700 && _salt <= 4000;
    return {
      'label': isRegular ? 'Regolare' : 'Fuori intervallo',
      'color': isRegular ? AppColors.success : AppColors.blue,
    };
  }

  Widget _buildMaintenanceForm() {
    final tasks = [
      (
        MaintenanceTask.antialgaeTreatment,
        'Trattamento antialga',
        Icons.science_outlined,
      ),
      (
        MaintenanceTask.prefilteCleaning,
        'Pulizia prefiltro',
        Icons.filter_list,
      ),
      (MaintenanceTask.filterCleaning, 'Pulizia filtro', Icons.filter_list),
      (MaintenanceTask.poolCleaning, 'Pulizia piscina', Icons.water_outlined),
      (
        MaintenanceTask.phMinusTankControl,
        'Controllo tanica pH−',
        Icons.local_shipping_outlined,
      ),
      (
        MaintenanceTask.phMinusTankReplacement,
        'Sostituzione tanica pH−',
        Icons.local_shipping_outlined,
      ),
      (MaintenanceTask.other, 'Altro', Icons.more_horiz),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Manutenzione',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: AppColors.navy,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),
        GuideAccessCard(
          title: 'Guida alla manutenzione',
          subtitle: 'Procedure, immagini e indicazioni operative',
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const MaintenanceGuideScreen()),
            );
          },
        ),
        const SizedBox(height: 16),
        ...tasks.map((task) {
          final (taskEnum, taskLabel, taskIcon) = task;
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _buildMaintenanceTaskCard(taskEnum, taskLabel, taskIcon),
          );
        }),
        const SizedBox(height: 20),
        _buildNotesField(
          'Note',
          'Aggiungi eventuali appunti per questo intervento...',
          _maintenanceNotes,
          (value) => setState(() => _maintenanceNotes = value),
        ),
      ],
    );
  }

  Widget _buildMaintenanceTaskCard(
    MaintenanceTask task,
    String label,
    IconData icon,
  ) {
    final isSelected = _selectedTasks.contains(task);

    return GestureDetector(
      onTap: () {
        setState(() {
          if (isSelected) {
            _selectedTasks.remove(task);
          } else {
            _selectedTasks.add(task);
          }
        });
      },
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isSelected ? AppColors.blue : AppColors.border,
            width: isSelected ? 1.5 : 1,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: AppColors.blue.withValues(alpha: 0.12),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ]
              : [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.04),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppColors.sky.withValues(alpha: 0.15),
                shape: BoxShape.circle,
              ),
              child: Center(child: Icon(icon, color: AppColors.sky, size: 20)),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.navy,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: isSelected ? AppColors.blue : Colors.transparent,
                border: Border.all(
                  color: isSelected ? AppColors.blue : AppColors.secondary,
                  width: 1.5,
                ),
                borderRadius: BorderRadius.circular(6),
              ),
              child: isSelected
                  ? const Center(
                      child: Icon(Icons.check, size: 14, color: Colors.white),
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNotesField(
    String label,
    String placeholder,
    String value,
    Function(String) onChanged,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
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
            onChanged: onChanged,
            maxLines: 4,
            decoration: InputDecoration(
              hintText: placeholder,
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
            onTap: _canSave() ? _saveIntervention : null,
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

  bool _canSave() {
    if (_selectedType == InterventionType.waterControl) {
      return true;
    } else {
      return _selectedTasks.isNotEmpty;
    }
  }

  void _saveIntervention() {
    final state = PoolAppState();
    final authUser = AuthState().currentUser;

    WaterReading? waterReading;
    if (_selectedType == InterventionType.waterControl) {
      waterReading = WaterReading(ph: _ph, chlorine: _chlorine, salt: _salt);
    }

    final record = InterventionRecord(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      timestamp: DateTime.now(),
      operator: _selectedOperator,
      type: _selectedType!,
      waterReading: waterReading,
      maintenanceTasks: _selectedTasks.toList(),
      notes: _selectedType == InterventionType.waterControl
          ? (_waterNotes.isNotEmpty ? _waterNotes : null)
          : (_maintenanceNotes.isNotEmpty ? _maintenanceNotes : null),
      createdByUserId: authUser?.id,
      createdByDisplayName: authUser?.displayName,
    );

    state.addIntervention(record);

    if (mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Intervento salvato')));
      Navigator.pop(context);
    }
  }
}
