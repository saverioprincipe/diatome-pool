import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class WaterTestSaltGuideScreen extends StatefulWidget {
  const WaterTestSaltGuideScreen({super.key});

  @override
  State<WaterTestSaltGuideScreen> createState() =>
      _WaterTestSaltGuideScreenState();
}

class _WaterTestSaltGuideScreenState extends State<WaterTestSaltGuideScreen> {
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
                    'Test del sale',
                    style: TextStyle(
                      color: AppColors.navy,
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Strisce titolatrici AquaChek Salt',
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
                        // Introduction card
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFEF7F0),
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(
                                color: const Color(0xFFFFEDD2),
                                width: 0.5,
                              ),
                            ),
                            child: const Text(
                              'Le AquaChek Salt sono strisce titolatrici. Non funzionano confrontando quadratini colorati, ma misurando una reazione chimica. Leggerai il risultato sulla scala della striscia e lo convertirai in ppm usando la tabella del flacone.',
                              style: TextStyle(
                                color: Color(0xFFC9744C),
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                height: 1.5,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        // Step 1: Prepare sample
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: _buildStepCard(
                            0,
                            '1',
                            'Prepara il campione',
                            'Versa circa 2,5 cm di acqua della piscina in un contenitore pulito e asciutto.',
                            [],
                          ),
                        ),
                        const SizedBox(height: 12),
                        // Step 2: Insert strip
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: _buildStepCard(
                            1,
                            '2',
                            'Inserisci la striscia',
                            'Posiziona verticalmente la parte inferiore della striscia nel campione.',
                            ['Non immergere completamente la striscia'],
                          ),
                        ),
                        const SizedBox(height: 12),
                        // Step 3: Wait
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: _buildStepCard(
                            2,
                            '3',
                            'Attendi la lettura',
                            'Lascia la striscia ferma nel campione finché la banda gialla superiore diventa scura.',
                            [],
                          ),
                        ),
                        const SizedBox(height: 12),
                        // Step 4: Convert result
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: _buildStepCard(
                            3,
                            '4',
                            'Leggi il risultato',
                            'Leggi il valore raggiunto dalla banda sulla scala della striscia e confrontalo con la tabella stampata sul flacone per ottenere il valore in ppm.',
                            [],
                            customContent: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [_buildConversionFlow()],
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        // Storage card
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: _buildStorageCard(),
                        ),
                        const SizedBox(height: 24),
                        // Salt Interpretation
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: _buildSaltInterpretationCard(),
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
                    else if (details.isNotEmpty) ...[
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
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildConversionFlow() {
    return Column(
      children: [
        // Visual representation of strip conversion
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.softBlue,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: AppColors.border, width: 0.5),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                '📏 Scala della striscia',
                style: TextStyle(
                  color: AppColors.navy,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              Container(
                height: 40,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                    colors: [
                      Colors.yellow.shade200,
                      Colors.yellow.shade400,
                      Colors.yellow.shade600,
                    ],
                  ),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Align(
                  alignment: Alignment.centerRight,
                  child: Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: Container(
                      width: 3,
                      height: 20,
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(1.5),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Leggi il valore dove la banda gialla cambia colore.',
                style: TextStyle(
                  color: AppColors.secondary,
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        // Arrow down
        const Icon(Icons.arrow_downward_rounded, color: AppColors.blue),
        const SizedBox(height: 12),
        // Conversion table reference
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.softBlue,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: AppColors.border, width: 0.5),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                '📋 Tabella di conversione',
                style: TextStyle(
                  color: AppColors.navy,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Confronta il valore letto sulla striscia con la tabella stampata sul flacone AquaChek.',
                style: TextStyle(
                  color: AppColors.secondary,
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const Text(
                  'Tabella: Valore lettura → PPM salt\n\nEs: 300 → 1800 ppm',
                  style: TextStyle(
                    color: AppColors.navy,
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                    fontFamily: 'monospace',
                    height: 1.4,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        // Arrow down
        const Icon(Icons.arrow_downward_rounded, color: AppColors.blue),
        const SizedBox(height: 12),
        // Result
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color(0xFFF0F9FF),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: const Color(0xFFCCE7FF), width: 1),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                '✓ Risultato finale',
                style: TextStyle(
                  color: AppColors.blue,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Il valore in ppm è pronto per essere registrato nell\'app.',
                style: TextStyle(
                  color: AppColors.secondary,
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStorageCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Conservazione delle strisce',
            style: TextStyle(
              color: AppColors.navy,
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 12),
          _buildStoragePoint('Chiudi bene il flacone dopo ogni uso'),
          _buildStoragePoint(
            'Utilizza dita asciutte quando maneggi le strisce',
          ),
          _buildStoragePoint('Evita che entri umidità nel flacone'),
          _buildStoragePoint('Non utilizzare strisce scadute'),
        ],
      ),
    );
  }

  Widget _buildStoragePoint(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(right: 8, top: 2),
            child: Icon(
              Icons.check_circle_rounded,
              color: AppColors.blue,
              size: 16,
            ),
          ),
          Expanded(
            child: Text(
              text,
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
    );
  }

  Widget _buildSaltInterpretationCard() {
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
            child: const Text(
              'Interpretazione della salinità',
              style: TextStyle(
                color: AppColors.navy,
                fontSize: 14,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          _buildSaltState(
            0,
            'Basso',
            'Sale < minSalt',
            const Color(0xFFFFD4D4),
            const Color(0xFFC9546F),
          ),
          Container(height: 1, color: AppColors.border),
          _buildSaltState(
            1,
            'Regolare',
            'Sale regolare',
            const Color(0xFFD4FFD4),
            const Color(0xFF4C9A4C),
          ),
          Container(height: 1, color: AppColors.border),
          _buildSaltState(
            2,
            'Alto',
            'Sale > maxSalt',
            const Color(0xFFD4E8FF),
            const Color(0xFF1264D9),
          ),
        ],
      ),
    );
  }

  Widget _buildSaltState(
    int index,
    String label,
    String status,
    Color bgColor,
    Color textColor,
  ) {
    final stateKey = 'salt-$index';
    final isExpanded = _expandedInterpretations.contains(stateKey);

    return GestureDetector(
      onTap: () {
        setState(() {
          if (isExpanded) {
            _expandedInterpretations.remove(stateKey);
          } else {
            _expandedInterpretations.add(stateKey);
          }
        });
      },
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: bgColor,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        label,
                        style: const TextStyle(
                          color: AppColors.navy,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        status,
                        style: TextStyle(
                          color: textColor,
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
          if (isExpanded) ...[
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
              child: _buildSaltStateDetails(label),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildSaltStateDetails(String status) {
    if (status == 'Basso') {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Verifica il risultato con una seconda striscia per confermare.',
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
                    side: const BorderSide(color: AppColors.border, width: 0.5),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    'Ripeti con 2ª striscia',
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
            'Non aggiungere altro sale.',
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
              '✓ Se confermato, richiedere valutazione tecnica',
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
                    side: const BorderSide(color: AppColors.border, width: 0.5),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    'Ripeti test',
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
