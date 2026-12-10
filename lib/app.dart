
import 'package:flutter/material.dart';
import 'package:krishi_sahayog/pages/OnboardingPage.dart';
import 'package:krishi_sahayog/pages/dashboard.dart';
import 'package:krishi_sahayog/pages/loginPage.dart';
import 'package:krishi_sahayog/pages/sign_up.dart';
import 'package:krishi_sahayog/pages/splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/splash',
      routes: {
        '/splash': (context) => const SplashScreen(),
        '/onboarding': (context) => const OnboardingPage(),
        '/signup': (context) => const SignUpPage(),
        '/login': (context) => const LoginPage(),
        '/dashboard': (context) => const DashboardPage(),
      },
    );
  }
}
