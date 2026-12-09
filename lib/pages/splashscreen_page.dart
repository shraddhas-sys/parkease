import 'dart:async';

import 'package:flutter/material.dart';
import 'package:parkease/pages/onboarding_welcome_page.dart';
// using stateful ui 
class SplashscreenPage extends StatefulWidget {
  const new({super.key});

  @override
  State<SplashscreenPage> createState() => _SplashScreenPageState();
}

class _SplashScreenPageState extends State<SplashscreenPage>{
  @override
  void initState(){
    super.initState();


    // wait 3 sec and move to first onboarding screen navigation
    Timer(const Duration(seconds:3), () {
      if(!mounted) return;
      Navigator.pushReplacement(
        context, 
        MaterialPageRoute(
          builder: (context) => const OnboardingWelcomePage(),
        ),
      );
       });
  }
  Widget build(BuildContext context) {
    // variable declare
  // final _gap = SizedBox(height:16);
    return Scaffold(
      // container to give full widgth and height
      body: Container(
        width: double.infinity,
        height: double.infinity,

        // decoartion susing radialgradient to make it glow 
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment(0, -0.05),
            radius: 0.75,
            colors: [
              Color(0xFF0E3E52), // Cyan-navy glow
              Color(0xFF062536), // dark navy color
              Color(0xFF041722), // outer dark navy blue
            ],

            // stops to make whichcolor to release how much
            stops: [0.0,0.65,1.0]
            ),
        ),
        
        // safe area so that content doesnot get overlap or hide
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),

            // inside column vertical alignment and children
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
                children: [
              // logo image load
              Image.asset(
                'assets/images/logo.png',
                width: 220,
              ),


              const SizedBox(height: 12) ,// logo tagline gap
              // Tagline text
              const Text(
                'Park smarter, not harder',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 15,
                  color: Colors.white70,
                ),
              ),
            ],
          ),
        ),
      ),
      ),
    );
  }
}


          
          

        

      


       