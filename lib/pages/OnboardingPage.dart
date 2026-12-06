// Yo main onboarding page ho. Yesle 3 ota pages control garchha.


import 'package:flutter/material.dart';

// Login page import gareko
import 'package:krishi_sahayog/pages/login.dart';

// Reusable widgets import gareko
import 'package:krishi_sahayog/widgets/onboarding_slide.dart';
import 'package:krishi_sahayog/widgets/onboarding_button.dart';

// Main onboarding screen banaune
class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {

  // Page change garna PageController use gareko
  final PageController _pageController = PageController();

  // Ahile kun page ma chhau bhanera store garne
  int currentPage = 0;

  // Total onboarding pages 3 ota chhan
  final int totalPages = 3;

  // Arko page ma jana yo function use garne
  void nextPage() {

    // Last page ma pugya chaina bhane next page ma jane
    if (currentPage < totalPages - 1) {

      // Arko page ma animation sanga move garne
      _pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );

    } else {

      // Last page ma pugesi Login page kholne
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const LoginPage(),
        ),
      );
    }
  }

  @override
  void dispose() {

    // PageController ko kaam sakiyesi close garne
    _pageController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: Column(
          children: [

            // PageView le left ra right swipe garna dinchha
            Expanded(
              child: PageView(

                // PageView lai controller sanga connect gareko
                controller: _pageController,

                // Page change huda yo function chalchha
                onPageChanged: (index) {
                  setState(() {

                    // Ahile ko page number update garne
                    currentPage = index;

                  });
                },

                // Hamro 3 ota onboarding pages
                children: const [

                  // FIRST PAGE
                  OnboardingSlide(
                    title: 'Smart Krishi Connect',

                    subtitle:
                        'The right farmer. The right buyer. The right price.',

                    icon: Icons.agriculture,

                    // First page ma logo dekhaune
                    logo: true,

                    features: [
                      'Buy and sell everything made by Nepali farmers',
                      'Fresh fruits and vegetables',
                      'Rice, pickles and flowers',
                    ],
                  ),

                  // SECOND PAGE
                  OnboardingSlide(
                    title: 'Smart Matching',

                    subtitle:
                        'Connect directly with buyers across Nepal.',

                    icon: Icons.groups,

                    features: [
                      'Find buyers for your products',
                      'Post your demand',
                      'Group orders for bigger markets',
                    ],
                  ),

                  // THIRD PAGE
                  OnboardingSlide(
                    title: 'Support & Growth',

                    subtitle:
                        'Get expert advice and better market opportunities.',

                    icon: Icons.verified_user,

                    features: [
                      'Ask Agriculture Experts',
                      'Check Live Market Prices',
                      'Find Transport & Storage Services',
                      'Get Government Schemes & Subsidies',
                    ],
                  ),
                ],
              ),
            ),

            // 3 ota page ko lagi 3 ota dots banaune
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                totalPages,

                (index) {

                  // Hareko page ko lagi euta dot banaune
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 300),

                    margin: const EdgeInsets.symmetric(
                      horizontal: 5,
                    ),

                    // Current page ko dot thulo dekhaune
                    height: 10,
                    width: currentPage == index ? 22 : 10,

                    // Current page ko dot green dekhaune
                    decoration: BoxDecoration(
                      color: currentPage == index
                          ? const Color(0xFF087C3D)
                          : Colors.grey,

                      borderRadius: BorderRadius.circular(10),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 20),

            // Next ra Get Started button dekhaune
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),

              child: OnboardingButton(

                // Last page ma Get Started dekhaune
                // Aru page ma Next dekhaune
                text: currentPage == totalPages - 1
                    ? 'Get Started'
                    : 'Next',

                // Button click garda nextPage function call garne
                onPressed: nextPage,
              ),
            ),

            const SizedBox(height: 25),
          ],
        ),
      ),
    );
  }
}