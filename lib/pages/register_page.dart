import 'dart:math';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class RegisterPage extends StatefulWidget {
  const new({super.key});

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
  void dispose(){
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF061824),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top right Parkease brand logo
              Align(
                alignment: Alignment.centerRight,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset(
                      'assets/images/logo.png',
                      width: 150,
                      fit: BoxFit.contain,
                      errorBuilder: (_, __, ___) => const Icon(
                        Icons.local_parking,
                        color: Color(0xFF38BDF8),
                        size:50,
                      ),
                      
                    ),

                    const SizedBox(width: 6),
                    // const Text(
                    //   'Park',
                    //   style: TextStyle(
                    //     fontSize: 18,
                    //     fontWeight: FontWeight.w700,
                    //     color: Colors.white,
                    //   ),
                    // ),
                  
                    // const Text(
                    //   'Ease',
                    //   style: TextStyle(
                    //     fontSize: 18,
                    //     fontWeight: FontWeight.w700,
                    //     color: Color(0xFFFFFFFF),
                    //   ),
                    // ),
                  ],
                ),
              ),

              const SizedBox(height: 18),

              // Header Section
              const Text(
                'GET STARTED',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.1,
                  color: Color(0xFF38BDF8),
                ),
              ),

              const SizedBox(height: 6),
              const Text(
                'Create an account',
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFFFFFFF),
                  height: 1.15,
                ),
              ),

              const SizedBox(height: 8),
              const Text(
                '"Join thousands of drivers parking smarter everyday."',
                style: TextStyle(
                  fontSize: 13.5,
                  color: Color(0xFF94A3B8),
                ),
              ),
              const SizedBox(height: 22),

              // Rounded form container
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
                decoration: BoxDecoration(
                  color: const Color(0xCC0B2D3E),
                  borderRadius: BorderRadius.circular(28),
                  border: Border.all(color: const Color(0xFF27546A)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _fieldLabel('Full name'),
                    const SizedBox(height: 8),
                    _pillField(
                      ctrl: _nameCtrl,
                      hint: 'Enter your name',
                      icon: Icons.person_outline,
                      keyboardType: TextInputType.name,
                    ),
                    const SizedBox(height: 16),

                    _fieldLabel('Email Address'),
                    const SizedBox(height: 8),
                    _pillField(
                      ctrl: _emailCtrl,
                      hint: 'you@example.com',
                      icon: Icons.person_outline,
                      keyboardType: TextInputType.emailAddress,
                    ),
                    const SizedBox(height: 16),

                  _fieldLabel('Phone Number'),
                  const SizedBox(height: 8),
                  _pillField(
                    ctrl: _phoneCtrl,
                    hint: '+98XXXXXXXX',
                    icon: Icons.more_horiz,
                    keyboardType: TextInputType.phone,
                    obscure: _obscurePhone,
                    onIconTap: () =>
                        setState(()  => _obscurePhone = !_obscurePhone),
                          
                        ),
                  
                  const SizedBox(height: 16),

                  _fieldLabel('Password'),
                  const SizedBox(height: 8),
                  _pillField(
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
                         activeColor: const Color(0xFF38BDF8),
                         checkColor: const Color(0xFF061824),
                         side: const BorderSide(
                          color: Color(0xFF4FC3F7),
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
                          text: const TextSpan(
                            style: TextStyle(
                              fontSize: 12.5,
                              color: Color(0xFF94A3B8),
                            ),
                            children: [
                              TextSpan(text: 'I agree to the '),
                              TextSpan(
                                text: 'Terms of Service',
                                style: TextStyle(
                                  color: Color(0xFF38BDF8),
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              TextSpan(text: '& '),
                              TextSpan(
                                text: 'Privacy Policy',
                                style: TextStyle(
                                  color: Color(0xFF38BDF8),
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
                           _passCtrl.text.trim().isEmpty ) {
                           return;
                      }
                      Navigator.pop(context);
                      },
                  
                      
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF38BDF8),
                        foregroundColor: const Color(0xFF061824),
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
                      text: const TextSpan(
                        style: TextStyle(
                          fontSize: 13,
                          color: Color(0xFF94A3B8),
                        ),
                        children: [
                          TextSpan(text: 'Already have an account ? '),
                          TextSpan(
                            text: 'Log in',
                            style: TextStyle(
                              color: Color(0xFF38BDF8),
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

  Widget _fieldLabel(String label) {
    return const Text(
      '',
      style: TextStyle(
        fontSize: 13.5,
        fontWeight: FontWeight.w600,
        color: Color(0xFFFFFFFF),
      ),
    );
  }

  Widget _pillField({
    required TextEditingController ctrl,
    required String hint,
    required IconData icon,
    required TextInputType keyboardType,
    bool obscure = false,
    VoidCallback? onIconTap,
  }) {
    return TextField(
      controller: ctrl,
      obscureText: obscure,
      keyboardType: keyboardType,
      style: const TextStyle(color: Color(0xFFFFFFFF), fontSize: 14.5),
      decoration: InputDecoration(
        filled: true,
        fillColor: const Color(0xFF06202E),
        hintText: hint,
        hintStyle: const TextStyle(color: Color(0xFF7F9AA8),fontSize: 14),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 16,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(28),
          borderSide: const BorderSide(
            color: Color(0xFF38BDF8),
            width: 1.5,
          ),
        ),

        suffixIcon: Padding(
        padding: const EdgeInsets.only(right: 16),
        child: GestureDetector(
          onTap: onIconTap,
          child: Icon(icon, color: const Color(0xFF38BDF8), size: 20),
        ),
        ),
      ),
      
    );
  }
}
                     

               