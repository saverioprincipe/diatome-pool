import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

// TODO: Testi e immagini definitivi saranno inseriti dopo il completamento dell'app.
// Sezioni da ampliare:
// - Come si effettua il controllo: aggiungere passaggi dettagliati con immagini
// - Dove prelevare il campione: aggiungere diagramma della piscina e foto
// - Valori di riferimento: aggiungere tabella interattiva
// - Note operative: aggiungere checklist e consigli video

class WaterControlGuideScreen extends StatefulWidget {
  const WaterControlGuideScreen({super.key});

  @override
  State<WaterControlGuideScreen> createState() => _WaterControlGuideScreenState();
}

class _WaterControlGuideScreenState extends State<WaterControlGuideScreen> {
  final Set<int> _expandedSections = {};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Container(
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
                      'Controllo acqua',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: AppColors.navy,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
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
                        _buildExpandableSection(
                          0,
                          'Come si effettua il controllo',
                          'Il controllo acqua deve essere eseguito quotidianamente. Utilizza i reagenti forniti nel kit di test per misurare pH, cloro e salinità. Registra i valori misurati nell\'app.',
                        ),
                        const SizedBox(height: 12),
                        _buildExpandableSection(
                          1,
                          'Dove prelevare il campione',
                          'Preleva il campione a almeno 30 cm di profondità, lontano dagli skimmer e dai getti. Utilizza un contenitore pulito per il prelievo.',
                        ),
                        const SizedBox(height: 12),
                        _buildExpandableSection(
                          2,
                          'Valori di riferimento',
                          'pH: 7,2–7,6 | Cloro: 1,0–2,0 mg/L | Sale: 2.700–4.000 ppm',
                        ),
                        const SizedBox(height: 12),
                        _buildExpandableSection(
                          3,
                          'Note operative',
                          'Mantieni il kit di test in luogo fresco e asciutto. Sostituisci i reagenti scaduti. Calibra i sensori secondo le istruzioni del produttore.',
                        ),
                        const SizedBox(height: 20),
                        // TODO: Placeholder per future immagini guide
                        // Sostituire con immagini reali quando disponibili
                        Container(
                          height: 120,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(color: AppColors.border, width: 1),
                          ),
                          child: Center(
                            child: Text(
                              '📷 Spazio riservato per immagini guide',
                              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: AppColors.secondary,
                              ),
                            ),
                          ),
                        ),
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

  Widget _buildExpandableSection(
    int index,
    String title,
    String content,
  ) {
    final isExpanded = _expandedSections.contains(index);

    return GestureDetector(
      onTap: () {
        setState(() {
          if (isExpanded) {
            _expandedSections.remove(index);
          } else {
            _expandedSections.add(index);
          }
        });
      },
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
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      title,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: AppColors.navy,
                        fontWeight: FontWeight.w600,
                      ),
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
              Container(
                height: 1,
                color: AppColors.border,
              ),
              Padding(
                padding: const EdgeInsets.all(14),
                child: Text(
                  content,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.secondary,
                    height: 1.5,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
