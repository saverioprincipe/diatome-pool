import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../widgets/floating_bottom_bar.dart';
import '../widgets/hero_header.dart';
import '../widgets/interventions_card.dart';
import '../widgets/primary_action_button.dart';
import '../widgets/status_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 440),
          child: SingleChildScrollView(
            child: Stack(
              children: [
                const Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: HeroHeader(),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(18, 254, 18, 26),
                  child: Column(
                    children: const [
                      StatusCard(),
                      SizedBox(height: 20),
                      InterventionsCard(),
                      SizedBox(height: 20),
                      PrimaryActionButton(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: const FloatingBottomBar(),
    );
  }
}
