import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class WaterTestPhChlorineGuideScreen extends StatefulWidget {
  const WaterTestPhChlorineGuideScreen({super.key});

  @override
  State<WaterTestPhChlorineGuideScreen> createState() =>
      _WaterTestPhChlorineGuideScreenState();
}

class _WaterTestPhChlorineGuideScreenState
    extends State<WaterTestPhChlorineGuideScreen> {
  final Set<int> _expandedSteps = {};
  final Set<String> _expandedInterpretations = {};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.border, width: 0.5),
                      ),
                      child: const Icon(
                        Icons.arrow_back_rounded,
                        color: AppColors.navy,
                        size: 20,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Test pH e cloro',
                    style: TextStyle(
                      color: AppColors.navy,
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Comparatore con pastiglie Phenol Red e DPD 1',
                    style: TextStyle(
                      color: AppColors.secondary,
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
            // Content
            Expanded(
              child: SingleChildScrollView(
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 440),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // Step 1: Sample Collection
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: _buildStepCard(
                            0,
                            '1',
                            'Preleva il campione',
                            'Risciacqua il comparatore con l\'acqua della piscina e riempi entrambe le camere fino al livello previsto.',
                            [
                              'Preleva l\'acqua lontano da bocchette di immissione, skimmer e punti di dosaggio',
                              'Utilizza acqua prelevata sotto la superficie',
                              'Non toccare l\'interno delle camere con le dita',
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),
                        // Step 2: Insert tablets
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: _buildStepCard(
                            1,
                            '2',
                            'Inserisci le pastiglie',
                            'Utilizza una pastiglia per ogni test.',
                            [],
                            customContent: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _buildTabletSubcard(
                                  'pH',
                                  'Phenol Red',
                                  'Inserisci una pastiglia Phenol Red nella camera pH.',
                                ),
                                const SizedBox(height: 10),
                                _buildTabletSubcard(
                                  'Cloro libero',
                                  'DPD 1',
                                  'Inserisci una pastiglia DPD 1 nella camera del cloro libero.',
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        // Step 3: Dissolving
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: _buildStepCard(
                            2,
                            '3',
                            'Sciogli e miscela',
                            'Chiudi le camere. Favorisci la completa dissoluzione delle pastiglie e miscela delicatamente senza perdere acqua.',
                            [],
                          ),
                        ),
                        const SizedBox(height: 12),
                        // Step 4: Reading
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: _buildStepCard(
                            3,
                            '4',
                            'Confronta i colori',
                            'Tieni il comparatore davanti a uno sfondo chiaro, evitando luce colorata o riflessi diretti.',
                            [],
                            customContent: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _buildScaleReference('pH', '6,8–8,2'),
                                const SizedBox(height: 12),
                                _buildScaleReference('Cloro', '0,5–6,0 mg/L'),
                                const SizedBox(height: 12),
                                Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFFEF3F3),
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(
                                      color: const Color(0xFFFFCCCC),
                                      width: 0.5,
                                    ),
                                  ),
                                  child: const Text(
                                    'Nell\'app il valore deve essere inserito manualmente in base al colore osservato.',
                                    style: TextStyle(
                                      color: Color(0xFFC9546F),
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),
                        // Record values button
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: ElevatedButton(
                            onPressed: () {
                              // Navigate to water control recording
                              // For now, just pop back
                              Navigator.pop(context);
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.blue,
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: const Text(
                              'Registra i valori',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),
                        // pH Interpretation
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: _buildInterpretationCard(
                            'pH',
                            'Interpretazione del pH',
                            [
                              {
                                'label': 'Basso',
                                'status': 'pH < 7,2',
                                'color': const Color(0xFFFFD4D4),
                                'textColor': const Color(0xFFC9546F),
                              },
                              {
                                'label': 'Regolare',
                                'status': 'pH 7,2 – 7,6',
                                'color': const Color(0xFFD4FFD4),
                                'textColor': const Color(0xFF4C9A4C),
                              },
                              {
                                'label': 'Alto',
                                'status': 'pH > 7,6',
                                'color': const Color(0xFFD4E8FF),
                                'textColor': const Color(0xFF1264D9),
                              },
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),
                        // Chlorine Interpretation
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: _buildInterpretationCard(
                            'Cl',
                            'Interpretazione del cloro',
                            [
                              {
                                'label': 'Basso',
                                'status': 'Cl < 1,0 mg/L',
                                'color': const Color(0xFFFFD4D4),
                                'textColor': const Color(0xFFC9546F),
                              },
                              {
                                'label': 'Regolare',
                                'status': 'Cl 1,0 – 2,0 mg/L',
                                'color': const Color(0xFFD4FFD4),
                                'textColor': const Color(0xFF4C9A4C),
                              },
                              {
                                'label': 'Alto',
                                'status': 'Cl > 2,0 mg/L',
                                'color': const Color(0xFFD4E8FF),
                                'textColor': const Color(0xFF1264D9),
                              },
                            ],
                          ),
                        ),
                        const SizedBox(height: 32),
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

  Widget _buildStepCard(
    int index,
    String stepNumber,
    String title,
    String description,
    List<String> details, {
    Widget? customContent,
  }) {
    final isExpanded = _expandedSteps.contains(index);

    return GestureDetector(
      onTap: () {
        setState(() {
          if (isExpanded) {
            _expandedSteps.remove(index);
          } else {
            _expandedSteps.add(index);
          }
        });
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.border, width: 0.5),
          boxShadow: [
            BoxShadow(
              color: AppColors.navy.withValues(alpha: 0.06),
              blurRadius: 12,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: const BoxDecoration(
                      color: AppColors.softBlue,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        stepNumber,
                        style: const TextStyle(
                          color: AppColors.blue,
                          fontWeight: FontWeight.w700,
                          fontSize: 16,
                        ),
                      ),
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
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          description,
                          style: const TextStyle(
                            color: AppColors.secondary,
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    isExpanded ? Icons.expand_less : Icons.expand_more,
                    color: AppColors.blue,
                    size: 24,
                  ),
                ],
              ),
            ),
            if (isExpanded) ...[
              Container(height: 1, color: AppColors.border),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (customContent != null)
                      customContent
                    else ...[
                      if (details.isNotEmpty) ...[
                        const Text(
                          'Indicazioni:',
                          style: TextStyle(
                            color: AppColors.navy,
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 8),
                        ...details.map(
                          (detail) => Padding(
                            padding: const EdgeInsets.only(bottom: 6),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  '• ',
                                  style: TextStyle(
                                    color: AppColors.secondary,
                                    fontSize: 12,
                                  ),
                                ),
                                Expanded(
                                  child: Text(
                                    detail,
                                    style: const TextStyle(
                                      color: AppColors.secondary,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w400,
                                      height: 1.4,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ],
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildTabletSubcard(String label, String tablet, String description) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.softBlue,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.border, width: 0.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                label,
                style: const TextStyle(
                  color: AppColors.navy,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: AppColors.blue,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  tablet,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            description,
            style: const TextStyle(
              color: AppColors.secondary,
              fontSize: 12,
              fontWeight: FontWeight.w400,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildScaleReference(String parameter, String range) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.softBlue,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.border, width: 0.5),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            parameter,
            style: const TextStyle(
              color: AppColors.navy,
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
          Text(
            range,
            style: const TextStyle(
              color: AppColors.blue,
              fontSize: 13,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInterpretationCard(
    String key,
    String title,
    List<Map<String, dynamic>> states,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border, width: 0.5),
        boxShadow: [
          BoxShadow(
            color: AppColors.navy.withValues(alpha: 0.06),
            blurRadius: 12,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              title,
              style: const TextStyle(
                color: AppColors.navy,
                fontSize: 14,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          ...states.asMap().entries.map((entry) {
            final index = entry.key;
            final state = entry.value;
            final stateKey = '$key-$index';
            final isExpanded = _expandedInterpretations.contains(stateKey);

            return Column(
              children: [
                if (index > 0) Container(height: 1, color: AppColors.border),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      if (isExpanded) {
                        _expandedInterpretations.remove(stateKey);
                      } else {
                        _expandedInterpretations.add(stateKey);
                      }
                    });
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      children: [
                        Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: state['color'] as Color,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                state['label'] as String,
                                style: const TextStyle(
                                  color: AppColors.navy,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                state['status'] as String,
                                style: TextStyle(
                                  color: state['textColor'] as Color,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Icon(
                          isExpanded ? Icons.expand_less : Icons.expand_more,
                          color: AppColors.blue,
                          size: 20,
                        ),
                      ],
                    ),
                  ),
                ),
                if (isExpanded) ...[
                  Container(height: 1, color: AppColors.border),
                  Padding(
                    padding: const EdgeInsets.all(14),
                    child: _buildInterpretationDetails(
                      key,
                      state['label'] as String,
                    ),
                  ),
                ],
              ],
            );
          }),
        ],
      ),
    );
  }

  Widget _buildInterpretationDetails(String parameter, String status) {
    if (parameter == 'pH') {
      if (status == 'Basso') {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'È necessario intervento manuale.',
              style: TextStyle(
                color: AppColors.secondary,
                fontSize: 12,
                fontWeight: FontWeight.w400,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0xFFFFE8E8),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: const Color(0xFFFFCCCC), width: 0.5),
              ),
              child: const Text(
                '⚠️ Non usare CTX-15c pH− senza consulenza tecnica',
                style: TextStyle(
                  color: Color(0xFFC9546F),
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(
                        color: AppColors.border,
                        width: 0.5,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      'Ripeti controllo',
                      style: TextStyle(
                        color: AppColors.navy,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        );
      } else if (status == 'Regolare') {
        return const Text(
          'Nessun intervento necessario. Mantieni il controllo regolare.',
          style: TextStyle(
            color: AppColors.secondary,
            fontSize: 12,
            fontWeight: FontWeight.w400,
            height: 1.4,
          ),
        );
      } else {
        // Alto
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Correzione affidata a sistema automatico.',
              style: TextStyle(
                color: AppColors.secondary,
                fontSize: 12,
                fontWeight: FontWeight.w400,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0xFFE8F4FF),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: const Color(0xFFCCE7FF), width: 0.5),
              ),
              child: const Text(
                '✓ Non versare manualmente correttivi',
                style: TextStyle(
                  color: AppColors.blue,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(
                        color: AppColors.border,
                        width: 0.5,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      'Verifica tanica',
                      style: TextStyle(
                        color: AppColors.navy,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(
                        color: AppColors.border,
                        width: 0.5,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      'Ripeti controllo',
                      style: TextStyle(
                        color: AppColors.navy,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        );
      }
    } else {
      // Chlorine
      if (status == 'Basso') {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Verifica pH prima di aggiungere cloro.',
              style: TextStyle(
                color: AppColors.secondary,
                fontSize: 12,
                fontWeight: FontWeight.w400,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(
                        color: AppColors.border,
                        width: 0.5,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      'Consulta CTX-200GR',
                      style: TextStyle(
                        color: AppColors.navy,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        );
      } else if (status == 'Regolare') {
        return const Text(
          'Nessun intervento necessario. Mantieni il controllo regolare.',
          style: TextStyle(
            color: AppColors.secondary,
            fontSize: 12,
            fontWeight: FontWeight.w400,
            height: 1.4,
          ),
        );
      } else {
        // Alto
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Non aggiungere altro dicloro.',
              style: TextStyle(
                color: AppColors.secondary,
                fontSize: 12,
                fontWeight: FontWeight.w400,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0xFFFFE8E8),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: const Color(0xFFFFCCCC), width: 0.5),
              ),
              child: const Text(
                '⚠️ Cloro > 4,0 mg/L: sospendi uso piscina',
                style: TextStyle(
                  color: Color(0xFFC9546F),
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(
                        color: AppColors.border,
                        width: 0.5,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      'Ripeti controllo',
                      style: TextStyle(
                        color: AppColors.navy,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        );
      }
    }
  }
}
