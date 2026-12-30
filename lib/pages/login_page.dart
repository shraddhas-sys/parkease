import 'package:flutter/material.dart';
import 'package:parkease/pages/dashboard_page.dart';
import 'package:parkease/pages/register_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  bool _obscure = true;

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  void _goToRegsiter() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const RegisterPage(),
      ),
    );
  }

  void _handleLogin() {
    final email = _emailCtrl.text.trim();
    final pass = _passCtrl.text.trim();

    if (email.isEmpty || pass.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Please enter email and password.',
            style: TextStyle(fontFamily: 'Inter'),
          ),
          backgroundColor: Color(0xFF0B2D3E),
        ),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const DashboardPage(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF071A24),
      body: Column(
        children: [
          // Top parking banner
          Expanded(
            flex: 4,
            child: Image.asset(
              'assets/images/login_parking.png',
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                color: const Color(0xFF0B2230),
                child: const Icon(
                  Icons.local_parking,
                  size: 54,
                  color: Color(0xFF38BDF8),
                ),
              ),
            ),
          ),

          // Bottom rounded login sheet
          Expanded(
            flex: 6,
            child: Container(
              width: double.infinity,
              transform: Matrix4.translationValues(0, -24, 0),
              decoration: BoxDecoration(
                color: const Color(0xFF071C27),
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(32)),
                border: Border.all(color: const Color(0xFF153445)),
              ),
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(26, 22, 26, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Brand Logo
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Transform.translate(
                        offset: const Offset(-8, 0),
                        child: Image.asset( 
                          'assets/images/logo.png',
                          height: 30,
                          fit: BoxFit.contain,
                          alignment:Alignment.centerLeft,
                          errorBuilder: (_, __, ___,) => const Icon(
                            Icons.local_parking,
                            size: 28,
                            color: Color(0xFF38BDF8),
                        ),
                        ),
                        ),
                      ],
                    ),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        const Text(
                          'Log in',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        GestureDetector(
                          onTap: _goToRegsiter,
                          child: const Text(
                            'Sign Up',
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF38BDF8),
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 24),

                    // Email and password pill field
                    _pillField(
                      _emailCtrl,
                      'e-mail address',
                      Icons.person_outline,
                      TextInputType.emailAddress,
                    ),
                    const SizedBox(height: 16),
                    _pillField(
                      _passCtrl,
                      'password',
                      _obscure ? Icons.more_horiz : Icons.visibility_outlined,
                      TextInputType.visiblePassword,
                      obscure: _obscure,
                      onIconTap: () => setState(() => _obscure = !_obscure),
                    ),
                    const SizedBox(height: 14),

                    // Forgot password link
                    Align(
                      alignment: Alignment.centerRight,
                      child: GestureDetector(
                        onTap: () {},
                        child: const Text(
                          'Forgot Password ? ',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF38BDF8),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 26),

                    // Primary CTA button
                    SizedBox(
                      width: double.infinity,
                      height: 54,
                      child: ElevatedButton(
                        onPressed: _handleLogin,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF38BDF8),
                          foregroundColor: const Color(0xFF071A24),
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(28),
                          ),
                        ),
                        child: const Text(
                          'Log In',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _pillField(
    TextEditingController ctrl,
    String hint,
    IconData icon,
    TextInputType type, {
    bool obscure = false,
    VoidCallback? onIconTap,
  }) {
    return TextField(
      controller: ctrl,
      obscureText: obscure,
      keyboardType: type,
      style: const TextStyle(
        fontFamily: 'Inter',
        color: Colors.white,
        fontSize: 14.5,
      ),
      decoration: InputDecoration(
        filled: true,
        fillColor: const Color(0xFF1F2F37),
        hintText: hint,
        hintStyle: const TextStyle(
          fontFamily: 'Inter',
          color: Colors.white54,
          fontSize: 14,
        ),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 22, vertical: 17),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(28),
          borderSide: const BorderSide(color: Color(0xFF3A4D56)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(28),
          borderSide: const BorderSide(color: Color(0xFF38BDF8), width: 1.5),
        ),
        suffixIcon: Padding(
          padding: const EdgeInsets.only(right: 16),
          child: GestureDetector(
            onTap: onIconTap,
            child: Icon(icon, color: Colors.white54, size: 20),
          ),
        ),
      ),
    );
  }
}
