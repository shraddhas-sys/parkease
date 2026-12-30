import 'package:flutter/material.dart';
import 'package:parkease/pages/onboarding_preference_page.dart';

// it is static so stateless widget
class OnboardingWelcomePage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF071A24),
      // safe area so that ui doesnot overlap
      body: SafeArea(
        child: Padding(
          // outer spacing all screen 
          padding: const EdgeInsets.fromLTRB(24, 14, 24, 16),
          child: Column(
            children: [

              // larger vertical parking illustration
                Expanded(
                  // image size
                flex: 10,
                child: SizedBox(
                  width: double.infinity,
                  // clip react to make image into smooth rounded corners
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      'assets/images/onboarding1.png',
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                ),

                // vertical spacimng betweeen heading and subtitle
              

                const SizedBox(height: 32),

                // Main welcome heading

                const Text(
                  'Welcome',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize:28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 18),

                // subtitle tagline
                const Align(
                  alignment: Alignment.center,
                  child: Text(
                    '"Find your next spot, park with ease.\nWhere smart tech meets daily convenience."',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 12.5,
                      height:1.5,
                      color: Colors.white70,
                    ),
                  ),
                ),
              

                const Spacer(flex:2),
                // Get Started pill button
                SizedBox(
                  width: double.infinity,
                  height: 54,
                  child: ElevatedButton(
                    onPressed: (){
                      // naviagte to second onboarding screen
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const OnboardingPreferencePage(),
                          ),
                      );

                    },

                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF102A38),
                      foregroundColor: Colors.white70,
                      elevation: 0, // removes drop shadow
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

                // bottom breathing space 
  

                const SizedBox(height: 8),
            ],
          ),
        ),
        ),
    );
  }
}
