import 'package:flutter/material.dart';
import '../../state/auth_state.dart';
import '../../theme/app_theme.dart';
import '../../widgets/auth/auth_text_field.dart';
import '../../widgets/auth/auth_primary_button.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late final TextEditingController _firstNameController;
  late final TextEditingController _lastNameController;
  String? _firstNameError;
  String? _globalError;

  final _authState = AuthState();
  bool get _isBusy => _authState.isBusy;

  @override
  void initState() {
    super.initState();
    final user = _authState.currentUser;
    _firstNameController = TextEditingController(text: user?.firstName ?? '');
    _lastNameController = TextEditingController(text: user?.lastName ?? '');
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

    final error = await _authState.updateProfile(
      _firstNameController.text.trim(),
      _lastNameController.text.trim().isEmpty
          ? null
          : _lastNameController.text.trim(),
    );

    if (error != null) {
      setState(() => _globalError = error);
    } else if (mounted) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = _authState.currentUser;
    return Scaffold(
      backgroundColor: AppColors.background,
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 12, 18, 0),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.border, width: 0.5),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.navy.withValues(alpha: 0.03),
                            blurRadius: 6,
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.arrow_back_rounded,
                        color: AppColors.navy,
                        size: 20,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Text(
                    'Modifica profilo',
                    style: TextStyle(
                      color: AppColors.navy,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 440),
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const SizedBox(height: 8),

                        // Editable fields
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
                        const SizedBox(height: 24),

                        // Read-only info
                        if (user != null) ...[
                          _ReadOnlyField(
                            label: 'Email',
                            value: user.email,
                            icon: Icons.mail_outline_rounded,
                          ),
                          const SizedBox(height: 12),
                          _ReadOnlyField(
                            label: 'Ruolo',
                            value: user.roleLabel,
                            icon: Icons.shield_outlined,
                          ),
                          const SizedBox(height: 12),
                          _ReadOnlyField(
                            label: 'Stato',
                            value: user.statusLabel,
                            icon: Icons.info_outline_rounded,
                          ),
                          const SizedBox(height: 24),
                        ],

                        if (_globalError != null) ...[
                          Text(
                            _globalError!,
                            style: TextStyle(
                              color: Colors.red.shade600,
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(height: 12),
                        ],

                        AuthPrimaryButton(
                          label: 'Salva modifiche',
                          onPressed: _isBusy ? null : _save,
                          isLoading: _isBusy,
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
}

class _ReadOnlyField extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;

  const _ReadOnlyField({
    required this.label,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.softBlue,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border, width: 0.5),
      ),
      child: Row(
        children: [
          Icon(icon, color: AppColors.secondary, size: 18),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  color: AppColors.secondary,
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                value,
                style: const TextStyle(
                  color: AppColors.navy,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
