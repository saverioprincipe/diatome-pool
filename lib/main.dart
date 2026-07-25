import 'package:flutter/material.dart';

void main() {
  runApp(const DiatomeApp());
}

class DiatomeApp extends StatelessWidget {
  const DiatomeApp({super.key});

  @override
  Widget build(BuildContext context) {
    const background = Color(0xFFF5F8F7);
    const dark = Color(0xFF18363B);
    const aqua = Color(0xFF72BEC1);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'DIATOMÉ Pool',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: background,
        colorScheme: ColorScheme.fromSeed(
          seedColor: aqua,
          brightness: Brightness.light,
        ),
        fontFamily: 'Arial',
        textTheme: const TextTheme(
          headlineLarge: TextStyle(
            color: dark,
            fontSize: 34,
            fontWeight: FontWeight.w700,
            letterSpacing: -1.2,
          ),
          headlineSmall: TextStyle(
            color: dark,
            fontSize: 21,
            fontWeight: FontWeight.w700,
          ),
          bodyLarge: TextStyle(
            color: dark,
            fontSize: 16,
          ),
          bodyMedium: TextStyle(
            color: Color(0xFF708387),
            fontSize: 14,
          ),
        ),
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int currentIndex = 0;

  final List<Widget> pages = const [
    HomePage(),
    PlaceholderPage(
      title: 'Calendario',
      subtitle: 'Qui compariranno attività e scadenze.',
      icon: Icons.calendar_month_rounded,
    ),
    PlaceholderPage(
      title: 'Nuova attività',
      subtitle: 'Qui registreremo controlli e interventi.',
      icon: Icons.add_circle_outline_rounded,
    ),
    PlaceholderPage(
      title: 'Storico',
      subtitle: 'Qui troverai tutte le attività registrate.',
      icon: Icons.history_rounded,
    ),
    PlaceholderPage(
      title: 'Guida',
      subtitle: 'Informazioni disponibili solo quando servono.',
      icon: Icons.menu_book_rounded,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: pages[currentIndex],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: currentIndex,
        height: 76,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        onDestinationSelected: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.calendar_month_outlined),
            selectedIcon: Icon(Icons.calendar_month_rounded),
            label: 'Calendario',
          ),
          NavigationDestination(
            icon: Icon(Icons.add_circle_outline_rounded),
            selectedIcon: Icon(Icons.add_circle_rounded),
            label: 'Attività',
          ),
          NavigationDestination(
            icon: Icon(Icons.history_rounded),
            label: 'Storico',
          ),
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            selectedIcon: Icon(Icons.menu_book_rounded),
            label: 'Guida',
          ),
        ],
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 22, 20, 32),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Header(),
              const SizedBox(height: 34),
              Text(
                'Buonasera.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF397D81),
                    ),
              ),
              const SizedBox(height: 6),
              Text(
                'La piscina è sotto controllo.',
                style: Theme.of(context).textTheme.headlineLarge,
              ),
              const SizedBox(height: 10),
              Text(
                'Non risultano interventi urgenti.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 30),
              const SectionTitle(
                title: 'Stato dell’acqua',
                trailing: 'Aggiornato oggi',
              ),
              const SizedBox(height: 12),
              const Row(
                children: [
                  Expanded(
                    child: WaterCard(
                      label: 'pH',
                      value: '7,4',
                      status: 'Ottimale',
                      state: WaterState.good,
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: WaterCard(
                      label: 'Cloro',
                      value: '1,8',
                      unit: 'ppm',
                      status: 'Ottimale',
                      state: WaterState.good,
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: WaterCard(
                      label: 'Sale',
                      value: '3.400',
                      unit: 'ppm',
                      status: 'Ottimale',
                      state: WaterState.good,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 26),
              const FocusCard(),
              const SizedBox(height: 26),
              const TankCard(),
              const SizedBox(height: 26),
              const RecentActivityCard(),
            ],
          ),
        ),
      ),
    );
  }
}

class Header extends StatelessWidget {
  const Header({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'DIATOMÉ',
                style: TextStyle(
                  color: Color(0xFF18363B),
                  fontSize: 23,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 3.5,
                ),
              ),
              SizedBox(height: 3),
              Text(
                'Care, beautifully organized.',
                style: TextStyle(
                  color: Color(0xFF738589),
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
        IconButton.filledTonal(
          onPressed: () {},
          icon: const Icon(Icons.settings_outlined),
          tooltip: 'Impostazioni',
        ),
      ],
    );
  }
}

