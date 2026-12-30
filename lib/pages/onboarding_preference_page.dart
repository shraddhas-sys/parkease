import 'package:flutter/material.dart';
import 'package:parkease/pages/onboarding_goal_page.dart';

class OnboardingPreferencePage extends StatefulWidget {
  const new({super.key});

  @override
  State<OnboardingPreferencePage> createState() => _OnboardingPreferencePageState();
}

class _OnboardingPreferencePageState extends State<OnboardingPreferencePage> {
  // tracks which option card is currently selected
  int _selectedIndex = 0;

  // list of car parking preference options 
  final List<String> _parkingOptions = const [
    'Standard compact bays\nfor daily city driving',
    'Spacious wide slots\nwith extra clearance',
    'Dedicated car bays with fast\ncharging ports',

  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // background color
      backgroundColor: const Color(0xFF071A24) ,

      // safe area
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 16,24,20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // compact top parking banner image
              SizedBox(
                width: double.infinity,
                height: 155,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    'assets/images/onboarding2.png',
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              // Spacing betweeen top image 
              const SizedBox(height: 22),

              const Text(
                'Parking Prefernces',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF38BDF8),
                ),
              ),

              const SizedBox(height: 6),

              // Main heading asking for the user parking prefernce

              const Text(
                'What do you\nmost park often?',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  height: 1.2,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 22),

              // Three selecatble radio cards
              for (int i = 0; i < _parkingOptions.length; i++) ... [
                _buildPreferenceCard(
                  label: _parkingOptions[i],
                  isSelected: _selectedIndex == i,
                  onTap: () {
                    setState(() {
                      _selectedIndex = i;
                    });
                  },

                ),

                if (i < _parkingOptions.length - 1) const SizedBox(height: 14),

                
              ],

              const Spacer(),

              // Full width pill continue button

              SizedBox(
                width: double.infinity,
                height: 54,
                child: ElevatedButton(
                  onPressed: () {
                    // navigate to the third onboarding
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const OnboardingGoalPage(),
                      ),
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

                  child: const Text(
                    'Next',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }

  // builds a single selectable card with a custom rado circle
  Widget _buildPreferenceCard({
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
   return GestureDetector(
    onTap: onTap,
    child: Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical:18),
      decoration: BoxDecoration(
        // highlights the selected
        color:isSelected ? const Color(0xFF0E2E3E): const Color(0xFF0B2230),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: isSelected ? const Color(0xFF38BDF8): const Color(0xFF17384A),
          width: isSelected ? 1.5 : 1,
        ),
      ),

      child: Row(
        children: [
          // outer radio circle
          Container(
            width:22,
            height: 22,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isSelected ? const Color(0xFF38BDF8): Colors.white70,
              border: Border.all(
                color: isSelected ? const  Color(0xFF38BDF8) : Colors.white70,
                width: 2,
              ),

            ),

           // inner sky blue  dot  when card is selected
           child: isSelected
           ? Center(
            child: Container(
              width:11,
              height:11,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFF38BDF8),
              ),
           ),

           )
           : null,

      ),

      const SizedBox(width:18),

      // Option description text
      Expanded(
        child: Text(
          label,
          style: const TextStyle(
            fontFamily: 'Inter',
            fontSize: 14,
            fontWeight: FontWeight.w500,
            height: 1.35,
            color: Colors.white,
          ),
        ),
      ),
      ],
    ),
   ),
   );
  }
}
