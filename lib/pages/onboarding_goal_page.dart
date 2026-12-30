import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:parkease/pages/login_page.dart';

class OnboardingGoalPage extends StatefulWidget {
  const new({super.key});

  @override
  State<OnboardingGoalPage> createState() => _OnboardingGoalPageState();
}

class _OnboardingGoalPageState extends State<OnboardingGoalPage> {
  int _selectedIndex = 0;

  // each item holds title and asset

  final List<(String, String)> _goals = const [
    ('Find Spot Instant Now', 'assets/images/onboarding1.png'),
    ('Reserve Parking in Advance', 'assets/images/goal2.png'),
    ('Daily Office Commute Pass', 'assets/images/goal3.png'),

  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF071A24),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 14, 24, 20),
          child: Column(
            children: [
              // Top banner image
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  'assets/images/onboarding3.png',
                  height: 220,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(height: 18),

              // Step indicator

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _step('1', 'Preference', active: false),
                  const SizedBox(width: 48),
                  _step('2', 'Goal', active: true),
                ],
              ),

              const SizedBox(height: 16),

              // Question heading
              const Text(
                'What brings you here?',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 16),

              // Goal selection cards

              for (int i = 0; i < _goals.length; i++) ...[
                Widget_goalCard(
                  title: _goals[i].$1,
                  imagePath:_goals[i].$2,
                  selected: _selectedIndex == i,
                  onTap: () => setState(() => _selectedIndex = i),
                ),

                if (i < _goals.length - 1) const SizedBox(height: 12),
              ],

              const Spacer(),

              // Bottom CTA button

              SizedBox(
                width: double.infinity,
                height: 54,
                child: ElevatedButton(
                  onPressed: () {
                    // naviagte to login screen
                    Navigator.pushReplacement(
                      context, 
                      MaterialPageRoute(builder: (context) => const LoginPage()),
                    );
                  },

                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF102A38),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(28),

                    ),
                  ),

                  child: const Text (
                    'Get Started',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _step(String num, String label, {required bool active}) {
    final accent = active ? const Color(0xFF38BDF8): Colors.white70;
    return Column(
      children: [
        CircleAvatar(
          radius: 14,
          backgroundColor: active ? const Color(0xFF38BDF8): const Color(0xFF102A38),
          child: Text(
            num,
          style: TextStyle(
            fontFamily: 'Inter',
            fontSize: 12.5,
            fontWeight: FontWeight.bold,
            color: active ? const Color(0xFF071A24) : Colors.white70,
          ),
          ),
          ),

          const SizedBox(height: 6),
          Text(
            label,
            style: TextStyle(
              fontFamily: 'Inter',
              fontSize: 12,
              color: accent,
            ),
          ),
      ],
    );
  }

  Widget_goalCard({
    required String title,
    required String imagePath,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical:12),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFF0E2E3E): const Color(0XFF0B2230),
          borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: selected ? const Color(0xFF38BDF8) : const Color(0xFF17384A),
              width: selected ? 1.5 : 1,
            ),
          ),

          child : Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  imagePath,
                  width: 44,
                  height: 44,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    width: 44,
                    height: 44,
                    color: const Color(0xFF132F3F),
                    child: const Icon(Icons.local_parking, color: Color(0xFF38BDF8), size: 22),
                  ),
                ),
              ),

              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 14.5,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,

                  ),
                ),
              ),

              Icon(
                selected ? Icons.radio_button_checked: Icons.radio_button_unchecked,
                color: selected ? const Color(0xFF38BDF8): Colors.white54,
                size: 22,
              ),
            ],
          ),
        ),
      );
  }
}