class SectionTitle extends StatelessWidget {
  const SectionTitle({
    required this.title,
    this.trailing,
    super.key,
  });

  final String title;
  final String? trailing;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
        ),
        if (trailing != null)
          Text(
            trailing!,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
      ],
    );
  }
}

enum WaterState { good, warning, critical }

class WaterCard extends StatelessWidget {
  const WaterCard({
    required this.label,
    required this.value,
    required this.status,
    required this.state,
    this.unit,
    super.key,
  });

  final String label;
  final String value;
  final String status;
  final WaterState state;
  final String? unit;

  Color get statusColor {
    switch (state) {
      case WaterState.good:
        return const Color(0xFF4F9C84);
      case WaterState.warning:
        return const Color(0xFFC89242);
      case WaterState.critical:
        return const Color(0xFFC9635D);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 148,
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.88),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: statusColor.withValues(alpha: 0.16),
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0D17383C),
            blurRadius: 24,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const Spacer(),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Flexible(
                child: Text(
                  value,
                  style: const TextStyle(
                    color: Color(0xFF18363B),
                    fontSize: 28,
                    fontWeight:FontWeight.w700,
                    letterSpacing: -1,
                  ),
                ),
              ),
              if (unit != null) ...[
                const SizedBox(width: 4),
                Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Text(
                    unit!,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Container(
                width: 7,
                height: 7,
                decoration: BoxDecoration(
                  color: statusColor,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 7),
              Flexible(
                child: Text(
                  status,
                  style: TextStyle(
                    color: statusColor,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class FocusCard extends StatelessWidget {
  const FocusCard({super.key});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'OGGI',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: const Color(0xFF397D81),
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1,
                ),
          ),
          const SizedBox(height: 9),
          Text(
            'Controlla pH e cloro',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontSize: 25,
                ),
          ),
          const SizedBox(height: 7),
          Text(
            'Tempo stimato: 2 minuti',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 18),
          FilledButton(
            onPressed: () {},
            style: FilledButton.styleFrom(
              padding: const EdgeInsets.symmetric(
                horizontal: 22,
                vertical: 15,
              ),
            ),
            child: const Text('Inizia'),
          ),
        ],
      ),
    );
  }
}

class TankCard extends StatelessWidget {
  const TankCard({super.key});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Row(
        children: [
          const CircleAvatar(
            radius: 25,
            backgroundColor: Color(0xFFE3F1EF),
            child: Icon(
              Icons.science_outlined,
              color: Color(0xFF397D81),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Tanica pH−',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 4),
                Text(
                  'Ultimo controllo: tanica OK',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
          ),
          TextButton(
            onPressed: () {
              showModalBottomSheet<void>(
                context: context,
                showDragHandle: true,
                builder: (context) {
                  return const Padding(
                    padding: EdgeInsets.fromLTRB(24, 8, 24, 34),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Tanica pH−',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(height: 14),
                        Text(
                          'Il sistema abbassa automaticamente il pH. '
                          'È necessario verificare soltanto che la tanica '
                          'non sia terminata e sostituirla quando è vuota.',
                        ),
                      ],
                    ),
                  );
                },
              );
            },
            child: const Text('Per saperne di più'),
          ),
        ],
      ),
    );
  }
}

class RecentActivityCard extends StatelessWidget {
  const RecentActivityCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionTitle(title: 'Ultima attività'),
        const SizedBox(height: 12),
        AppCard(
          child: Row(
            children: [
              const Icon(
                Icons.cleaning_services_outlined,
                color: Color(0xFF397D81),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Pulizia prefiltro',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Ieri · Saverio',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class AppCard extends StatelessWidget {
  const AppCard({
    required this.child,
    super.key,
  });

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(26),
        border: Border.all(
          color: const Color(0xFFE7EEED),
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0D17383C),
            blurRadius: 26,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: child,
    );
  }
}

class PlaceholderPage extends StatelessWidget {
  const PlaceholderPage({
    required this.title,
    required this.subtitle,
    required this.icon,
    super.key,
  });

  final String title;
  final String subtitle;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 52,
              color: const Color(0xFF397D81),
            ),
            const SizedBox(height: 20),
            Text(
              title,
              style: Theme.of(context).textTheme.headlineLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),
            Text(
              subtitle,
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
