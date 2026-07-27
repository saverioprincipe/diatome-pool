import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import '../../state/auth_state.dart';
import '../../theme/app_theme.dart';
import '../../widgets/auth/auth_text_field.dart';
import '../../widgets/auth/auth_primary_button.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  final _firstNameFocus = FocusNode();
  final _lastNameFocus = FocusNode();
  final _emailFocus = FocusNode();
  final _passwordFocus = FocusNode();
  final _confirmPasswordFocus = FocusNode();

  String? _firstNameError;
  String? _emailError;
  String? _passwordError;
  String? _confirmPasswordError;

  final _authState = AuthState();

  bool get _isBusy => _authState.isBusy;

  @override
  void initState() {
    super.initState();
    _authState.addListener(_onStateChanged);
  }

  @override
  void dispose() {
    _authState.removeListener(_onStateChanged);
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _firstNameFocus.dispose();
    _lastNameFocus.dispose();
    _emailFocus.dispose();
    _passwordFocus.dispose();
    _confirmPasswordFocus.dispose();
    super.dispose();
  }

  void _onStateChanged() {
    if (mounted) setState(() {});
  }

  bool _isValidEmail(String email) {
    return RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email.trim());
  }

  bool _validate() {
    bool ok = true;
    setState(() {
      _firstNameError = null;
      _emailError = null;
      _passwordError = null;
      _confirmPasswordError = null;

      final firstName = _firstNameController.text.trim();
      if (firstName.isEmpty) {
        _firstNameError = 'Il nome è obbligatorio.';
        ok = false;
      }

      final email = _emailController.text.trim();
      if (email.isEmpty) {
        _emailError = 'L\'indirizzo email è obbligatorio.';
        ok = false;
      } else if (!_isValidEmail(email)) {
        _emailError = 'Indirizzo email non valido.';
        ok = false;
      }

      final password = _passwordController.text;
      if (password.isEmpty) {
        _passwordError = 'La password è obbligatoria.';
        ok = false;
      } else if (password.length < 6) {
        _passwordError = 'La password deve contenere almeno 6 caratteri.';
        ok = false;
      }

      final confirmPassword = _confirmPasswordController.text;
      if (confirmPassword.isEmpty) {
        _confirmPasswordError = 'La conferma della password è obbligatoria.';
        ok = false;
      } else if (confirmPassword != password) {
        _confirmPasswordError = 'Le password non coincidono.';
        ok = false;
      }
    });
    return ok;
  }

  Future<void> _signUp() async {
    _authState.clearError();
    if (!_validate()) return;

    final error = await _authState.signUp(
      email: _emailController.text.trim(),
      password: _passwordController.text,
      firstName: _firstNameController.text.trim(),
      lastName: _lastNameController.text.trim().isEmpty
          ? null
          : _lastNameController.text.trim(),
    );

    if (mounted && error != null) {
      setState(() {
        _authState.clearError();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 440),
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Back button
                  Align(
                    alignment: Alignment.centerLeft,
                    child: GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppColors.border,
                            width: 0.5,
                          ),
                        ),
                        child: const Icon(
                          Icons.arrow_back_rounded,
                          color: AppColors.navy,
                          size: 20,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Logo
                  Center(
                    child: Image.asset(
                      'assets/brand/diatome_logo_navy.png',
                      width: 140,
                      fit: BoxFit.contain,
                      filterQuality: FilterQuality.high,
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Card
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: AppColors.border, width: 0.5),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.navy.withValues(alpha: 0.06),
                          blurRadius: 24,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const Text(
                          'Crea il tuo account',
                          style: TextStyle(
                            color: AppColors.navy,
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Richiedi l\'accesso alla piscina condivisa',
                          style: TextStyle(
                            color: AppColors.secondary,
                            fontSize: 13,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        const SizedBox(height: 24),

                        // First name
                        AuthTextField(
                          label: 'Nome',
                          hint: 'Mario',
                          prefixIcon: Icons.person_outline_rounded,
                          controller: _firstNameController,
                          focusNode: _firstNameFocus,
                          textInputAction: TextInputAction.next,
                          errorText: _firstNameError,
                          onSubmitted: (_) => FocusScope.of(
                            context,
                          ).requestFocus(_lastNameFocus),
                        ),
                        const SizedBox(height: 16),

                        // Last name
                        AuthTextField(
                          label: 'Cognome (facoltativo)',
                          hint: 'Rossi',
                          prefixIcon: Icons.person_outline_rounded,
                          controller: _lastNameController,
                          focusNode: _lastNameFocus,
                          textInputAction: TextInputAction.next,
                          onSubmitted: (_) =>
                              FocusScope.of(context).requestFocus(_emailFocus),
                        ),
                        const SizedBox(height: 16),

                        // Email
                        AuthTextField(
                          label: 'Email',
                          hint: 'nome@esempio.com',
                          prefixIcon: Icons.mail_outline_rounded,
                          controller: _emailController,
                          focusNode: _emailFocus,
                          keyboardType: TextInputType.emailAddress,
                          textInputAction: TextInputAction.next,
                          errorText: _emailError,
                          onSubmitted: (_) => FocusScope.of(
                            context,
                          ).requestFocus(_passwordFocus),
                        ),
                        const SizedBox(height: 16),

                        // Password
                        AuthTextField(
                          label: 'Password',
                          hint: '••••••••',
                          prefixIcon: Icons.lock_outline_rounded,
                          controller: _passwordController,
                          focusNode: _passwordFocus,
                          obscureText: true,
                          showToggle: true,
                          textInputAction: TextInputAction.next,
                          errorText: _passwordError,
                          onSubmitted: (_) => FocusScope.of(
                            context,
                          ).requestFocus(_confirmPasswordFocus),
                        ),
                        const SizedBox(height: 16),

                        // Confirm password
                        AuthTextField(
                          label: 'Conferma password',
                          hint: '••••••••',
                          prefixIcon: Icons.lock_outline_rounded,
                          controller: _confirmPasswordController,
                          focusNode: _confirmPasswordFocus,
                          obscureText: true,
                          showToggle: true,
                          textInputAction: TextInputAction.done,
                          errorText: _confirmPasswordError,
                          onSubmitted: (_) => _signUp(),
                        ),

                        // Global error
                        if (_authState.errorMessage != null) ...[
                          const SizedBox(height: 12),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 10,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFFF3F3),
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: const Color(0xFFFFCCCC),
                                width: 0.5,
                              ),
                            ),
                            child: Text(
                              _authState.errorMessage!,
                              style: TextStyle(
                                color: Colors.red.shade700,
                                fontSize: 13,
                              ),
                            ),
                          ),
                        ],

                        const SizedBox(height: 24),

                        AuthPrimaryButton(
                          label: 'Crea account',
                          onPressed: _isBusy ? null : _signUp,
                          isLoading: _isBusy,
                        ),
                        const SizedBox(height: 16),

                        // Sign in link
                        Center(
                          child: RichText(
                            text: TextSpan(
                              style: const TextStyle(
                                color: AppColors.secondary,
                                fontSize: 13,
                                fontWeight: FontWeight.w400,
                              ),
                              children: [
                                const TextSpan(text: 'Hai già un account? '),
                                TextSpan(
                                  text: 'Accedi',
                                  style: const TextStyle(
                                    color: AppColors.blue,
                                    fontWeight: FontWeight.w600,
                                  ),
                                  recognizer: TapGestureRecognizer()
                                    ..onTap = () {
                                      Navigator.pop(context);
                                    },
                                ),
                              ],
                            ),
                          ),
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
