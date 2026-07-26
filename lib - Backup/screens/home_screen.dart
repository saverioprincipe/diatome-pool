import 'package:flutter/material.dart';
import '../widgets/hero_section.dart';
import '../widgets/pool_status_card.dart';
import '../widgets/ph_minus_tank_line.dart';
import '../widgets/upcoming_interventions_card.dart';
import '../widgets/new_intervention_button.dart';
import '../theme/app_theme.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width > 600;
    final maxWidth = isDesktop ? 440.0 : double.infinity;

    return SingleChildScrollView(
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxWidth),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Hero section with logo
              HeroSection(
                onMenuTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Menu')),
                  );
                },
                onNotificationTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Notifiche')),
                  );
                },
              ),

              // Pool status card (overlapping hero)
              Transform.translate(
                offset: const Offset(0, -40),
                child: PoolStatusCard(),
              ),

              const SizedBox(height: 24),

              // pH− Tank line
              PhMinusTankLine(
                onLinkTap: () {
                  _showPhMinusBottomSheet(context);
                },
              ),

              const SizedBox(height: 16),

              // Upcoming interventions
              UpcomingInterventionsCard(
                onCalendarTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Vai al calendario')),
                  );
                },
              ),

              const SizedBox(height: 20),

              // New intervention button
              NewInterventionButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Nuovo intervento')),
                  );
                },
              ),

              // Space for bottom navigation
              const SizedBox(height: 100),
            ],
          ),
        ),
      ),
    );
  }

  void _showPhMinusBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Tanica pH−',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 16),
              Text(
                'Controlla soltanto che la tanica non sia terminata. Sostituiscila quando è vuota.',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.aqua,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  child: Text(
                    'Chiudi',
                    style: Theme.of(context).textTheme.labelLarge!.copyWith(
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
