import 'package:flutter/material.dart';

import '../models/scheduled_task.dart';
import '../state/pool_app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/hero_header.dart';
import '../widgets/interventions_card.dart';
import '../widgets/primary_action_button.dart';
import '../widgets/status_card.dart';

class HomeScreen extends StatefulWidget {
  final Function(int)? onNavigate;
  final Function(ScheduledTask)? onOpenScheduledTask;

  const HomeScreen({
    super.key,
    this.onNavigate,
    this.onOpenScheduledTask,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late PoolAppState _state;

  @override
  void initState() {
    super.initState();
    _state = PoolAppState();
    _state.addListener(_refresh);
  }

  void _refresh() {
    setState(() {});
  }

  void _handleTaskTap(ScheduledTask task) {
    widget.onOpenScheduledTask?.call(task);
  }

  @override
  void dispose() {
    _state.removeListener(_refresh);
    super.dispose();
  }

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
                    children: [
                      StatusCard(
                        ph: _state.currentPh,
                        chlorine: _state.currentChlorine,
                        salt: _state.currentSalt,
                        lastUpdateTime: _state.lastUpdateTime,
                      ),
                      const SizedBox(height: 20),
                      InterventionsCard(
                        onTaskTap: _handleTaskTap,
                      ),
                      const SizedBox(height: 20),
                      const PrimaryActionButton(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
