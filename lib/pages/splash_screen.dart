
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:krishi_sahayog/pages/OnboardingPage.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? _navigationTimer;

  @override
  void initState() {
    super.initState();

    // Wait for 10 seconds before opening Onboarding Page
    _navigationTimer = Timer(const Duration(seconds: 20), () {
      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const OnboardingPage(),
        ),
      );
    });
  }

  @override
  void dispose() {
    // Cancel timer when screen is closed
    _navigationTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),

            // Display Krishi Sahayog Logo
            child: Image.asset(
              'assets/logo.png',
              width: 300,
              fit: BoxFit.contain,

              // Display error if logo cannot load
              errorBuilder: (context, error, stackTrace) {
                return const Text(
                  'Logo could not be loaded!',
                  style: TextStyle(
                    color: Colors.red,
                    fontSize: 18,
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
