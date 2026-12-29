import 'package:flutter/material.dart';
import 'package:parkease/pages/splashscreen_page.dart';
import 'package:parkease/theme/theme_data.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: getApplicationTheme(),
      home: const SplashscreenPage(),
    );
  }
}
