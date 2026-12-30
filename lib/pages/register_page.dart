import 'package:flutter/material.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _passCtrl = TextEditingController();

  bool _obscurePhone = true;
  bool _obscurePass = true;
  bool _agreeTerms = true;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final baseTextStyle = DefaultTextStyle.of(context).style;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top right ParkEase brand logo
              Align(
                alignment: Alignment.centerRight,
                child: Image.asset(
                  'assets/images/logo.png',
                  width: 150,
                  fit: BoxFit.contain,
                  errorBuilder: (_, __, ___) => Icon(
                    Icons.local_parking,
                    color: colorScheme.primary,
                    size: 50,
                  ),
                ),
              ),

              const SizedBox(height: 18),

              // Header Section
              Text(
                'GET STARTED',
                style: baseTextStyle.copyWith(
                  fontFamily: 'Inter',
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.1,
                  color: colorScheme.primary,
                ),
              ),

              const SizedBox(height: 6),
              Text(
                'Create an account',
                style: baseTextStyle.copyWith(
                  fontFamily: 'Inter',
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: colorScheme.onSurface,
                  height: 1.15,
                ),
              ),

              const SizedBox(height: 8),
              Text(
                '"Join thousands of drivers parking smarter everyday."',
                style: baseTextStyle.copyWith(
                  fontFamily: 'Inter',
                  fontSize: 13.5,
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 22),

              // Rounded form container
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
                decoration: BoxDecoration(
                  color: colorScheme.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(28),
                  border: Border.all(color: colorScheme.outlineVariant),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _fieldLabel(context, 'Full name'),
                    const SizedBox(height: 8),
                    _pillField(
                      context: context,
                      ctrl: _nameCtrl,
                      hint: 'Enter your name',
                      icon: Icons.person_outline,
                      keyboardType: TextInputType.name,
                    ),
                    const SizedBox(height: 16),

                    _fieldLabel(context, 'Email Address'),
                    const SizedBox(height: 8),
                    _pillField(
                      context: context,
                      ctrl: _emailCtrl,
                      hint: 'you@example.com',
                      icon: Icons.person_outline,
                      keyboardType: TextInputType.emailAddress,
                    ),
                    const SizedBox(height: 16),

                    _fieldLabel(context, 'Phone Number'),
                    const SizedBox(height: 8),
                    _pillField(
                      context: context,
                      ctrl: _phoneCtrl,
                      hint: '+98XXXXXXXX',
                      icon: Icons.more_horiz,
                      keyboardType: TextInputType.phone,
                      obscure: _obscurePhone,
                      onIconTap: () =>
                          setState(() => _obscurePhone = !_obscurePhone),
                    ),
                    const SizedBox(height: 16),

                    _fieldLabel(context, 'Password'),
                    const SizedBox(height: 8),
                    _pillField(
                      context: context,
                      ctrl: _passCtrl,
                      hint: 'At least 8 characters',
                      icon: _obscurePass
                          ? Icons.more_horiz
                          : Icons.visibility_outlined,
                      keyboardType: TextInputType.visiblePassword,
                      obscure: _obscurePass,
                      onIconTap: () =>
                          setState(() => _obscurePass = !_obscurePass),
                    ),
                    const SizedBox(height: 18),

                    // Terms and Privacy row
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(
                          width: 22,
                          height: 22,
                          child: Checkbox(
                            value: _agreeTerms,
                            onChanged: (val) =>
                                setState(() => _agreeTerms = val ?? false),
                            activeColor: colorScheme.primary,
                            checkColor: colorScheme.onPrimary,
                            side: BorderSide(
                              color: colorScheme.primary,
                              width: 1.5,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(5),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: RichText(
                            text: TextSpan(
                              style: baseTextStyle.copyWith(
                                fontFamily: 'Inter',
                                fontSize: 12.5,
                                color: colorScheme.onSurfaceVariant,
                              ),
                              children: [
                                const TextSpan(text: 'I agree to the '),
                                TextSpan(
                                  text: 'Terms of Service',
                                  style: TextStyle(
                                    color: colorScheme.primary,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const TextSpan(text: '& '),
                                TextSpan(
                                  text: 'Privacy Policy',
                                  style: TextStyle(
                                    color: colorScheme.primary,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 22),

                    // Create Account CTA button
                    SizedBox(
                      width: double.infinity,
                      height: 54,
                      child: ElevatedButton(
                        onPressed: () {
                          if (_nameCtrl.text.trim().isEmpty ||
                              _emailCtrl.text.trim().isEmpty ||
                              _phoneCtrl.text.trim().isEmpty ||
                              _passCtrl.text.trim().isEmpty) {
                            return;
                          }
                          Navigator.pop(context);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: colorScheme.primary,
                          foregroundColor: colorScheme.onPrimary,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(28),
                          ),
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Create Account',
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(width: 8),
                            Icon(Icons.arrow_forward, size: 19),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),

                    // Already have an account? Log in
                    Center(
                      child: GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: RichText(
                          text: TextSpan(
                            style: baseTextStyle.copyWith(
                              fontFamily: 'Inter',
                              fontSize: 13,
                              color: colorScheme.onSurfaceVariant,
                            ),
                            children: [
                              const TextSpan(text: 'Already have an account ? '),
                              TextSpan(
                                text: 'Log in',
                                style: TextStyle(
                                  color: colorScheme.primary,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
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
    );
  }

  Widget _fieldLabel(BuildContext context, String label) {
    final colorScheme = Theme.of(context).colorScheme;
    return Text(
      label,
      style: TextStyle(
        fontFamily: 'Inter',
        fontSize: 13.5,
        fontWeight: FontWeight.w600,
        color: colorScheme.onSurface,
      ),
    );
  }

  Widget _pillField({
    required BuildContext context,
    required TextEditingController ctrl,
    required String hint,
    required IconData icon,
    required TextInputType keyboardType,
    bool obscure = false,
    VoidCallback? onIconTap,
  }) {
    final colorScheme = Theme.of(context).colorScheme;

    return TextField(
      controller: ctrl,
      obscureText: obscure,
      keyboardType: keyboardType,
      style: TextStyle(
        fontFamily: 'Inter',
        color: colorScheme.onSurface,
        fontSize: 14.5,
      ),
      decoration: InputDecoration(
        filled: true,
        fillColor: colorScheme.surfaceContainerLowest,
        hintText: hint,
        hintStyle: TextStyle(
          fontFamily: 'Inter',
          color: colorScheme.onSurfaceVariant,
          fontSize: 14,
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 16,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(28),
          borderSide: BorderSide(
            color: colorScheme.primary,
            width: 1.5,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(28),
          borderSide: BorderSide(
            color: colorScheme.primary,
            width: 2,
          ),
        ),
        suffixIcon: Padding(
          padding: const EdgeInsets.only(right: 16),
          child: GestureDetector(
            onTap: onIconTap,
            child: Icon(icon, color: colorScheme.primary, size: 20),
          ),
        ),
      ),
    );
  }
}
