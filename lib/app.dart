import 'package:flutter/material.dart';
import 'package:krishi_sahayog/pages/OnboardingPage.dart';
import 'package:krishi_sahayog/pages/loginPage.dart';
import 'package:krishi_sahayog/pages/dashboard.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/onboarding',
      routes: {
        '/onboarding': (context) => const OnboardingPage(),
        '/login': (context) => const LoginPage(),
        '/dashboard': (context) => const DashboardPage(),
      },
    );
  }
}