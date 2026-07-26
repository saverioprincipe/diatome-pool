import 'package:flutter/material.dart';
import '../models/intervention_record.dart';
import '../state/pool_app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/cupertino_value_picker.dart';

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
  
  // Maintenance
  final Set<MaintenanceTask> _selectedTasks = {};
  String _otherNotes = '';
  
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
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: BackButton(color: AppColors.navy),
        title: Text(
          'Nuovo intervento',
          style: Theme.of(context).textTheme.titleLarge,
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 440),
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Type selector
                if (_selectedType == null) ...[
                  _buildTypeSelector(),
                ] else ...[
                  // Operator selector (always visible)
                  _buildOperatorSelector(),
                  const SizedBox(height: 24),
                  
                  if (_selectedType == InterventionType.waterControl)
                    _buildWaterControlForm()
                  else
                    _buildMaintenanceForm(),
                  
                  const SizedBox(height: 24),
                  _buildSaveButton(),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTypeSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Tipo di registrazione',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: _buildTypeCard(
                InterventionType.waterControl,
                'Controllo acqua',
                Icons.water_drop_outlined,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildTypeCard(
                InterventionType.maintenance,
                'Manutenzione',
                Icons.construction_outlined,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTypeCard(
    InterventionType type,
    String label,
    IconData icon,
  ) {
    return GestureDetector(
      onTap: () => setState(() => _selectedType = type),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 32, color: AppColors.blue),
            const SizedBox(height: 8),
            Text(label, style: Theme.of(context).textTheme.bodyMedium),
          ],
        ),
      ),
    );
  }

  Widget _buildOperatorSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Operatore',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.border),
          ),
          child: DropdownButton<String>(
            isExpanded: true,
            value: _selectedOperator,
            underline: const SizedBox(),
            items: _operators.map((op) {
              return DropdownMenuItem(
                value: op,
                child: Text(op, style: Theme.of(context).textTheme.bodyMedium),
              );
            }).toList(),
            onChanged: (value) {
              if (value != null) setState(() => _selectedOperator = value);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildWaterControlForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Parametri acqua',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 16),
        CupertinoValuePicker(
          label: 'pH',
          initialValue: _ph,
          minValue: 6.0,
          maxValue: 8.5,
          step: 0.1,
          valueFormatter: (v) => v.toStringAsFixed(1),
          onChanged: (value) => setState(() => _ph = value),
        ),
        const SizedBox(height: 12),
        CupertinoValuePicker(
          label: 'Cloro libero',
          initialValue: _chlorine,
          minValue: 0.0,
          maxValue: 5.0,
          step: 0.1,
          valueFormatter: (v) => '${v.toStringAsFixed(1)} mg/L',
          onChanged: (value) => setState(() => _chlorine = value),
        ),
        const SizedBox(height: 12),
        CupertinoValuePicker(
          label: 'Sale',
          initialValue: _salt.toDouble(),
          minValue: 2000,
          maxValue: 5000,
          step: 100,
          valueFormatter: (v) => '${v.toInt()} ppm',
          onChanged: (value) => setState(() => _salt = value.toInt()),
        ),
        const SizedBox(height: 16),
        _buildPhStatus(),
        const SizedBox(height: 12),
        _buildChlorineStatus(),
        const SizedBox(height: 12),
        _buildSaltStatus(),
      ],
    );
  }

  Widget _buildPhStatus() {
    String status = 'Regolare';
    Color statusColor = AppColors.success;
    
    if (_ph < 7.2) {
      status = 'pH basso: intervento manuale necessario';
    } else if (_ph > 7.6) {
      status = 'Il sistema automatico provvederà ad abbassarlo';
    }
    
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: statusColor.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: statusColor.withValues(alpha: 0.3)),
      ),
      child: Text(
        status,
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
          color: statusColor,
        ),
      ),
    );
  }

  Widget _buildChlorineStatus() {
    final isRegular = _chlorine >= 1.0 && _chlorine <= 2.0;
    final color = isRegular ? AppColors.success : AppColors.blue;
    final status = isRegular ? 'Regolare' : 'Fuori intervallo 1,0–2,0 mg/L';
    
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Text(
        status,
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
          color: color,
        ),
      ),
    );
  }

  Widget _buildSaltStatus() {
    final isRegular = _salt >= 2700 && _salt <= 4000;
    final color = isRegular ? AppColors.success : AppColors.blue;
    final status = isRegular ? 'Regolare' : 'Fuori intervallo 2.700–4.000 ppm';
    
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Text(
        status,
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
          color: color,
        ),
      ),
    );
  }

  Widget _buildMaintenanceForm() {
    final tasks = [
      (MaintenanceTask.antialgaeTreatment, 'Trattamento antialga'),
      (MaintenanceTask.prefilteCleaning, 'Pulizia prefiltro'),
      (MaintenanceTask.filterCleaning, 'Pulizia filtro'),
      (MaintenanceTask.poolCleaning, 'Pulizia piscina'),
      (MaintenanceTask.phMinusTankControl, 'Controllo tanica pH−'),
      (MaintenanceTask.phMinusTankReplacement, 'Sostituzione tanica pH−'),
      (MaintenanceTask.other, 'Altro'),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Attività di manutenzione',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 12),
        ...tasks.map((task) {
          final (taskEnum, taskLabel) = task;
          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: CheckboxListTile(
              value: _selectedTasks.contains(taskEnum),
              onChanged: (checked) {
                setState(() {
                  if (checked ?? false) {
                    _selectedTasks.add(taskEnum);
                  } else {
                    _selectedTasks.remove(taskEnum);
                  }
                });
              },
              title: Text(
                taskLabel,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              contentPadding: const EdgeInsets.symmetric(horizontal: 8),
              activeColor: AppColors.blue,
            ),
          );
        }),
        if (_selectedTasks.contains(MaintenanceTask.other)) ...[
          const SizedBox(height: 12),
          TextField(
            onChanged: (value) => setState(() => _otherNotes = value),
            decoration: InputDecoration(
              hintText: 'Note aggiuntive',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: AppColors.border),
              ),
              contentPadding: const EdgeInsets.all(12),
            ),
            maxLines: 3,
          ),
        ],
      ],
    );
  }

  Widget _buildSaveButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.blue,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        onPressed: _canSave() ? _saveIntervention : null,
        child: Text(
          'Salva intervento',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            color: Colors.white,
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
    
    WaterReading? waterReading;
    if (_selectedType == InterventionType.waterControl) {
      waterReading = WaterReading(
        ph: _ph,
        chlorine: _chlorine,
        salt: _salt,
      );
    }

    final record = InterventionRecord(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      timestamp: DateTime.now(),
      operator: _selectedOperator,
      type: _selectedType!,
      waterReading: waterReading,
      maintenanceTasks: _selectedTasks.toList(),
      notes: _selectedType == InterventionType.maintenance && _selectedTasks.contains(MaintenanceTask.other)
          ? _otherNotes
          : null,
    );

    state.addIntervention(record);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Intervento salvato')),
      );
      Navigator.pop(context);
    }
  }
}
