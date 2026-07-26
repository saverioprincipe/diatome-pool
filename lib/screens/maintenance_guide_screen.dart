import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

// TODO: Testi e immagini definitivi saranno inseriti dopo il completamento dell'app.
// Sezioni da ampliare:
// - Pulizia filtro: aggiungere video tutorial e sequenza fotografica
// - Pulizia skimmer: aggiungere diagramma componentistico
// - Controllo pH−: aggiungere checklist e avvisi di riordino
// - Trattamento antialga: aggiungere dosaggi e calendario di manutenzione

class MaintenanceGuideScreen extends StatefulWidget {
  const MaintenanceGuideScreen({super.key});

  @override
  State<MaintenanceGuideScreen> createState() => _MaintenanceGuideScreenState();
}

class _MaintenanceGuideScreenState extends State<MaintenanceGuideScreen> {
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
                      'Manutenzione',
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
                          'Pulizia filtro',
                          'La pulizia del filtro deve essere eseguita regolarmente. Segui le istruzioni del manuale del filtro. Verifica la pressione manometro settimanalmente.',
                        ),
                        const SizedBox(height: 12),
                        _buildExpandableSection(
                          1,
                          'Pulizia skimmer',
                          'Svuota il cestello dello skimmer due volte a settimana. Rimuovi foglie e detriti. Controlla le valvole di non ritorno.',
                        ),
                        const SizedBox(height: 12),
                        _buildExpandableSection(
                          2,
                          'Controllo pH−',
                          'Verifica il livello della tanica pH− settimanalmente. Se il livello è basso, pianifica la sostituzione. Non lasciare mai che si svuoti completamente.',
                        ),
                        const SizedBox(height: 12),
                        _buildExpandableSection(
                          3,
                          'Trattamento antialga',
                          'Applica il trattamento antialga secondo le istruzioni. Di solito è necessario mensile. Monitora la trasparenza dell\'acqua.',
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
