import 'package:flutter/material.dart';

// Yo widget le onboarding ko euta page ko design banaunchha
class OnboardingSlide extends StatelessWidget {
  const OnboardingSlide({
    super.key,

    // Arko file bata aaune values haru
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.features,

    // True bhaye logo dekhaune, natra icon dekhaune
    this.logo = false,
  });

  // Arko file bata data receive garne variables haru
  final String title;
  final String subtitle;
  final IconData icon;
  final List<String> features;
  final bool logo;

  @override
  Widget build(BuildContext context) {
    return Padding(
      // Left ra right side ma space dine
      padding: const EdgeInsets.symmetric(horizontal: 24),

      child: Column(
        children: [
          const SizedBox(height: 25),

          // First page ma logo dekhaune
          // Aru pages ma icon dekhaune
          if (logo)
            Image.asset(
              'assets/logo.png',
              height: 115,
              fit: BoxFit.contain,
            )
          else
            Container(
              height: 115,
              width: 115,

              // Icon ko background round banaune
              decoration: const BoxDecoration(
                color: Colors.green,
                shape: BoxShape.circle,
              ),

              // Icon dekhaune
              child: Icon(
                icon,
                size: 75,
                color: Colors.green,
              ),
            ),

          const SizedBox(height: 22),

          // Page ko title dekhaune
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
              color: Colors.green,
            ),
          ),

          const SizedBox(height: 10),

          // Page ko description dekhaune
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 15,
              color: Colors.black87,
            ),
          ),

          const SizedBox(height: 25),

          // Features list ko harek item screen ma dekhaune
          ...features.map(
            (feature) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(15),

                // Feature ko background ra corner design
                decoration: BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadius.circular(18),
                ),

                child: Row(
                  children: [
                    // Feature ko agadi check icon dekhaune
                    const Icon(
                      Icons.check_circle,
                      color: Colors.green,
                    ),

                    const SizedBox(width: 12),

                    // Feature ko text dekhaune
                    Expanded(
                      child: Text(
                        feature,
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.green,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Baki khali space line
          const Spacer(),

          // Tala agriculture ko icon dekhaune
          const Icon(
            Icons.agriculture,
            size: 105,
            color: Colors.green,
          ),

          const SizedBox(height: 15),
        ],
      ),
    );
  }
}