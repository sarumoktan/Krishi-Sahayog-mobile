import 'package:material_ui/material_ui.dart';
import 'package:krishi_sahayog/pages/sign_up.dart';
import 'package:krishi_sahayog/widgets/onboarding_slide.dart';
import 'package:krishi_sahayog/widgets/onboarding_button.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController _pageController = PageController();

  int currentPage = 0;
  final int totalPages = 3;

  void nextPage() {
    if (currentPage < totalPages - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const SignUpPage(),
        ),
      );
    }
  }

  @override
  void dispose() {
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
            Expanded(
              child: PageView(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() {
                    currentPage = index;
                  });
                },
                children: const [
                  OnboardingSlide(
                    title: 'Smart Krishi Connect',
                    subtitle:
                        'The right farmer. The right buyer. The right price.',
                    icon: Icons.agriculture,
                    features: [
                      'Buy and sell everything made by Nepali farmers',
                      'Fresh fruits and vegetables',
                      'Rice, pickles and flowers',
                    ],
                  ),

                  OnboardingSlide(
                    title: 'Smart Matching',
                    subtitle: 'Connect directly with buyers across Nepal.',
                    icon: Icons.groups,
                    features: [
                      'Find buyers for your products',
                      'Post your demand',
                      'Group orders for bigger markets',
                    ],
                  ),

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

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(totalPages, (index) {
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 5),
                  height: 10,
                  width: currentPage == index ? 22 : 10,
                  decoration: BoxDecoration(
                    color: currentPage == index
                        ? const Color(0xFF087C3D)
                        : Colors.grey,
                    borderRadius: BorderRadius.circular(10),
                  ),
                );
              }),
            ),

            const SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: OnboardingButton(
                text: currentPage == totalPages - 1
                    ? 'Get Started'
                    : 'Next',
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
