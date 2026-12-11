import 'package:flutter/material.dart';

class DashboardPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF061824),
      body: SafeArea(
      child: SizedBox(
        width: double.infinity,
        child: Padding(
        padding: const EdgeInsets.only(top: 16),
        child:  const Text(
          'Dashboard',
          style: TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      ),
      ),
    );
  }
}