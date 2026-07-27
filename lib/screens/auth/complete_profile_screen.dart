import 'package:flutter/material.dart';
import '../../state/auth_state.dart';
import '../../theme/app_theme.dart';
import '../../widgets/auth/auth_text_field.dart';
import '../../widgets/auth/auth_primary_button.dart';

class CompleteProfileScreen extends StatefulWidget {
  const CompleteProfileScreen({super.key});

  @override
  State<CompleteProfileScreen> createState() => _CompleteProfileScreenState();
}

class _CompleteProfileScreenState extends State<CompleteProfileScreen> {
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  String? _firstNameError;
  String? _globalError;

  final _authState = AuthState();
  bool get _isBusy => _authState.isBusy;

  @override
  void initState() {
    super.initState();
    _authState.addListener(_onChanged);
  }

  @override
  void dispose() {
    _authState.removeListener(_onChanged);
    _firstNameController.dispose();
    _lastNameController.dispose();
    super.dispose();
  }

  void _onChanged() {
    if (mounted) setState(() {});
  }

  Future<void> _save() async {
    setState(() {
      _firstNameError = null;
      _globalError = null;
    });
    if (_firstNameController.text.trim().isEmpty) {
      setState(() => _firstNameError = 'Il nome è obbligatorio.');
      return;
    }

    final error = await _authState.completeProfile(
      _firstNameController.text.trim(),
      _lastNameController.text.trim().isEmpty
          ? null
          : _lastNameController.text.trim(),
    );
    if (error != null && mounted) {
      setState(() => _globalError = error);
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = _authState.currentUser;
    return Scaffold(
      backgroundColor: AppColors.background,
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 440),
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 32, 20, 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Avatar
                  Center(
                    child: Container(
                      width: 72,
                      height: 72,
                      decoration: BoxDecoration(
                        color: AppColors.softBlue,
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.border, width: 0.5),
                      ),
                      child: const Icon(
                        Icons.person_outline_rounded,
                        color: AppColors.blue,
                        size: 34,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  const Text(
                    'Completa il profilo',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: AppColors.navy,
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Aggiungi le informazioni necessarie per continuare.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: AppColors.secondary,
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 32),

                  // Card
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.border, width: 0.5),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.navy.withValues(alpha: 0.05),
                          blurRadius: 16,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        AuthTextField(
                          label: 'Nome *',
                          hint: 'Il tuo nome',
                          prefixIcon: Icons.person_outline_rounded,
                          controller: _firstNameController,
                          autofocus: true,
                          textInputAction: TextInputAction.next,
                          errorText: _firstNameError,
                        ),
                        const SizedBox(height: 16),

                        AuthTextField(
                          label: 'Cognome',
                          hint: 'Facoltativo',
                          prefixIcon: Icons.person_outline_rounded,
                          controller: _lastNameController,
                          textInputAction: TextInputAction.done,
                          onSubmitted: (_) => _save(),
                        ),
                        const SizedBox(height: 16),

                        // Email (read-only)
                        if (user != null) ...[
                          AuthTextField(
                            label: 'Email',
                            controller: TextEditingController(text: user.email),
                            prefixIcon: Icons.mail_outline_rounded,
                            readOnly: true,
                          ),
                          const SizedBox(height: 16),

                          // Role card
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 12,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.softBlue,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: AppColors.border,
                                width: 0.5,
                              ),
                            ),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.shield_outlined,
                                  color: AppColors.blue,
                                  size: 18,
                                ),
                                const SizedBox(width: 10),
                                Text(
                                  'Ruolo: ${user.roleLabel}',
                                  style: const TextStyle(
                                    color: AppColors.navy,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],

                        if (_globalError != null) ...[
                          const SizedBox(height: 12),
                          Text(
                            _globalError!,
                            style: TextStyle(
                              color: Colors.red.shade600,
                              fontSize: 13,
                            ),
                          ),
                        ],

                        const SizedBox(height: 24),

                        AuthPrimaryButton(
                          label: 'Continua',
                          onPressed: _isBusy ? null : _save,
                          isLoading: _isBusy,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
