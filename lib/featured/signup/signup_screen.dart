import 'package:flutter/material.dart';

import 'package:terrun/core/theme/color.dart';
import 'package:terrun/core/theme/image_string.dart';
import 'package:terrun/featured/login/login_screen.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  final _nameFocus = FocusNode();
  final _emailFocus = FocusNode();
  final _passwordFocus = FocusNode();

  final _scrollController = ScrollController();

  final _nameKey = GlobalKey();
  final _emailKey = GlobalKey();
  final _passwordKey = GlobalKey();

  DateTime? _birthDate;
  bool _obscurePassword = true;
  bool _isLoading = false;

  static const Color bg = Color(0xFF080D10);
  static const Color fieldBg = Color(0xFF191E22);
  static const Color fieldBorder = Color(0xFF2A3034);
  static const Color muted = Color(0xFF969DA3);

  @override
  void initState() {
    super.initState();

    _nameFocus.addListener(() {
      if (_nameFocus.hasFocus) {
        _scrollToField(_nameKey);
      }
    });

    _emailFocus.addListener(() {
      if (_emailFocus.hasFocus) {
        _scrollToField(_emailKey);
      }
    });

    _passwordFocus.addListener(() {
      if (_passwordFocus.hasFocus) {
        _scrollToField(_passwordKey);
      }
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();

    _nameFocus.dispose();
    _emailFocus.dispose();
    _passwordFocus.dispose();

    _scrollController.dispose();

    super.dispose();
  }

  // Scroll only when the keyboard covers a field.
  void _scrollToField(GlobalKey key) {
    Future.delayed(const Duration(milliseconds: 300), () {
      if (!mounted) return;

      final fieldContext = key.currentContext;
      if (fieldContext == null) return;

      Scrollable.ensureVisible(
        fieldContext,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOutCubic,
        alignmentPolicy: ScrollPositionAlignmentPolicy.keepVisibleAtEnd,
      );
    });
  }

  // Date of birth picker
  Future<void> _selectBirthDate() async {
    FocusScope.of(context).unfocus();

    final today = DateTime.now();

    final selected = await showDatePicker(
      context: context,
      initialDate: _birthDate ?? DateTime(today.year - 18),
      firstDate: DateTime(1900),
      lastDate: today,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.dark(
              primary: Colours.primary,
              onPrimary: Colors.black,
              surface: fieldBg,
              onSurface: Colors.white,
            ),
            dialogTheme: const DialogThemeData(backgroundColor: fieldBg),
          ),
          child: child!,
        );
      },
    );

    if (!mounted) return;

    if (selected != null) {
      setState(() {
        _birthDate = selected;
      });
    }
  }

  String _formatDate(DateTime date) {
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');

    return '$day/$month/${date.year}';
  }

  // CREATE ACCOUNT -> LOGIN SCREEN
  void _createAccount() {
    if (_isLoading) return;

    final isValid = _formKey.currentState!.validate();

    if (_birthDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select your birthdate')),
      );
    }

    if (!isValid || _birthDate == null) return;

    FocusScope.of(context).unfocus();

    // TODO: Create account using Firebase or your backend.
    // For UI testing, navigate to login after validation.
    // In production, navigate only after registration succeeds.

    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (route) => false,
    );
  }

  // Already have an account? Sign In
  void _goToLogin() {
    FocusScope.of(context).unfocus();

    Navigator.of(
      context,
    ).pushReplacement(MaterialPageRoute(builder: (_) => const LoginScreen()));
  }

  InputDecoration _decoration({
    required String hint,
    required IconData icon,
    Widget? suffix,
  }) {
    OutlineInputBorder border(Color color) {
      return OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: color),
      );
    }

    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: muted, fontSize: 13),
      prefixIcon: Icon(icon, color: muted, size: 20),
      suffixIcon: suffix,
      filled: true,
      fillColor: fieldBg,
      isDense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 17),
      enabledBorder: border(fieldBorder),
      focusedBorder: border(Colours.primary),
      errorBorder: border(Colors.redAccent),
      focusedErrorBorder: border(Colors.redAccent),
      border: border(fieldBorder),
    );
  }

  Widget _fieldLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bg,
      resizeToAvoidBottomInset: true,
      body: Stack(
        children: [
          // Background green glow
          Positioned(
            top: -130,
            left: 0,
            right: 0,
            child: IgnorePointer(
              child: Container(
                height: 360,
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    radius: 0.85,
                    colors: [
                      Colours.primary.withValues(alpha: 0.09),
                      bg.withValues(alpha: 0),
                    ],
                  ),
                ),
              ),
            ),
          ),

          SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final screenHeight = MediaQuery.sizeOf(context).height;

                final compact = screenHeight < 760;
                final veryCompact = screenHeight < 650;

                final logoSize = veryCompact
                    ? 55.0
                    : compact
                    ? 75.0
                    : 100.0;

                final gap = veryCompact ? 10.0 : 15.0;

                return SingleChildScrollView(
                  controller: _scrollController,
                  physics: const ClampingScrollPhysics(),
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  padding: const EdgeInsets.symmetric(horizontal: 22),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        SizedBox(height: veryCompact ? 4 : 20),

                        // TERRUN logo
                        Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colours.primary.withValues(
                                        alpha: 0.17,
                                      ),
                                      blurRadius: 55,
                                      spreadRadius: 28,
                                    ),
                                  ],
                                ),
                                child: Image.asset(
                                  Images.logo,
                                  width: logoSize,
                                  height: logoSize,
                                  fit: BoxFit.contain,
                                ),
                              ),

                              const SizedBox(height: 6),

                              Text(
                                'TERRUN',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: veryCompact ? 19 : 24,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: 3,
                                ),
                              ),
                            ],
                          ),
                        ),

                        SizedBox(height: veryCompact ? 16 : 30),

                        Text(
                          'Create your account',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: veryCompact ? 22 : 25,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.7,
                          ),
                        ),

                        const SizedBox(height: 6),

                        const Text(
                          'Your journey starts here. Own your territory.',
                          style: TextStyle(color: muted, fontSize: 12),
                        ),

                        SizedBox(height: veryCompact ? 18 : 26),

                        Form(
                          key: _formKey,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              // Full Name
                              _fieldLabel('Full Name'),

                              TextFormField(
                                key: _nameKey,
                                controller: _nameController,
                                focusNode: _nameFocus,
                                textCapitalization: TextCapitalization.words,
                                textInputAction: TextInputAction.next,
                                scrollPadding: const EdgeInsets.only(
                                  bottom: 100,
                                ),
                                autofillHints: const [AutofillHints.name],
                                onFieldSubmitted: (_) {
                                  _emailFocus.requestFocus();
                                },
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                ),
                                decoration: _decoration(
                                  hint: 'Enter your full name',
                                  icon: Icons.person_outline_rounded,
                                ),
                                validator: (value) {
                                  if (value == null || value.trim().isEmpty) {
                                    return 'Please enter your name';
                                  }

                                  if (value.trim().length < 2) {
                                    return 'Enter a valid name';
                                  }

                                  return null;
                                },
                              ),

                              SizedBox(height: gap),

                              // Email Address
                              _fieldLabel('Email Address'),

                              TextFormField(
                                key: _emailKey,
                                controller: _emailController,
                                focusNode: _emailFocus,
                                keyboardType: TextInputType.emailAddress,
                                textInputAction: TextInputAction.next,
                                scrollPadding: const EdgeInsets.only(
                                  bottom: 100,
                                ),
                                autofillHints: const [AutofillHints.email],
                                onFieldSubmitted: (_) {
                                  _emailFocus.unfocus();
                                  _selectBirthDate();
                                },
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                ),
                                decoration: _decoration(
                                  hint: 'athlete@terrun.app',
                                  icon: Icons.mail_outline_rounded,
                                ),
                                validator: (value) {
                                  if (value == null || value.trim().isEmpty) {
                                    return 'Please enter your email';
                                  }

                                  final emailRegex = RegExp(
                                    r'^[^@\s]+@[^@\s]+\.[^@\s]+$',
                                  );

                                  if (!emailRegex.hasMatch(value.trim())) {
                                    return 'Enter a valid email address';
                                  }

                                  return null;
                                },
                              ),

                              SizedBox(height: gap),

                              // Date of Birth
                              _fieldLabel('Date of Birth'),

                              InkWell(
                                onTap: _selectBirthDate,
                                borderRadius: BorderRadius.circular(12),
                                child: Container(
                                  height: 53,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 14,
                                  ),
                                  decoration: BoxDecoration(
                                    color: fieldBg,
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(color: fieldBorder),
                                  ),
                                  child: Row(
                                    children: [
                                      const Icon(
                                        Icons.calendar_month_outlined,
                                        color: muted,
                                        size: 20,
                                      ),

                                      const SizedBox(width: 12),

                                      Expanded(
                                        child: Text(
                                          _birthDate == null
                                              ? 'DD / MM / YYYY'
                                              : _formatDate(_birthDate!),
                                          style: TextStyle(
                                            color: _birthDate == null
                                                ? muted
                                                : Colors.white,
                                            fontSize: 14,
                                          ),
                                        ),
                                      ),

                                      const Icon(
                                        Icons.keyboard_arrow_down_rounded,
                                        color: muted,
                                      ),
                                    ],
                                  ),
                                ),
                              ),

                              SizedBox(height: gap),

                              // Password
                              _fieldLabel('Password'),

                              TextFormField(
                                key: _passwordKey,
                                controller: _passwordController,
                                focusNode: _passwordFocus,
                                obscureText: _obscurePassword,
                                textInputAction: TextInputAction.done,
                                scrollPadding: const EdgeInsets.only(
                                  bottom: 100,
                                ),
                                autofillHints: const [
                                  AutofillHints.newPassword,
                                ],
                                onFieldSubmitted: (_) {
                                  _createAccount();
                                },
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                ),
                                decoration: _decoration(
                                  hint: 'Create a password',
                                  icon: Icons.lock_outline_rounded,
                                  suffix: IconButton(
                                    onPressed: () {
                                      setState(() {
                                        _obscurePassword = !_obscurePassword;
                                      });
                                    },
                                    icon: Icon(
                                      _obscurePassword
                                          ? Icons.visibility_outlined
                                          : Icons.visibility_off_outlined,
                                      color: muted,
                                      size: 20,
                                    ),
                                  ),
                                ),
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Please enter a password';
                                  }

                                  if (value.length < 8) {
                                    return 'Use at least 8 characters';
                                  }

                                  return null;
                                },
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 10),

                        const Text(
                          'Use at least 8 characters for your password.',
                          style: TextStyle(color: muted, fontSize: 11),
                        ),

                        SizedBox(height: veryCompact ? 15 : 25),

                        // CREATE ACCOUNT BUTTON
                        SizedBox(
                          height: 52,
                          child: ElevatedButton(
                            onPressed: _isLoading ? null : _createAccount,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colours.primary,
                              foregroundColor: Colors.black,
                              elevation: 8,
                              shadowColor: Colours.primary.withValues(
                                alpha: 0.3,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: _isLoading
                                ? const SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: Colors.black,
                                    ),
                                  )
                                : const Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        'CREATE ACCOUNT',
                                        style: TextStyle(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w800,
                                          letterSpacing: 0.5,
                                        ),
                                      ),
                                      SizedBox(width: 10),
                                      Icon(
                                        Icons.arrow_forward_rounded,
                                        size: 19,
                                      ),
                                    ],
                                  ),
                          ),
                        ),

                        const SizedBox(height: 35),

                        // Sign In navigation
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text(
                              'Already have an account?',
                              style: TextStyle(color: muted, fontSize: 12),
                            ),

                            const SizedBox(width: 5),

                            GestureDetector(
                              onTap: _goToLogin,
                              child: Text(
                                'Sign In',
                                style: TextStyle(
                                  color: Colours.primary,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 25),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
